From: "BatteredBunny" <ayes2022@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.exllamav2: fix build after g++ bump
Date: Tue, 14 Apr 2026 15:31:21 +0000
Message-ID: <510004.patch.ecd566a91fe9@nixpkgs.nixlore.dev>
In-Reply-To: <510004@nixpkgs.nixlore.dev>
References: <510004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510004/commits/ecd566a91fe9349846bdd6edf611a87e47eb1b20
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
