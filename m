From: "JD Flamm" <judsonwebdesign@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] swift: strip -mtls-dialect=gnu2 from clang wrapper
Date: Tue, 14 Jul 2026 23:41:48 +0000
Message-ID: <541998.patch.bc53df5a31a9@nixpkgs.nixlore.dev>
In-Reply-To: <541998@nixpkgs.nixlore.dev>
References: <541998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541998/commits/bc53df5a31a9402a47f739c904d63a3258f74afe
X-GitHub-Login: Triforcey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Swift bundles its own Clang 16, which does not support the
-mtls-dialect=gnu2 flag (added in Clang 19.1). The cc-wrapper
adds this flag based on the *system* Clang version, not Swift's
bundled Clang, causing build failures:

  clang-16-unwrapped: error: unknown argument: '-mtls-dialect=gnu2'

Strip the flag in the existing clangForWrappers extraBuildCommands
block, following the same pattern as the existing -resource-dir strip.

Refs: https://github.com/NixOS/nixpkgs/issues/540320

Assisted-by: OpenClaw (friendli/zai-org/GLM-5.2)
---
 pkgs/development/compilers/swift/compiler/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/compilers/swift/compiler/default.nix b/pkgs/development/compilers/swift/compiler/default.nix
index dc15009aac72..b72507c88c93 100644
--- a/pkgs/development/compilers/swift/compiler/default.nix
+++ b/pkgs/development/compilers/swift/compiler/default.nix
@@ -122,6 +122,11 @@ let
       + ''
         substituteInPlace $out/nix-support/cc-cflags \
           --replace-fail " -resource-dir=$out/resource-root" ""
+        # Swift bundles Clang 16, which predates -mtls-dialect=gnu2
+        # support (added in Clang 19.1). The cc-wrapper adds it based
+        # on the system Clang version, so strip it here.
+        substituteInPlace $out/nix-support/add-local-cc-cflags-before.sh \
+          --replace-fail "-mtls-dialect=gnu2" ""
       '';
   });
 
