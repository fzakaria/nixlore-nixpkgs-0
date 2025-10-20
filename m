From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/15] aegisub: remove overrides from all-package.nix
Date: Mon, 20 Oct 2025 18:40:11 +0000
Message-ID: <453948.patch.821c2f639243@nixpkgs.nixlore.dev>
In-Reply-To: <453948@nixpkgs.nixlore.dev>
References: <453948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453948/commits/821c2f639243c63b5f9342c7765b8ca45960f6a8
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The config option was introduced in
9361acfff13586840a41e16496c28dc27848671d, this should just be done via
overlays today.
---
 pkgs/by-name/ae/aegisub/package.nix | 6 +++++-
 pkgs/top-level/all-packages.nix     | 7 -------
 2 files changed, 5 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ae/aegisub/package.nix b/pkgs/by-name/ae/aegisub/package.nix
index 5571e8051691..7cbad8d7bc2a 100644
--- a/pkgs/by-name/ae/aegisub/package.nix
+++ b/pkgs/by-name/ae/aegisub/package.nix
@@ -37,7 +37,11 @@
   pulseaudioSupport ? config.pulseaudio or stdenv.hostPlatform.isLinux,
   spellcheckSupport ? true,
   useBundledLuaJIT ? false,
-}:
+}@args:
+
+let
+  luajit = args.luajit.override { enable52Compat = true; };
+in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "aegisub";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f635ebf928b5..7cf0ae390238 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -979,13 +979,6 @@ with pkgs;
     );
   };
 
-  aegisub = callPackage ../by-name/ae/aegisub/package.nix (
-    {
-      luajit = luajit.override { enable52Compat = true; };
-    }
-    // (config.aegisub or { })
-  );
-
   acme-client = callPackage ../tools/networking/acme-client {
     stdenv = gccStdenv;
   };
