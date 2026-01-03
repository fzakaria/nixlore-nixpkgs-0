From: "Gliczy" <129636582+Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] rtkit: add update script
Date: Sat, 03 Jan 2026 14:32:10 +0000
Message-ID: <476610.patch.bc9bb50a792b@nixpkgs.nixlore.dev>
In-Reply-To: <476610@nixpkgs.nixlore.dev>
References: <476610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476610/commits/bc9bb50a792b1343caa7527209a0cd83a0c39fff
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8886be2c7b8d94885af6b00ca22bd4ef2bea7911)
---
 pkgs/by-name/rt/rtkit/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/rt/rtkit/package.nix b/pkgs/by-name/rt/rtkit/package.nix
index 0bd91913be6f..05d51c6be7eb 100644
--- a/pkgs/by-name/rt/rtkit/package.nix
+++ b/pkgs/by-name/rt/rtkit/package.nix
@@ -11,6 +11,7 @@
   polkit,
   systemd,
   fetchpatch,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -58,6 +59,8 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.mesonOption "systemd_sysusersdir" "${placeholder "out"}/lib/sysusers.d")
   ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     homepage = "https://gitlab.freedesktop.org/pipewire/rtkit";
     description = "Daemon that hands out real-time priority to processes";
