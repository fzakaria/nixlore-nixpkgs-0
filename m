From: =?utf-8?q?Tom=C3=A1s_Rivera?= <tomas.riveral@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] hue-plus: use finalAttrs, tag and hash
Date: Thu, 11 Jun 2026 09:53:48 +0000
Message-ID: <530676.patch.2055a00f76a2@nixpkgs.nixlore.dev>
In-Reply-To: <530676@nixpkgs.nixlore.dev>
References: <530676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530676/commits/2055a00f76a20cf118c8a357fd29a1a0bbe8e652
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hu/hue-plus/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/hu/hue-plus/package.nix b/pkgs/by-name/hu/hue-plus/package.nix
index c229d5df7038..aa59a6105ccf 100644
--- a/pkgs/by-name/hu/hue-plus/package.nix
+++ b/pkgs/by-name/hu/hue-plus/package.nix
@@ -5,7 +5,7 @@
   libsForQt5,
 }:
 
-python3Packages.buildPythonApplication {
+python3Packages.buildPythonApplication (finalAttrs: {
   pname = "hue-plus";
   version = "1.4.5";
   format = "setuptools";
@@ -13,8 +13,8 @@ python3Packages.buildPythonApplication {
   src = fetchFromGitHub {
     owner = "kusti8";
     repo = "hue-plus";
-    rev = "7ce7c4603c6d0ab1da29b0d4080aa05f57bd1760";
-    sha256 = "sha256-dDIJXhB3rmKnawOYJHE7WK38b0M5722zA+yLgpEjDyI=";
+    tag = "v.${finalAttrs.version}"; # Only the latest tag uses a . between v and 1.
+    hash = "sha256-dDIJXhB3rmKnawOYJHE7WK38b0M5722zA+yLgpEjDyI=";
   };
 
   buildInputs = [ libsForQt5.qtbase ];
@@ -45,4 +45,4 @@ python3Packages.buildPythonApplication {
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ garaiza-93 ];
   };
-}
+})
