From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/52] nwg-clipman: remove explicit strictDeps, modernize
Date: Fri, 18 Sep 2026 16:32:33 +0000
Message-ID: <564645.patch.4bd6eea54148@nixpkgs.nixlore.dev>
In-Reply-To: <564645@nixpkgs.nixlore.dev>
References: <564645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564645/commits/4bd6eea5414826aaae9772ccaee151dd08ac9e4c
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nw/nwg-clipman/package.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/nw/nwg-clipman/package.nix b/pkgs/by-name/nw/nwg-clipman/package.nix
index 806debb9e28d..22232fb3a9cf 100644
--- a/pkgs/by-name/nw/nwg-clipman/package.nix
+++ b/pkgs/by-name/nw/nwg-clipman/package.nix
@@ -11,7 +11,7 @@
   nix-update-script,
 }:
 
-python3Packages.buildPythonPackage rec {
+python3Packages.buildPythonPackage (finalAttrs: {
   pname = "nwg-clipman";
   version = "0.2.8";
   pyproject = true;
@@ -19,7 +19,7 @@ python3Packages.buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "nwg-piotr";
     repo = "nwg-clipman";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-GVA842yCSSO2vDD51AObEQNhDVuRIdH1c6BF1tv2Q8E=";
   };
 
@@ -53,8 +53,6 @@ python3Packages.buildPythonPackage rec {
     install -Dm644 nwg-clipman.svg -t $out/share/icons/hicolor/scalable/apps/
   '';
 
-  strictDeps = true;
-
   pythonImportsCheck = [ "nwg_clipman" ];
 
   passthru.updateScript = nix-update-script { };
@@ -62,10 +60,10 @@ python3Packages.buildPythonPackage rec {
   meta = {
     description = "GTK3-based GUI for cliphist";
     homepage = "https://github.com/nwg-piotr/nwg-clipman";
-    changelog = "https://github.com/nwg-piotr/nwg-clipman/releases/tag/v${version}";
+    changelog = "https://github.com/nwg-piotr/nwg-clipman/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ averyanalex ];
     platforms = lib.platforms.linux;
     mainProgram = "nwg-clipman";
   };
-}
+})
