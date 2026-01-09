From: "lelgenio" <lelgenio@lelgenio.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] krita-plugin-gmic: 3.2.4.1 -> 3.6.4.1
Date: Fri, 09 Jan 2026 20:07:05 +0000
Message-ID: <478510.patch.1bb19fddbcba@nixpkgs.nixlore.dev>
In-Reply-To: <478510@nixpkgs.nixlore.dev>
References: <478510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478510/commits/1bb19fddbcba84c4aa48ad18303d2d9df6d834cd
X-GitHub-Login: lelgenio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kr/krita-plugin-gmic/package.nix | 16 +++++++---------
 1 file changed, 7 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/kr/krita-plugin-gmic/package.nix b/pkgs/by-name/kr/krita-plugin-gmic/package.nix
index 3240f4ce7966..e3f5d92c781f 100644
--- a/pkgs/by-name/kr/krita-plugin-gmic/package.nix
+++ b/pkgs/by-name/kr/krita-plugin-gmic/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchFromGitHub,
+  fetchurl,
   cmake,
   extra-cmake-modules,
   fftw,
@@ -11,15 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "krita-plugin-gmic";
-  version = "3.2.4.1";
+  version = "3.6.4.1";
 
-  src = fetchFromGitHub {
-    owner = "amyspark";
-    repo = "gmic";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-SYE8kGvN7iD5OqiEEZpB/eRle67PrB5DojMC79qAQtg=";
+  src = fetchurl {
+    url = "https://files.kde.org/krita/build/dependencies/gmic-${finalAttrs.version}.tar.gz";
+    hash = "sha256-prbGkwFWC+LqK1WDqOwZvX5Q5LQal3dFUXzpILwF+v4=";
   };
-  sourceRoot = "${finalAttrs.src.name}/gmic-qt";
+  sourceRoot = "gmic-v${finalAttrs.version}/gmic-qt";
   dontWrapQtApps = true;
 
   postPatch = ''
@@ -49,7 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   meta = {
-    homepage = "https://github.com/amyspark/gmic";
+    homepage = "https://krita.org";
     description = "GMic plugin for Krita";
     license = lib.licenses.cecill21;
     maintainers = with lib.maintainers; [ lelgenio ];
