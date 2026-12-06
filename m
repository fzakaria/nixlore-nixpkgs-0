From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/53] screen-pipe: regenerate Cargo.lock in updateScript
Date: Sun, 06 Dec 2026 03:37:36 +0000
Message-ID: <598188.patch.1a72efe5c9e8@nixpkgs.nixlore.dev>
In-Reply-To: <598188@nixpkgs.nixlore.dev>
References: <598188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598188/commits/1a72efe5c9e89725ee69d81efebecda08cc67d9f
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/screen-pipe/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/sc/screen-pipe/package.nix b/pkgs/by-name/sc/screen-pipe/package.nix
index c19dfb46cd01..0a7ca3ef9c36 100644
--- a/pkgs/by-name/sc/screen-pipe/package.nix
+++ b/pkgs/by-name/sc/screen-pipe/package.nix
@@ -11,6 +11,7 @@
   stdenv,
   alsa-lib,
   libxcb,
+  nix-update-script,
 }:
 rustPlatform.buildRustPackage rec {
   pname = "screen-pipe";
@@ -60,6 +61,8 @@ rustPlatform.buildRustPackage rec {
 
   doCheck = false; # Tests fail to build
 
+  passthru.updateScript = nix-update-script { extraArgs = [ "--generate-lockfile" ]; };
+
   meta = {
     # Marked broken 2025-11-28 because it has failed on Hydra for at least one year.
     broken = true;
