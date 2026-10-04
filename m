From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] swaymux: add update script
Date: Sun, 04 Oct 2026 11:57:23 +0000
Message-ID: <570133.patch.5058791636bf@nixpkgs.nixlore.dev>
In-Reply-To: <570133@nixpkgs.nixlore.dev>
References: <570133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570133/commits/5058791636bfe05da1d63f803827db4490ae362c
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/swaymux/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/sw/swaymux/package.nix b/pkgs/by-name/sw/swaymux/package.nix
index e2e3443a5cb3..719b04d62feb 100644
--- a/pkgs/by-name/sw/swaymux/package.nix
+++ b/pkgs/by-name/sw/swaymux/package.nix
@@ -5,6 +5,7 @@
   nlohmann_json,
   qt6,
   stdenv,
+  nix-update-script,
 }:
 stdenv.mkDerivation (finalAttrs: {
   version = "1.1";
@@ -30,6 +31,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   doCheck = true;
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     changelog = "https://git.grimmauld.de/Grimmauld/swaymux/commits/branch/main";
     description = "Program to quickly navigate sway";
