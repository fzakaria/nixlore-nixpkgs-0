From: =?utf-8?q?Dani=C3=ABl_de_Kok?= <me@danieldk.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mlc: 3.9a -> 3.11b
Date: Sun, 24 Aug 2025 18:16:02 +0000
Message-ID: <436538.patch.3062b447501d@nixpkgs.nixlore.dev>
In-Reply-To: <436538@nixpkgs.nixlore.dev>
References: <436538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436538/commits/3062b447501dccaae8ccd7396875317016cb3ba8
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The derivation also did not build anymore, since the mlc 3.9a URL is not
valid anymore.
---
 pkgs/by-name/ml/mlc/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ml/mlc/package.nix b/pkgs/by-name/ml/mlc/package.nix
index ee0bf347bac6..1a9fdf8713ac 100644
--- a/pkgs/by-name/ml/mlc/package.nix
+++ b/pkgs/by-name/ml/mlc/package.nix
@@ -4,13 +4,13 @@
   fetchurl,
   patchelf,
 }:
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (prevAttrs: {
   pname = "mlc";
-  version = "3.9a";
+  version = "3.11b";
 
   src = fetchurl {
-    url = "https://downloadmirror.intel.com/736634/mlc_v${version}.tgz";
-    sha256 = "EDa5V56qCPQxgCu4eddYiWDrk7vkYS0jisnG004L+jQ=";
+    url = "https://downloadmirror.intel.com/834254/mlc_v${prevAttrs.version}.tgz";
+    sha256 = "sha256-XVq9J9FFr1nVZMnFOTgwGgggXwdbm9QfL5K0yO/rKCQ=";
   };
 
   sourceRoot = "Linux";
@@ -34,4 +34,4 @@ stdenv.mkDerivation rec {
     platforms = with platforms; linux;
     mainProgram = "mlc";
   };
-}
+})
