From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] projecteur: remove obsolete `postPatch` step
Date: Fri, 07 Nov 2025 12:06:40 +0000
Message-ID: <459438.patch.a0e4d5fa7e8a@nixpkgs.nixlore.dev>
In-Reply-To: <459438@nixpkgs.nixlore.dev>
References: <459438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459438/commits/a0e4d5fa7e8a0b92dc0235634aebd32a89cc0b66
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/projecteur/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/os-specific/linux/projecteur/default.nix b/pkgs/os-specific/linux/projecteur/default.nix
index 726728539586..30ae0ba4543d 100644
--- a/pkgs/os-specific/linux/projecteur/default.nix
+++ b/pkgs/os-specific/linux/projecteur/default.nix
@@ -23,10 +23,6 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-F7o93rBjrDTmArTIz8RB/uGBOYE6ny/U7ppk+jEhM5A=";
   };
 
-  postPatch = ''
-    sed '1i#include <array>' -i src/device.h # gcc12
-  '';
-
   buildInputs = [
     qtbase
     qtgraphicaleffects
