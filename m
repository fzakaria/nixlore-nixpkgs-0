From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] yelp-tools: enable strictDeps and structuredAttrs
Date: Sun, 06 Dec 2026 15:06:42 +0000
Message-ID: <598338.patch.2d3690fa0b51@nixpkgs.nixlore.dev>
In-Reply-To: <598338@nixpkgs.nixlore.dev>
References: <598338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598338/commits/2d3690fa0b51bca31069827f7c40e742680adaa3
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ye/yelp-tools/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ye/yelp-tools/package.nix b/pkgs/by-name/ye/yelp-tools/package.nix
index 887f5a0d05cc..882cdf5d66a3 100644
--- a/pkgs/by-name/ye/yelp-tools/package.nix
+++ b/pkgs/by-name/ye/yelp-tools/package.nix
@@ -18,6 +18,8 @@ python3.pkgs.buildPythonApplication rec {
 
   pyproject = false;
 
+  __structuredAttrs = true;
+
   src = fetchurl {
     url = "mirror://gnome/sources/yelp-tools/${lib.versions.major version}/yelp-tools-${version}.tar.xz";
     sha256 = "PklqQCDUFFuZ/VCKJfoJM2pQOk6JAAKEIecsaksR+QU=";
@@ -27,6 +29,9 @@ python3.pkgs.buildPythonApplication rec {
     pkg-config
     meson
     ninja
+    itstool # build script checks for its presence but I am not sure if anything uses it
+    libxml2 # Meson checks for xmllint
+    libxslt # Meson checks for xsltproc
   ];
 
   propagatedBuildInputs = [
@@ -35,7 +40,6 @@ python3.pkgs.buildPythonApplication rec {
   ];
 
   buildInputs = [
-    itstool # build script checks for its presence but I am not sure if anything uses it
     yelp-xsl
   ];
 
@@ -43,8 +47,6 @@ python3.pkgs.buildPythonApplication rec {
     python3.pkgs.lxml
   ];
 
-  strictDeps = false; # TODO: Meson cannot find xmllint otherwise. Maybe add it to machine file?
-
   doCheck = true;
 
   passthru = {
