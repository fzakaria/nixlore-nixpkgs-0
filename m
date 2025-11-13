From: "HigherOrderLogic" <73709188+HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] changelogen: add update script
Date: Thu, 13 Nov 2025 12:55:04 +0000
Message-ID: <461235.patch.571f174de534@nixpkgs.nixlore.dev>
In-Reply-To: <461235@nixpkgs.nixlore.dev>
References: <461235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461235/commits/571f174de534e7c79b80c118f1f0132a06dcdc43
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/changelogen/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ch/changelogen/package.nix b/pkgs/by-name/ch/changelogen/package.nix
index dd14b2029d0f..7078dbc42df8 100644
--- a/pkgs/by-name/ch/changelogen/package.nix
+++ b/pkgs/by-name/ch/changelogen/package.nix
@@ -5,6 +5,7 @@
   nodejs,
   pnpm_10,
   npmHooks,
+  nix-update-script,
 }:
 let
   pnpm = pnpm_10;
@@ -42,6 +43,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   dontNpmPrune = true;
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Beautiful Changelogs using Conventional Commits";
     homepage = "https://github.com/unjs/changelogen";
