From: "Leonard-Orlando Jonathan Menzel" <leonard-orlando.jonathan.menzel@stud.th-luebeck.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ankiAddons: always create user_files
Date: Mon, 28 Jul 2025 20:12:42 +0000
Message-ID: <429180.patch.62c24fa98c16@nixpkgs.nixlore.dev>
In-Reply-To: <429180@nixpkgs.nixlore.dev>
References: <429180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429180/commits/62c24fa98c16cf031a44a5bd38f5e9aad876b71c
X-GitHub-Login: lomenzel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/anki/addons/anki-utils.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/games/anki/addons/anki-utils.nix b/pkgs/games/anki/addons/anki-utils.nix
index 56096cf0f4c0..f27d4f511c57 100644
--- a/pkgs/games/anki/addons/anki-utils.nix
+++ b/pkgs/games/anki/addons/anki-utils.nix
@@ -54,7 +54,7 @@
         installPhase = ''
           runHook preInstall
 
-          mkdir -p "$out/$installPrefix"
+          mkdir -p "$out/$installPrefix/user_files"
           find . -mindepth 1 -maxdepth 1 | xargs -d'\n' mv -t "$out/$installPrefix/"
 
           runHook postInstall
@@ -89,7 +89,6 @@
                 rm -f meta.json
                 ln -s ${addonMetaConfig} meta.json
 
-                mkdir -p user_files
                 ${
                   if (userFiles != null) then
                     ''
