From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] anki-utils.buildAnkiAddon: add default passthru.updateScript
Date: Wed, 28 Jan 2026 12:32:12 +0000
Message-ID: <484712.patch.0617f3c3088b@nixpkgs.nixlore.dev>
In-Reply-To: <484712@nixpkgs.nixlore.dev>
References: <484712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484712/commits/0617f3c3088bd67aa637b264ea99f0b5b354576a
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most packagess seem to use it. DRY.

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/an/anki/addons/anki-utils.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/an/anki/addons/anki-utils.nix b/pkgs/by-name/an/anki/addons/anki-utils.nix
index 958defb8c241..0a53c4de42b7 100644
--- a/pkgs/by-name/an/anki/addons/anki-utils.nix
+++ b/pkgs/by-name/an/anki/addons/anki-utils.nix
@@ -5,6 +5,7 @@
   lndir,
   formats,
   runCommand,
+  nix-update-script,
 }:
 {
   buildAnkiAddon = lib.extendMkDerivation {
@@ -55,6 +56,7 @@
         '';
 
         passthru = {
+          updateScript = nix-update-script { };
           withConfig =
             {
               # JSON add-on config. The available options for an add-on are in its
