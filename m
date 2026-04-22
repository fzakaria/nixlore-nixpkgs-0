From: "Ivan Mincik" <ivan.mincik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] stalwart-cli: 0.15.5 -> 1.0.0
Date: Wed, 22 Apr 2026 11:09:14 +0000
Message-ID: <512341.patch.00b84fd13997@nixpkgs.nixlore.dev>
In-Reply-To: <512341@nixpkgs.nixlore.dev>
References: <512341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512341/commits/00b84fd139970c0303436a461a9bc27e584407ae
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use new separate cli repo.
---
 pkgs/by-name/st/stalwart-cli/package.nix | 35 +++++++++++++++---------
 1 file changed, 22 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/st/stalwart-cli/package.nix b/pkgs/by-name/st/stalwart-cli/package.nix
index 4c03d8b3b512..27e3154ff9de 100644
--- a/pkgs/by-name/st/stalwart-cli/package.nix
+++ b/pkgs/by-name/st/stalwart-cli/package.nix
@@ -1,32 +1,41 @@
 {
   lib,
   rustPlatform,
+  fetchFromGitHub,
+  openssl,
+  pkg-config,
   versionCheckHook,
-  stalwart,
+  nix-update-script,
 }:
 
 rustPlatform.buildRustPackage {
-  inherit (stalwart) src version cargoDeps;
   pname = "stalwart-cli";
+  version = "1.0.0";
 
-  cargoBuildFlags = [
-    "--package"
-    "stalwart-cli"
-  ];
-  cargoTestFlags = [
-    "--package"
-    "stalwart-cli"
-  ];
+  src = fetchFromGitHub {
+    owner = "stalwartlabs";
+    repo = "cli";
+    tag = "v1.0.0";
+    hash = "sha256-xTxOYbPZ7zkweuuTJx3Alqig74KiD67i+TRzh1BZXa4=";
+  };
+
+  cargoHash = "sha256-Z5MDM5nJvjQJ9PpS07LbUc9FjVuwhRguchakjwypSDo=";
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [ openssl ];
+
+  env.OPENSSL_NO_VENDOR = true;
 
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
 
-  # Prerelease reports incorrect version
-  dontVersionCheck = true;
+  passthru.updateScript = nix-update-script { };
 
   meta = {
-    inherit (stalwart.meta) license homepage changelog;
     description = "Stalwart Mail Server CLI";
+    homepage = "https://github.com/stalwartlabs/cli";
+    changelog = "https://github.com/stalwartlabs/cli/blob/main/CHANGELOG.md";
+    license = lib.licenses.agpl3Only;
     mainProgram = "stalwart-cli";
     maintainers = with lib.maintainers; [
       giomf
