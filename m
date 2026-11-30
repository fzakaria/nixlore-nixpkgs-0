From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/26] anki: use replaceVars instead of substitute
Date: Mon, 30 Nov 2026 23:59:54 +0000
Message-ID: <595864.patch.a51193be45f8@nixpkgs.nixlore.dev>
In-Reply-To: <595864@nixpkgs.nixlore.dev>
References: <595864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595864/commits/a51193be45f85c07e212c0ed81a3b99c9ce0eabd
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/anki/package.nix            | 11 +++--------
 pkgs/by-name/an/anki/patches/yarn-fix.patch |  2 +-
 2 files changed, 4 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/an/anki/package.nix b/pkgs/by-name/an/anki/package.nix
index d03570159be5..0af573a98ae4 100644
--- a/pkgs/by-name/an/anki/package.nix
+++ b/pkgs/by-name/an/anki/package.nix
@@ -28,7 +28,7 @@
   yarn,
   yarn-berry_4,
   runCommand,
-  substitute,
+  replaceVars,
 
   wrapGAppsHook3,
 
@@ -164,13 +164,8 @@ python.pkgs.buildPythonApplication (finalAttrs: {
 
     # Remove after upstream updates to Yarn 4.15
     # https://github.com/ankitects/anki/blob/main/package.json#L103
-    (substitute {
-      src = ./patches/yarn-fix.patch;
-      substitutions = [
-        "--replace-fail"
-        "YARN_LOCKFILE_VERSION_PLACEHOLDER"
-        yarn-berry.lockfileVersion
-      ];
+    (replaceVars ./patches/yarn-fix.patch {
+      YARN_LOCKFILE_VERSION_PLACEHOLDER = yarn-berry.lockfileVersion;
     })
   ];
 
diff --git a/pkgs/by-name/an/anki/patches/yarn-fix.patch b/pkgs/by-name/an/anki/patches/yarn-fix.patch
index 1be64c531419..59f32a63b292 100644
--- a/pkgs/by-name/an/anki/patches/yarn-fix.patch
+++ b/pkgs/by-name/an/anki/patches/yarn-fix.patch
@@ -14,6 +14,6 @@ diff --git a/yarn.lock b/yarn.lock
  
  __metadata:
 -  version: 8
-+  version: YARN_LOCKFILE_VERSION_PLACEHOLDER
++  version: @YARN_LOCKFILE_VERSION_PLACEHOLDER@
    cacheKey: 10c0
  
