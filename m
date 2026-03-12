From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] polyphone: fix lrelease path in Makefile
Date: Thu, 12 Mar 2026 18:44:10 +0000
Message-ID: <499342.patch.ddc350c6c0ac@nixpkgs.nixlore.dev>
In-Reply-To: <499342@nixpkgs.nixlore.dev>
References: <499342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499342/commits/ddc350c6c0ace3bc3916319b88d37f613d4f0e1e
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/polyphone/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/po/polyphone/package.nix b/pkgs/by-name/po/polyphone/package.nix
index 070f7d869ffc..a352dbad23dc 100644
--- a/pkgs/by-name/po/polyphone/package.nix
+++ b/pkgs/by-name/po/polyphone/package.nix
@@ -27,6 +27,7 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
     kdePackages.qmake
     kdePackages.qttools
+    kdePackages.qtbase
     kdePackages.wrapQtAppsHook
   ];
 
@@ -48,7 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
   postConfigure = ''
     # Work around https://github.com/NixOS/nixpkgs/issues/214765
     substituteInPlace Makefile \
-      --replace-fail "$(dirname $QMAKE)/lrelease" "${lib.getBin kdePackages.qttools}/bin/lrelease"
+      --replace-fail "${lib.getBin kdePackages.qtbase}/bin/lrelease" "${lib.getBin kdePackages.qttools}/bin/lrelease"
   '';
 
   qmakeFlags = [
