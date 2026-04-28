From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] lib.systems.elaborate: avoid optionalAttrs merge
Date: Tue, 28 Apr 2026 18:13:09 +0000
Message-ID: <514493.patch.a9c0a094f7e4@nixpkgs.nixlore.dev>
In-Reply-To: <514493@nixpkgs.nixlore.dev>
References: <514493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514493/commits/a9c0a094f7e4a530b4681d654d78c087b9441d52
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/systems/default.nix | 29 +++++++++++++----------------
 1 file changed, 13 insertions(+), 16 deletions(-)

diff --git a/lib/systems/default.nix b/lib/systems/default.nix
index f60ece0c8f5c..31bf8367462f 100644
--- a/lib/systems/default.nix
+++ b/lib/systems/default.nix
@@ -11,7 +11,6 @@ let
     isList
     mapAttrs
     optional
-    optionalAttrs
     optionalString
     removeSuffix
     replaceString
@@ -178,21 +177,19 @@ let
             if final.isx86_64 || final.isMips64 || final.isPower64 then "lib64" else "lib"
           else
             null;
-        extensions =
-          optionalAttrs final.hasSharedLibraries {
-            sharedLibrary =
-              if final.isDarwin then
-                ".dylib"
-              else if (final.isWindows || final.isCygwin) then
-                ".dll"
-              else
-                ".so";
-          }
-          // {
-            staticLibrary = if final.isWindows then ".lib" else ".a";
-            library = if final.isStatic then final.extensions.staticLibrary else final.extensions.sharedLibrary;
-            executable = if (final.isWindows || final.isCygwin) then ".exe" else "";
-          };
+        extensions = {
+          staticLibrary = if final.isWindows then ".lib" else ".a";
+          library = if final.isStatic then final.extensions.staticLibrary else final.extensions.sharedLibrary;
+          executable = if (final.isWindows || final.isCygwin) then ".exe" else "";
+
+          ${if final.hasSharedLibraries then "sharedLibrary" else null} =
+            if final.isDarwin then
+              ".dylib"
+            else if (final.isWindows || final.isCygwin) then
+              ".dll"
+            else
+              ".so";
+        };
         # Misc boolean options
         useAndroidPrebuilt = false;
         useiOSPrebuilt = false;
