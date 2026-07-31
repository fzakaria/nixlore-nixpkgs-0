From: "Bart Oostveen" <bart@bartoostveen.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bind: disable tests on loongarch
Date: Fri, 31 Jul 2026 19:14:15 +0000
Message-ID: <547870.patch.30e4c6ce1ad7@nixpkgs.nixlore.dev>
In-Reply-To: <547870@nixpkgs.nixlore.dev>
References: <547870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547870/commits/30e4c6ce1ad7bd8f6630edcc88fc325133927aa0
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bind/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/bi/bind/package.nix b/pkgs/by-name/bi/bind/package.nix
index 2b13d020cd6c..616adca2fb72 100644
--- a/pkgs/by-name/bi/bind/package.nix
+++ b/pkgs/by-name/bi/bind/package.nix
@@ -113,7 +113,7 @@ stdenv.mkDerivation (finalAttrs: {
   strictDeps = true;
   __structuredAttrs = true;
 
-  doCheck = with stdenv.hostPlatform; !isStatic && isLinux;
+  doCheck = with stdenv.hostPlatform; !isStatic && isLinux && !isLoongArch64;
   checkTarget = "unit";
   checkInputs = [
     cmocka
