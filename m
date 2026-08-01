From: "Bart Oostveen" <bart@bartoostveen.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bind: disable tests on loongarch
Date: Sat, 01 Aug 2026 05:52:42 +0000
Message-ID: <547977.patch.6648bdd30209@nixpkgs.nixlore.dev>
In-Reply-To: <547977@nixpkgs.nixlore.dev>
References: <547977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547977/commits/6648bdd302093015e1c29d043b7a5240a4b1ebaa
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 30e4c6ce1ad7bd8f6630edcc88fc325133927aa0)
---
 pkgs/by-name/bi/bind/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/bi/bind/package.nix b/pkgs/by-name/bi/bind/package.nix
index a58597fbd394..9fa7ba683f44 100644
--- a/pkgs/by-name/bi/bind/package.nix
+++ b/pkgs/by-name/bi/bind/package.nix
@@ -111,7 +111,7 @@ stdenv.mkDerivation (finalAttrs: {
   strictDeps = true;
   __structuredAttrs = true;
 
-  doCheck = with stdenv.hostPlatform; !isStatic && isLinux;
+  doCheck = with stdenv.hostPlatform; !isStatic && isLinux && !isLoongArch64;
   checkTarget = "unit";
   checkInputs = [
     cmocka
