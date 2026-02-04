From: "trivaris" <git@trivaris.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] steam-millennium: simplify integration of millennium into the fhsenv
Date: Wed, 04 Feb 2026 21:13:29 +0000
Message-ID: <487045.patch.7e2068824f83@nixpkgs.nixlore.dev>
In-Reply-To: <487045@nixpkgs.nixlore.dev>
References: <487045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487045/commits/7e2068824f8312a50a51ac9b5c7ae47dcbc95ab6
X-GitHub-Login: Trivaris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/steam-millennium/package.nix | 19 +------------------
 1 file changed, 1 insertion(+), 18 deletions(-)

diff --git a/pkgs/by-name/st/steam-millennium/package.nix b/pkgs/by-name/st/steam-millennium/package.nix
index 331134e33302..6007a56344e5 100644
--- a/pkgs/by-name/st/steam-millennium/package.nix
+++ b/pkgs/by-name/st/steam-millennium/package.nix
@@ -1,5 +1,4 @@
 {
-  runCommand,
   steam,
   millennium,
   ...
@@ -9,15 +8,13 @@ let
     millennium
     libPkgs.openssl
   ];
-
   millenniumEnv = {
-    OPENSSL_CONF = "/dev/null";
-    STEAM_RUNTIME_LOGGER = "0";
     MILLENNIUM_RUNTIME_PATH = "${millennium}/lib/libmillennium_x86.so";
   };
 in
 steam.override (prev: {
   extraEnv = millenniumEnv // (prev.extraEnv or { });
+
   extraLibraries =
     libPkgs:
     let
@@ -25,18 +22,4 @@ steam.override (prev: {
       millenniumLibs = millenniumLibraries libPkgs;
     in
     prevLibs ++ millenniumLibs;
-  extraPkgs = extraPkgs: [
-    millennium.assets
-    millennium.shims
-    millennium.python
-    (runCommand "millennium-libXtst-shim"
-      {
-        meta.priority = 10;
-      }
-      ''
-        mkdir -p $out/lib
-        ln -s ${millennium}/lib/libmillennium_bootstrap_86x.so $out/lib/libXtst.so.6
-      ''
-    )
-  ];
 })
