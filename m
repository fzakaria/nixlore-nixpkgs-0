From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] tkmm: add updateScript and versionCheckHook
Date: Thu, 26 Nov 2026 20:16:27 +0000
Message-ID: <593813.patch.d84566d5072b@nixpkgs.nixlore.dev>
In-Reply-To: <593813@nixpkgs.nixlore.dev>
References: <593813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593813/commits/d84566d5072b2eca970e03ab2dd527edbf4cffd3
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tk/tkmm/package.nix | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)

diff --git a/pkgs/by-name/tk/tkmm/package.nix b/pkgs/by-name/tk/tkmm/package.nix
index ba25fe0bf346..a29d8cc47ae3 100644
--- a/pkgs/by-name/tk/tkmm/package.nix
+++ b/pkgs/by-name/tk/tkmm/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildDotnetModule,
   fetchFromGitHub,
   dotnetCorePackages,
@@ -14,6 +15,9 @@
   libxext,
   libxi,
   libxrandr,
+  nix-update-script,
+  versionCheckHook,
+  writableTmpDirAsHomeHook,
 }:
 buildDotnetModule (finalAttrs: {
   pname = "Tkmm";
@@ -84,6 +88,30 @@ buildDotnetModule (finalAttrs: {
     })
   ];
 
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [
+    versionCheckHook
+    writableTmpDirAsHomeHook
+  ];
+  versionCheckProgram = "${placeholder "out"}/bin/Tkmm.CLI";
+  versionCheckKeepEnvironment = [
+    "HOME"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [ "CFFIXED_USER_HOME" ];
+
+  preVersionCheck =
+    if stdenv.hostPlatform.isDarwin then
+      ''
+        export CFFIXED_USER_HOME="$HOME"
+        mkdir -p "$HOME/Library/Application Support"
+      ''
+    else
+      ''
+        mkdir -p "$HOME/.config"
+      '';
+
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Tears of the Kingdom Mod Manager, a mod merger and manager for TotK";
     homepage = "https://tkmm.org/";
