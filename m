From: "BatteredBunny" <ayes2022@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.exllamav2: fix build after g++ bump
Date: Mon, 01 Jun 2026 09:22:03 +0000
Message-ID: <526672.patch.dbbb29dee44b@nixpkgs.nixlore.dev>
In-Reply-To: <526672@nixpkgs.nixlore.dev>
References: <526672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526672/commits/dbbb29dee44b8a8924983d3184c8e925cf654bf5
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ecd566a91fe9349846bdd6edf611a87e47eb1b20)
---
 pkgs/development/python-modules/exllamav2/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/exllamav2/default.nix b/pkgs/development/python-modules/exllamav2/default.nix
index 9c14dfb1cbaf..2014fb621c26 100644
--- a/pkgs/development/python-modules/exllamav2/default.nix
+++ b/pkgs/development/python-modules/exllamav2/default.nix
@@ -25,7 +25,7 @@
   torch,
   websockets,
 }:
-buildPythonPackage (finalAttrs: {
+buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
   pname = "exllamav2";
   version = "0.3.2";
   pyproject = true;
