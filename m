From: "Jeremy Fleischman" <me@jfly.fyi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] home-assistant-custom-lovelace-modules.opensprinkler-card: add `passthru.updateScript`
Date: Sun, 29 Nov 2026 06:47:34 +0000
Message-ID: <594914.patch.e922da43629d@nixpkgs.nixlore.dev>
In-Reply-To: <594914@nixpkgs.nixlore.dev>
References: <594914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594914/commits/e922da43629df40e66e000fb53d76eb3836a1067
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also remove unused `fetchurl` while I'm in here.
---
 .../custom-lovelace-modules/opensprinkler-card/package.nix    | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/opensprinkler-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/opensprinkler-card/package.nix
index edd00418bde7..56c683656d48 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/opensprinkler-card/package.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/opensprinkler-card/package.nix
@@ -2,7 +2,7 @@
   lib,
   buildNpmPackage,
   fetchFromGitHub,
-  fetchurl,
+  nix-update-script,
 }:
 
 buildNpmPackage (finalAttrs: {
@@ -29,6 +29,8 @@ buildNpmPackage (finalAttrs: {
     runHook postInstall
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Home Assistant card for collecting OpenSprinkler status";
     homepage = "https://github.com/rianadon/opensprinkler-card";
