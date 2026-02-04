From: "trivaris" <git@trivaris.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] millennium-steam: fix overriding not being possible on this package
Date: Wed, 04 Feb 2026 21:13:32 +0000
Message-ID: <487045.patch.518088f51e3d@nixpkgs.nixlore.dev>
In-Reply-To: <487045@nixpkgs.nixlore.dev>
References: <487045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487045/commits/518088f51e3d97585938c96109a96ffbaf59d400
X-GitHub-Login: Trivaris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/steam-millennium/package.nix | 29 ++++++++++----------
 1 file changed, 14 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/st/steam-millennium/package.nix b/pkgs/by-name/st/steam-millennium/package.nix
index 6007a56344e5..acd6397e542c 100644
--- a/pkgs/by-name/st/steam-millennium/package.nix
+++ b/pkgs/by-name/st/steam-millennium/package.nix
@@ -1,25 +1,24 @@
 {
   steam,
   millennium,
+  extraPkgs ? (_: [ ]),
+  extraLibraries ? (_: [ ]),
   ...
-}:
+}@args:
 let
   millenniumLibraries = libPkgs: [
     millennium
     libPkgs.openssl
   ];
-  millenniumEnv = {
-    MILLENNIUM_RUNTIME_PATH = "${millennium}/lib/libmillennium_x86.so";
-  };
+  upstreamArgs = removeAttrs args [
+    "steam"
+    "millennium"
+  ];
 in
-steam.override (prev: {
-  extraEnv = millenniumEnv // (prev.extraEnv or { });
-
-  extraLibraries =
-    libPkgs:
-    let
-      prevLibs = if prev ? extraLibraries then prev.extraLibraries libPkgs else [ ];
-      millenniumLibs = millenniumLibraries libPkgs;
-    in
-    prevLibs ++ millenniumLibs;
-})
+steam.override (
+  upstreamArgs
+  // {
+    extraPkgs = pkgs: extraPkgs pkgs;
+    extraLibraries = pkgs: (millenniumLibraries pkgs) ++ (extraLibraries pkgs);
+  }
+)
