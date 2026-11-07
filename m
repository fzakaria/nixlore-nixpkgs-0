From: "structix" <janek@schoff.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fokus: move source to GitHub
Date: Sat, 07 Nov 2026 09:31:49 +0000
Message-ID: <584349.patch.b3d8150b19f1@nixpkgs.nixlore.dev>
In-Reply-To: <584349@nixpkgs.nixlore.dev>
References: <584349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584349/commits/b3d8150b19f1169481a7cd9b1137823f556cadd4
X-GitHub-Login: STRUCTiX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/fokus/package.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/fo/fokus/package.nix b/pkgs/by-name/fo/fokus/package.nix
index cca61a142148..99d8ef063bee 100644
--- a/pkgs/by-name/fo/fokus/package.nix
+++ b/pkgs/by-name/fo/fokus/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchFromGitLab,
+  fetchFromGitHub,
   kdePackages,
   gitUpdater,
 }:
@@ -10,7 +10,7 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "fokus";
   version = "3.2.0";
 
-  src = fetchFromGitLab {
+  src = fetchFromGitHub {
     owner = "divinae";
     repo = "focus-plasmoid";
     tag = "v${finalAttrs.version}";
@@ -39,16 +39,15 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-  # nix-update-script would stick on v2.3.3 as this is the only Gitlab Release upstream. Releases are marked with Git tags.
+  # Releases are marked with Git tags, there are no GitHub Releases upstream.
   passthru.updateScript = gitUpdater {
-    url = "https://gitlab.com/divinae/focus-plasmoid.git";
     rev-prefix = "v";
   };
 
   meta = {
     description = "Simple pomodoro KDE Plasma plasmoid";
-    homepage = "https://gitlab.com/divinae/focus-plasmoid";
-    changelog = "https://gitlab.com/divinae/focus-plasmoid/-/blob/v${finalAttrs.version}/CHANGELOG.md";
+    homepage = "https://github.com/divinae/focus-plasmoid";
+    changelog = "https://github.com/divinae/focus-plasmoid/blob/v${finalAttrs.version}/CHANGELOG.md";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ structix ];
     platforms = lib.platforms.linux;
