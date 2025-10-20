From: "git@71rd.net" <git@71rd.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] outfly: add update-script
Date: Mon, 20 Oct 2025 14:49:13 +0000
Message-ID: <453887.patch.9c7c304de7cd@nixpkgs.nixlore.dev>
In-Reply-To: <453887@nixpkgs.nixlore.dev>
References: <453887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453887/commits/9c7c304de7cd67071537d684eb86c470e963cdc6
X-GitHub-Login: 71rd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ou/outfly/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ou/outfly/package.nix b/pkgs/by-name/ou/outfly/package.nix
index 1ea75314e8da..28942b48e1ce 100644
--- a/pkgs/by-name/ou/outfly/package.nix
+++ b/pkgs/by-name/ou/outfly/package.nix
@@ -13,6 +13,7 @@
   libxcursor,
   libx11,
   libxi,
+  nix-update-script,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -58,6 +59,8 @@ rustPlatform.buildRustPackage rec {
       categories = [ "Game" ];
     })
   ];
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Breathtaking 3D space game in the rings of Jupiter";
     homepage = "https://yunicode.itch.io/outfly";
