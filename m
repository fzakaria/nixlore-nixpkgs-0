From: "Yiheng He" <yiheng.he@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ankiAddons.ajt-card-management: add nix-update-script
Date: Tue, 10 Nov 2026 00:57:52 +0000
Message-ID: <585818.patch.4d477a794fcb@nixpkgs.nixlore.dev>
In-Reply-To: <585818@nixpkgs.nixlore.dev>
References: <585818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585818/commits/4d477a794fcb80f1b0ae47480875c46d52922005
X-GitHub-Login: hey2022
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/anki/addons/ajt-card-management/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/an/anki/addons/ajt-card-management/default.nix b/pkgs/by-name/an/anki/addons/ajt-card-management/default.nix
index 8f6030b05695..7c9f1a71fd9f 100644
--- a/pkgs/by-name/an/anki/addons/ajt-card-management/default.nix
+++ b/pkgs/by-name/an/anki/addons/ajt-card-management/default.nix
@@ -2,6 +2,7 @@
   lib,
   anki-utils,
   fetchFromGitHub,
+  nix-update-script,
 }:
 
 anki-utils.buildAnkiAddon (finalAttrs: {
@@ -15,6 +16,7 @@ anki-utils.buildAnkiAddon (finalAttrs: {
     fetchSubmodules = true;
   };
   sourceRoot = "${finalAttrs.src.name}/card_management";
+  passthru.updateScript = nix-update-script { };
   meta = {
     description = "Reset, Learn, and Grade cards from the card browser";
     longDescription = ''
