From: "Nicky Mouha" <nmouha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cbmc-viewer: 3.8 -> 3.11.1
Date: Sun, 09 Nov 2025 22:49:05 +0000
Message-ID: <460176.patch.fd401b431cce@nixpkgs.nixlore.dev>
In-Reply-To: <460176@nixpkgs.nixlore.dev>
References: <460176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460176/commits/fd401b431cceb519da2ee524e8f3322d22dc86d1
X-GitHub-Login: nmouha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cb/cbmc-viewer/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/cb/cbmc-viewer/package.nix b/pkgs/by-name/cb/cbmc-viewer/package.nix
index a4e099092777..1463d7a33864 100644
--- a/pkgs/by-name/cb/cbmc-viewer/package.nix
+++ b/pkgs/by-name/cb/cbmc-viewer/package.nix
@@ -1,17 +1,17 @@
 {
   lib,
   python3Packages,
-  fetchPypi,
+  fetchurl,
 }:
 
 python3Packages.buildPythonApplication rec {
   pname = "cbmc-viewer";
-  version = "3.8";
-  pyproject = true;
+  version = "3.11.1";
+  format = "wheel";
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-JFL06z7lJWZxTALovDBVwNJWenWPUQV9J0qZz3Ek6gI=";
+  src = fetchurl {
+    url = "https://github.com/model-checking/${pname}/releases/download/viewer-${version}/cbmc_viewer-${version}-py3-none-any.whl";
+    hash = "sha256-mT2JPUQ+t3r/MXUTH+OO0dpd/9N85HTuRljSoAm+FgA=";
   };
 
   propagatedBuildInputs = with python3Packages; [
