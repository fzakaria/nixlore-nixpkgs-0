From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] dupeguru: modernise
Date: Wed, 04 Mar 2026 03:23:22 +0000
Message-ID: <496465.patch.1b67fe9e5a4b@nixpkgs.nixlore.dev>
In-Reply-To: <496465@nixpkgs.nixlore.dev>
References: <496465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496465/commits/1b67fe9e5a4bd201e5a5bf7c198cf812495f4e85
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/du/dupeguru/package.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/du/dupeguru/package.nix b/pkgs/by-name/du/dupeguru/package.nix
index d8d12c1c4a17..f90498dc5e61 100644
--- a/pkgs/by-name/du/dupeguru/package.nix
+++ b/pkgs/by-name/du/dupeguru/package.nix
@@ -4,9 +4,10 @@
   python3Packages,
   gettext,
   qt5,
+  writableTmpDirAsHomeHook,
   fetchFromGitHub,
 }:
-python3Packages.buildPythonApplication rec {
+python3Packages.buildPythonApplication (finalAttrs: {
   pname = "dupeguru";
   version = "4.3.1-unstable-2026-01-06";
 
@@ -25,6 +26,7 @@ python3Packages.buildPythonApplication rec {
     python3Packages.setuptools
     python3Packages.sphinx
     qt5.wrapQtAppsHook
+    writableTmpDirAsHomeHook
   ];
 
   propagatedBuildInputs = with python3Packages; [
@@ -47,10 +49,6 @@ python3Packages.buildPythonApplication rec {
     pytestCheckHook
   ];
 
-  preCheck = ''
-    export HOME="$(mktemp -d)"
-  '';
-
   # Avoid double wrapping Python programs.
   dontWrapQtApps = true;
 
@@ -70,9 +68,10 @@ python3Packages.buildPythonApplication rec {
     broken = stdenv.hostPlatform.isDarwin;
     description = "GUI tool to find duplicate files in a system";
     homepage = "https://github.com/arsenetar/dupeguru";
+    changelog = "https://github.com/arsenetar/dupeguru/releases/tag/${builtins.head (lib.strings.splitString "-" finalAttrs.version)}";
     license = lib.licenses.gpl3;
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [ novoxd ];
     mainProgram = "dupeguru";
   };
-}
+})
