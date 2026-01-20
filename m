From: "Vonfry" <dev@vonfry.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fortune: 3.24.0 -> 3.26.0
Date: Tue, 20 Jan 2026 13:14:00 +0000
Message-ID: <481945.patch.43c2e0b96c8b@nixpkgs.nixlore.dev>
In-Reply-To: <481945@nixpkgs.nixlore.dev>
References: <481945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481945/commits/43c2e0b96c8baf12dd34b185ac281b7c783d7737
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/fortune/package.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fo/fortune/package.nix b/pkgs/by-name/fo/fortune/package.nix
index faf4fb964527..b98527cc59bc 100644
--- a/pkgs/by-name/fo/fortune/package.nix
+++ b/pkgs/by-name/fo/fortune/package.nix
@@ -7,24 +7,31 @@
   perl,
   rinutils,
   fortune,
+  libxslt,
+  docbook-xsl-nons,
   withOffensive ? false,
 }:
 
 stdenv.mkDerivation rec {
   pname = "fortune-mod";
-  version = "3.24.0";
+  version = "3.26.0";
 
   # We use fetchurl instead of fetchFromGitHub because the release pack has some
   # special files.
   src = fetchurl {
     url = "https://github.com/shlomif/fortune-mod/releases/download/fortune-mod-${version}/fortune-mod-${version}.tar.xz";
-    sha256 = "sha256-Hzh4dyVOleq2H5NyV7QmCfKbmU7wVxUxZVu/w6KsdKw=";
+    sha256 = "sha256-rE0UhsrJuZkEkQcTa5QQb+mKSurADsY1sUTEN2S//kw=";
   };
 
   nativeBuildInputs = [
     cmake
-    perl
+    (perl.withPackages (p: [
+      p.PathTiny
+      p.AppXMLDocBookBuilder
+    ]))
     rinutils
+    libxslt
+    docbook-xsl-nons
   ]
   ++ lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
     # "strfile" must be in PATH for cross-compiling builds.
