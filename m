From: "chuu-p" <chuu801@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] slippi-launcher: fix formatting
Date: Sat, 07 Feb 2026 22:26:07 +0000
Message-ID: <488107.patch.6484e0910245@nixpkgs.nixlore.dev>
In-Reply-To: <488107@nixpkgs.nixlore.dev>
References: <488107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488107/commits/6484e0910245ed04a22e0272ab03a1bbfd07dd18
X-GitHub-Login: chuu-p
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sl/slippi-launcher/package.nix | 41 +++++++++++----------
 1 file changed, 21 insertions(+), 20 deletions(-)

diff --git a/pkgs/by-name/sl/slippi-launcher/package.nix b/pkgs/by-name/sl/slippi-launcher/package.nix
index 366f09b835b6..734435f8d0f6 100644
--- a/pkgs/by-name/sl/slippi-launcher/package.nix
+++ b/pkgs/by-name/sl/slippi-launcher/package.nix
@@ -4,21 +4,20 @@
   fetchurl,
   appimageTools,
   undmg,
-}: let
+}:
+let
   pname = "slippi-launcher";
   version = "2.13.3";
 
   src =
     fetchurl
-    {
-      x86_64-linux = {
-        url = "https://github.com/project-slippi/slippi-launcher/releases/download/v${version}/Slippi-Launcher-${version}-x86_64.AppImage";
-        hash = "sha256-5tFl0ezk/yMkfd59kUKxGZBvt5MqnoCvxRSepy7O8BQ=";
-      };
-    }
-      .${
-      stdenv.system
-    } or (throw "Unsupported system: ${stdenv.system}");
+      {
+        x86_64-linux = {
+          url = "https://github.com/project-slippi/slippi-launcher/releases/download/v${version}/Slippi-Launcher-${version}-x86_64.AppImage";
+          hash = "sha256-5tFl0ezk/yMkfd59kUKxGZBvt5MqnoCvxRSepy7O8BQ=";
+        };
+      }
+      .${stdenv.system} or (throw "Unsupported system: ${stdenv.system}");
 
   meta = {
     homepage = "https://slippi.gg/";
@@ -34,19 +33,21 @@
     ];
   };
 in
-  appimageTools.wrapType2 {
-    inherit
-      pname
-      version
-      src
-      meta
-      ;
+appimageTools.wrapType2 {
+  inherit
+    pname
+    version
+    src
+    meta
+    ;
 
-    extraInstallCommands = let
+  extraInstallCommands =
+    let
       appimageContents = appimageTools.extract {
         inherit pname version src;
       };
-    in ''
+    in
+    ''
       # Install desktop entry
       install -Dm444 \
         ${appimageContents}/slippi-launcher.desktop \
@@ -65,4 +66,4 @@ in
       substituteInPlace $out/share/applications/slippi-launcher.desktop \
         --replace 'Exec=AppRun %U' 'Exec=slippi-launcher %U'
     '';
-  }
+}
