From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] moralerspace-hwnf: remove
Date: Sat, 30 Aug 2025 07:08:23 +0000
Message-ID: <438534.patch.fa8a1ad94795@nixpkgs.nixlore.dev>
In-Reply-To: <438534@nixpkgs.nixlore.dev>
References: <438534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438534/commits/fa8a1ad94795990111eedcd9471c9eb19b70d090
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/moralerspace-hwnf/package.nix | 28 -------------------
 pkgs/by-name/mo/moralerspace/package.nix      |  4 ---
 pkgs/top-level/aliases.nix                    |  1 +
 3 files changed, 1 insertion(+), 32 deletions(-)
 delete mode 100644 pkgs/by-name/mo/moralerspace-hwnf/package.nix

diff --git a/pkgs/by-name/mo/moralerspace-hwnf/package.nix b/pkgs/by-name/mo/moralerspace-hwnf/package.nix
deleted file mode 100644
index 39615f9b8eb3..000000000000
--- a/pkgs/by-name/mo/moralerspace-hwnf/package.nix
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
-  pname = "moralerspace-hwnf";
-  inherit (moralerspace) version meta;
-
-  src = fetchzip {
-    url = "https://github.com/yuru7/moralerspace/releases/download/v${finalAttrs.version}/MoralerspaceHWNF_v${finalAttrs.version}.zip";
-    hash = "sha256-XRdDcfgwbP5g26xh9rlHRp9i//k5PdRhMExMy3ibN/4=";
-  };
-
-  installPhase = ''
-    runHook preInstall
-
-    install -Dm644 *.ttf -t $out/share/fonts/moralerspace-hwnf
-
-    runHook postInstall
-  '';
-
-  passthru = {
-    inherit (moralerspace) updateScript;
-  };
-})
diff --git a/pkgs/by-name/mo/moralerspace/package.nix b/pkgs/by-name/mo/moralerspace/package.nix
index affa19c7da33..29e1c399a7fe 100644
--- a/pkgs/by-name/mo/moralerspace/package.nix
+++ b/pkgs/by-name/mo/moralerspace/package.nix
@@ -33,10 +33,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       attrPath = "moralerspace-hwjpdoc";
       extraArgs = [ "--version=skip" ];
     })
-    (nix-update-script {
-      attrPath = "moralerspace-hwnf";
-      extraArgs = [ "--version=skip" ];
-    })
     (nix-update-script {
       attrPath = "moralerspace-jpdoc";
       extraArgs = [ "--version=skip" ];
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 43529ad4e4a4..1fedab255848 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1588,6 +1588,7 @@ mapAliases {
   mongodb-5_0 = throw "mongodb-5_0 has been removed, it's end of life since October 2024"; # Added 2024-10-01
   mongodb-6_0 = throw "mongodb-6_0 has been removed, it's end of life since July 2025"; # Added 2025-07-23
   moralerspace-nf = throw "moralerspace-nf has been removed, use moralerspace instead."; # Added 2025-08-30
+  moralerspace-hwnf = throw "moralerspace-hwnf has been removed, use moralerspace-hw instead."; # Added 2025-08-30
   moz-phab = mozphab; # Added 2022-08-09
   mp3info = throw "'mp3info' has been removed due to lack of maintenance upstream. Consider using 'eartag' or 'tagger' instead"; # Added 2024-09-14
   mp3splt = throw "'mp3splt' has been removed due to lack of maintenance upstream."; # Added 2025-05-17
