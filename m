From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 59/82] swiftPackages.swiftc: build both types of editor integration on Darwin
Date: Wed, 14 Oct 2026 12:58:05 +0000
Message-ID: <574002.patch.65951e2e9769@nixpkgs.nixlore.dev>
In-Reply-To: <574002@nixpkgs.nixlore.dev>
References: <574002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574002/commits/65951e2e9769dbe25d1f6bf20a69fc08a8df11ba
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

SourceKit-LSP needs in-proc integration. Otherwise, it crashes.
---
 .../compilers/swift/by-name/sw/swiftc/package.nix            | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/swift/by-name/sw/swiftc/package.nix b/pkgs/development/compilers/swift/by-name/sw/swiftc/package.nix
index bbfbdc466a2f..706a5503ac9e 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swiftc/package.nix
+++ b/pkgs/development/compilers/swift/by-name/sw/swiftc/package.nix
@@ -53,7 +53,10 @@
   ++ lib.optionals (lib.versions.majorMinor swift_release != "6.2" && bootstrapStage == 2) (
     [
       "editor-integration"
-      (if stdenv.hostPlatform.isDarwin then "sourcekit-xpc-service" else "sourcekit-inproc")
+      "sourcekit-inproc"
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      "sourcekit-xpc-service"
     ]
   )
   ++ lib.optionals (stdlib == null) [
