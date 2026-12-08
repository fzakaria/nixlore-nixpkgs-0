From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] umbriel: 0-unstable-2026-12-07 -> 1.0.0
Date: Tue, 08 Dec 2026 15:51:23 +0000
Message-ID: <599397.patch.850ed5c86ca0@nixpkgs.nixlore.dev>
In-Reply-To: <599397@nixpkgs.nixlore.dev>
References: <599397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599397/commits/850ed5c86ca044ba10e7591ddad8b917b79366b3
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First release for umbriel, no breaking changes
https://noctalia.dev/changelogs/umbriel/v1.0.0
---
 pkgs/by-name/um/umbriel/package.nix | 27 ++++++++++-----------------
 1 file changed, 10 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/um/umbriel/package.nix b/pkgs/by-name/um/umbriel/package.nix
index 095fbf0ed8ad..c61319f982d0 100644
--- a/pkgs/by-name/um/umbriel/package.nix
+++ b/pkgs/by-name/um/umbriel/package.nix
@@ -30,11 +30,11 @@
   xwayland,
   makeBinaryWrapper,
   versionCheckHook,
-  unstableGitUpdater,
+  nix-update-script,
 }:
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "umbriel";
-  version = "0-unstable-2026-12-07";
+  version = "1.0.0";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -42,9 +42,8 @@ stdenv.mkDerivation {
   src = fetchFromGitHub {
     owner = "noctalia-dev";
     repo = "umbriel";
-    # No tagged releases yet
-    rev = "dc7e8a940a900eded161b1f20c35d73c7061d8ac";
-    hash = "sha256-ELYxvN4fSz8FS2aNHf/v6bRTSYHvo7wt8qAZ8wQal5U=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-0/aLp/l3SK/QhtxaOtSSCa1pwCbmDiZQZPasCSR9QsI=";
   };
 
   nativeBuildInputs = [
@@ -91,22 +90,16 @@ stdenv.mkDerivation {
   '';
 
   doCheck = true;
-
-  # Set up to version check below, but currently it's untagged so the version doesn't match.
-  # On first release, set this to true make the version check run.
-  doInstallCheck = false;
-
-  nativeInstallCheckInputs = [
-    versionCheckHook
-  ];
-  versionCheckProgramArg = "--version";
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
 
   passthru = {
     providedSessions = [ "umbriel" ];
-    updateScript = unstableGitUpdater { };
+    updateScript = nix-update-script { };
   };
 
   meta = {
+    changelog = "https://noctalia.dev/changelogs/umbriel/v${finalAttrs.version}";
     description = "Wayland compositor built on wlroots and SceneFX";
     homepage = "https://docs.noctalia.dev/umbriel/";
     license = lib.licenses.mit;
@@ -117,4 +110,4 @@ stdenv.mkDerivation {
       samiser
     ];
   };
-}
+})
