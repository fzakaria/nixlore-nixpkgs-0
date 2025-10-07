From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixd: fix cross compilation
Date: Tue, 07 Oct 2025 08:00:53 +0000
Message-ID: <449399.patch.4e0f31f00c14@nixpkgs.nixlore.dev>
In-Reply-To: <449399@nixpkgs.nixlore.dev>
References: <449399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449399/commits/4e0f31f00c1403b06e8a621d96192c8f0d33d2d6
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/language-servers/nixd/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/tools/language-servers/nixd/default.nix b/pkgs/development/tools/language-servers/nixd/default.nix
index 0fba91572fc5..98409edc8b79 100644
--- a/pkgs/development/tools/language-servers/nixd/default.nix
+++ b/pkgs/development/tools/language-servers/nixd/default.nix
@@ -17,6 +17,7 @@
   pkg-config,
   testers,
   python3,
+  writeText,
 }:
 
 let
@@ -39,6 +40,14 @@ let
       llvmPackages.llvm # workaround for a meson bug, where llvm-config is not found, making the build fail
     ];
 
+    # meson still wouldn't find llvm-config when cross compiling, unless we tell it to use the `-native` one.
+    mesonFlags = lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
+      "--cross-file=${writeText "crossfile.ini" ''
+        [binaries]
+        llvm-config = '${lib.getExe' llvmPackages.llvm.dev "llvm-config-native"}'
+      ''}"
+    ];
+
     mesonBuildType = "release";
 
     strictDeps = true;
