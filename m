From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ankiAddons.buildAnkiAddon: enable strictDeps
Date: Wed, 28 Jan 2026 12:53:45 +0000
Message-ID: <484722.patch.655f1d1c3f3b@nixpkgs.nixlore.dev>
In-Reply-To: <484722@nixpkgs.nixlore.dev>
References: <484722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484722/commits/655f1d1c3f3bbc1a69c0492fa855f42396d1f40c
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In an effort to globally enable strictDeps

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/an/anki/addons/anki-utils.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/an/anki/addons/anki-utils.nix b/pkgs/by-name/an/anki/addons/anki-utils.nix
index 49bb331a0774..958defb8c241 100644
--- a/pkgs/by-name/an/anki/addons/anki-utils.nix
+++ b/pkgs/by-name/an/anki/addons/anki-utils.nix
@@ -21,6 +21,7 @@
           runHook preBuild
           runHook postBuild
         '',
+        strictDeps ? true,
         dontPatchELF ? true,
         dontStrip ? true,
         passthru ? { },
@@ -35,6 +36,7 @@
         inherit
           configurePhase
           buildPhase
+          strictDeps
           dontPatchELF
           dontStrip
           ;
