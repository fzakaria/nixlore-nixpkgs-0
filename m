From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] moralerspace-nf: remove
Date: Sat, 30 Aug 2025 07:08:22 +0000
Message-ID: <438534.patch.2dc854ee20a1@nixpkgs.nixlore.dev>
In-Reply-To: <438534@nixpkgs.nixlore.dev>
References: <438534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438534/commits/2dc854ee20a1c6e638f25d7b1edc4cfda0a443fd
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/moralerspace-nf/package.nix | 28 ---------------------
 pkgs/by-name/mo/moralerspace/package.nix    |  4 ---
 pkgs/top-level/aliases.nix                  |  1 +
 3 files changed, 1 insertion(+), 32 deletions(-)
 delete mode 100644 pkgs/by-name/mo/moralerspace-nf/package.nix

diff --git a/pkgs/by-name/mo/moralerspace-nf/package.nix b/pkgs/by-name/mo/moralerspace-nf/package.nix
deleted file mode 100644
index b552eb036f5f..000000000000
--- a/pkgs/by-name/mo/moralerspace-nf/package.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-{
-  lib,
-  stdenvNoCC,
-  fetchzip,
-  moralerspace,
-}:
-
-stdenvNoCC.mkDerivation (finalAttrs: {
-  pname = "moralerspace-nf";
-  inherit (moralerspace) version meta;
-
-  src = fetchzip {
-    url = "https://github.com/yuru7/moralerspace/releases/download/v${finalAttrs.version}/MoralerspaceNF_v${finalAttrs.version}.zip";
-    hash = "sha256-zpJ6I/4WMiVfDbowcvw1JAup0RdvylJCzQbwa5qWM44=";
-  };
-
-  installPhase = ''
-    runHook preInstall
-
-    install -Dm644 *.ttf -t $out/share/fonts/moralerspace-nf
-
-    runHook postInstall
-  '';
-
-  passthru = {
-    inherit (moralerspace) updateScript;
-  };
-})
diff --git a/pkgs/by-name/mo/moralerspace/package.nix b/pkgs/by-name/mo/moralerspace/package.nix
index baaf309226cb..affa19c7da33 100644
--- a/pkgs/by-name/mo/moralerspace/package.nix
+++ b/pkgs/by-name/mo/moralerspace/package.nix
@@ -41,10 +41,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       attrPath = "moralerspace-jpdoc";
       extraArgs = [ "--version=skip" ];
     })
-    (nix-update-script {
-      attrPath = "moralerspace-nf";
-      extraArgs = [ "--version=skip" ];
-    })
   ];
 
   meta = {
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index ec6633dcd4c9..43529ad4e4a4 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1587,6 +1587,7 @@ mapAliases {
   mongodb-4_4 = throw "mongodb-4_4 has been removed, it's end of life since April 2024"; # Added 2024-04-11
   mongodb-5_0 = throw "mongodb-5_0 has been removed, it's end of life since October 2024"; # Added 2024-10-01
   mongodb-6_0 = throw "mongodb-6_0 has been removed, it's end of life since July 2025"; # Added 2025-07-23
+  moralerspace-nf = throw "moralerspace-nf has been removed, use moralerspace instead."; # Added 2025-08-30
   moz-phab = mozphab; # Added 2022-08-09
   mp3info = throw "'mp3info' has been removed due to lack of maintenance upstream. Consider using 'eartag' or 'tagger' instead"; # Added 2024-09-14
   mp3splt = throw "'mp3splt' has been removed due to lack of maintenance upstream."; # Added 2025-05-17
