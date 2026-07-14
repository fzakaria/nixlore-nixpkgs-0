From: "JD Flamm" <judsonwebdesign@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] swift-wrapper: strip -mtls-dialect=gnu2 from cc-wrapper
Date: Tue, 14 Jul 2026 23:41:49 +0000
Message-ID: <541998.patch.6ff303247a0e@nixpkgs.nixlore.dev>
In-Reply-To: <541998@nixpkgs.nixlore.dev>
References: <541998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541998/commits/6ff303247a0e5ea4440f7ffa1ae88ffae2010957
X-GitHub-Login: Triforcey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The existing fix in commit bc53df5a3 stripped -mtls-dialect=gnu2 from
the clang wrapper in the Swift compiler derivation (swift-unwrapped),
but the swift-wrapper derivation creates its own cc_wrapper via
clang.override which did not include the same fix. This caused
swift-corelibs-libdispatch's cmake Swift compiler check to fail because
swiftc received -mtls-dialect=gnu2 (added by the system cc-wrapper
based on Clang 19.1) but Swift bundles Clang 16 which doesn't support
it.

Add the same substituteInPlace command to the cc_wrapper in
swift-wrapper/default.nix to ensure the flag is stripped consistently.
---
 pkgs/development/compilers/swift/wrapper/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/compilers/swift/wrapper/default.nix b/pkgs/development/compilers/swift/wrapper/default.nix
index 0bd4a818da6d..45b2ce1769f8 100644
--- a/pkgs/development/compilers/swift/wrapper/default.nix
+++ b/pkgs/development/compilers/swift/wrapper/default.nix
@@ -45,6 +45,11 @@ stdenv.mkDerivation (
             --replace-fail \
               "-resource-dir=$out/resource-root" \
               "-resource-dir=${lib.getLib swift}/lib/swift/clang"
+          # Swift bundles Clang 16, which predates -mtls-dialect=gnu2
+          # support (added in Clang 19.1). The cc-wrapper adds it based
+          # on the system Clang version, so strip it here.
+          substituteInPlace $out/nix-support/add-local-cc-cflags-before.sh \
+            --replace-fail "-mtls-dialect=gnu2" ""
         ''
         # We need the libc++ headers corresponding to the LLVM version of
         # Swift’s Clang.
