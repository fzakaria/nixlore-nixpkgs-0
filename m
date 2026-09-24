From: "Florian Franzen" <Florian.Franzen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] workstyle: add updateScript
Date: Thu, 24 Sep 2026 16:35:19 +0000
Message-ID: <566571.patch.310aea19b4dc@nixpkgs.nixlore.dev>
In-Reply-To: <566571@nixpkgs.nixlore.dev>
References: <566571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566571/commits/310aea19b4dc9d3601b76631d957e143656261ea
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wo/workstyle/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/wo/workstyle/package.nix b/pkgs/by-name/wo/workstyle/package.nix
index 1f67150eb1b8..b0ac6c45e70c 100644
--- a/pkgs/by-name/wo/workstyle/package.nix
+++ b/pkgs/by-name/wo/workstyle/package.nix
@@ -2,6 +2,7 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
+  nix-update-script,
 }:
 
 rustPlatform.buildRustPackage {
@@ -17,6 +18,8 @@ rustPlatform.buildRustPackage {
 
   cargoHash = "sha256-ZGOjfWqPATvDU81BYXX+KF6uTD8hjKCOVLIHn/Kd3Ks=";
 
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+
   meta = {
     description = "Sway workspaces with style";
     homepage = "https://github.com/pierrechevalier83/workstyle";
