From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] endless-sky: meta expansion
Date: Tue, 19 May 2026 20:40:31 +0000
Message-ID: <522056.patch.b07de494a9f9@nixpkgs.nixlore.dev>
In-Reply-To: <522056@nixpkgs.nixlore.dev>
References: <522056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522056/commits/b07de494a9f939f72c8bbdaf1a88c694f413fb1b
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/en/endless-sky/package.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/en/endless-sky/package.nix b/pkgs/by-name/en/endless-sky/package.nix
index 3073e049527c..2ee41e32bb33 100644
--- a/pkgs/by-name/en/endless-sky/package.nix
+++ b/pkgs/by-name/en/endless-sky/package.nix
@@ -68,8 +68,17 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "Sandbox-style space exploration game similar to Elite, Escape Velocity, or Star Control";
+    longDescription = ''
+      Endless Sky is a sandbox-style space exploration game. You start as the captain
+      of a tiny spaceship and can choose what to do from there. The game includes a
+      major plot line and many minor missions, but you can play as a merchant, bounty
+      hunter, or explorer entirely at your own discretion. Trade goods between star
+      systems, upgrade your ship, recruit a fleet, and uncover alien civilisations
+      beyond the boundaries of human space.
+    '';
     mainProgram = "endless-sky";
     homepage = "https://endless-sky.github.io/";
+    changelog = "https://github.com/endless-sky/endless-sky/blob/v${finalAttrs.version}/changelog";
     license = with lib.licenses; [
       gpl3Plus
       cc-by-sa-30
@@ -81,6 +90,6 @@ stdenv.mkDerivation (finalAttrs: {
       lilacious
       philocalyst
     ];
-    platforms = lib.platforms.linux; # Maybe other non-darwin Unix
+    platforms = lib.platforms.all;
   };
 })
