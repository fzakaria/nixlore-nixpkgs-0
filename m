From: "tincotema" <tincotema@tincotema.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pluto: 3.4.5 -> 3.4.6
Date: Wed, 21 Oct 2026 14:22:02 +0000
Message-ID: <576862.patch.60e7d7d22bdf@nixpkgs.nixlore.dev>
In-Reply-To: <576862@nixpkgs.nixlore.dev>
References: <576862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576862/commits/60e7d7d22bdfa972928e0e102159a3aec7b91f47
X-GitHub-Login: tincotema
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Install the upstream desktop file and icons. 3.4.6 fixes the Icon= entry
and sets the Qt desktop file name, so the Wayland app_id is "pluto".

Assisted-by: Claude Code:claude-opus-5-5
---
 pkgs/development/python-modules/pluto/default.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pluto/default.nix b/pkgs/development/python-modules/pluto/default.nix
index f65d645017c6..ff16a910cf39 100644
--- a/pkgs/development/python-modules/pluto/default.nix
+++ b/pkgs/development/python-modules/pluto/default.nix
@@ -12,13 +12,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pluto";
-  version = "3.4.5";
+  version = "3.4.6";
   pyproject = true;
 
   src = fetchgit {
     url = "https://forge.frm2.tum.de/review/mlz/pils/pluto";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-+H9ubjLpepCVF/rgSTuZfm1pjWjHUvYBc9mKHgL3I1Y=";
+    hash = "sha256-wZDrgTp3PFbXTbbLMjZeaZeloF3Cni1kcufLiD+VzVk=";
   };
 
   build-system = [
@@ -42,6 +42,12 @@ buildPythonPackage (finalAttrs: {
     qt5.wrapQtAppsHook
   ];
 
+  postInstall = ''
+    install -Dm644 resources/pluto.desktop -t $out/share/applications
+    install -Dm644 resources/logo.png $out/share/icons/hicolor/128x128/apps/pluto.png
+    install -Dm644 resources/logo-small.png $out/share/icons/hicolor/48x48/apps/pluto.png
+  '';
+
   # wrapQTAppsHook seems to not find the python script.
   # Thus the manual preFixup step
   # https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/qt.section.md
