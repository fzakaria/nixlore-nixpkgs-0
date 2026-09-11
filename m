From: "David Wronek" <david.wronek@mainlining.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] futility: fix cross compile
Date: Fri, 11 Sep 2026 18:46:29 +0000
Message-ID: <562365.patch.7289ddb74c91@nixpkgs.nixlore.dev>
In-Reply-To: <562365@nixpkgs.nixlore.dev>
References: <562365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562365/commits/7289ddb74c91480bff6dcd0a8c5c50453077650f
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes building with `pkgsCross`.

Signed-off-by: David Wronek <david.wronek@mainlining.org>
---
 pkgs/by-name/fu/futility/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/fu/futility/package.nix b/pkgs/by-name/fu/futility/package.nix
index 0736278838a2..41416f226c2d 100644
--- a/pkgs/by-name/fu/futility/package.nix
+++ b/pkgs/by-name/fu/futility/package.nix
@@ -31,6 +31,8 @@ stdenv.mkDerivation {
     patchShebangs ./scripts
     substituteInPlace ./scripts/getversion.sh \
       --replace-fail "unknown" "${branch}"
+    substituteInPlace ./Makefile \
+      --replace-fail "ar qcT" "${stdenv.cc.targetPrefix}ar qcT"
   '';
 
   makeFlags = [
