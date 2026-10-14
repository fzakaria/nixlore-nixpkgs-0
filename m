From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 58/82] swiftPackages.swiftc: only build editor integraiton in final compiler
Date: Wed, 14 Oct 2026 12:58:04 +0000
Message-ID: <574002.patch.0702fb764a8e@nixpkgs.nixlore.dev>
In-Reply-To: <574002@nixpkgs.nixlore.dev>
References: <574002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574002/commits/0702fb764a8ec483816554065c4c88d088b4672f
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/swift/by-name/sw/swiftc/package.nix        | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/swift/by-name/sw/swiftc/package.nix b/pkgs/development/compilers/swift/by-name/sw/swiftc/package.nix
index 42801f5520e4..bbfbdc466a2f 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swiftc/package.nix
+++ b/pkgs/development/compilers/swift/by-name/sw/swiftc/package.nix
@@ -39,11 +39,9 @@
     "compiler"
     "compiler-swift-syntax-lib"
     #    "dev"
-    "editor-integration"
     #    "llvm-toolchain-dev-tools"
     "license"
     "sdk-overlay"
-    (if stdenv.hostPlatform.isDarwin then "sourcekit-xpc-service" else "sourcekit-inproc")
     #    "stdlib-experimental"
     "swift-syntax-lib"
     #    "testsuite-tools"
@@ -51,6 +49,13 @@
     "toolchain-tools"
     #    "tools"
   ]
+  # Only build editor integration in the final compiler. It’s not needed for the bootstrap compiler or stdlib.
+  ++ lib.optionals (lib.versions.majorMinor swift_release != "6.2" && bootstrapStage == 2) (
+    [
+      "editor-integration"
+      (if stdenv.hostPlatform.isDarwin then "sourcekit-xpc-service" else "sourcekit-inproc")
+    ]
+  )
   ++ lib.optionals (stdlib == null) [
     "back-deployment"
     "sdk-overlay"
