From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] duat: add dependencies
Date: Mon, 13 Apr 2026 05:18:13 +0000
Message-ID: <509457.patch.188570db67bd@nixpkgs.nixlore.dev>
In-Reply-To: <509457@nixpkgs.nixlore.dev>
References: <509457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509457/commits/188570db67bde8a4827f4f02d4ce2d663f2438a6
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/du/duat/package.nix | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/pkgs/by-name/du/duat/package.nix b/pkgs/by-name/du/duat/package.nix
index bcd0158bcf1b..d11f9e768940 100644
--- a/pkgs/by-name/du/duat/package.nix
+++ b/pkgs/by-name/du/duat/package.nix
@@ -2,6 +2,11 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
+  cargo,
+  cc ? targetPackages.stdenv.cc,
+  rustc,
+  targetPackages,
+  makeBinaryWrapper,
   versionCheckHook,
   nix-update-script,
 }:
@@ -19,6 +24,19 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-gZPr/I9/Ug+PmS1mUtwQ7JVkJ4gTYctvbtpvuOY8QUc=";
 
+  nativeBuildInputs = [ makeBinaryWrapper ];
+
+  postInstall = ''
+    wrapProgram $out/bin/duat \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          cargo
+          cc
+          rustc
+        ]
+      }
+  '';
+
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
 
