From: "Anthony ROUSSEL" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] gns3-server: 2.2.56 -> 2.2.56.1
Date: Wed, 04 Feb 2026 20:42:07 +0000
Message-ID: <487038.patch.3f4f2817f916@nixpkgs.nixlore.dev>
In-Reply-To: <487038@nixpkgs.nixlore.dev>
References: <487038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487038/commits/3f4f2817f91653d597c0e3916619e8171dce4723
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/GNS3/gns3-server/compare/v2.2.56...v2.2.56.1
---
 pkgs/by-name/gn/gns3-server/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gn/gns3-server/package.nix b/pkgs/by-name/gn/gns3-server/package.nix
index c817deb471de..767d76988877 100644
--- a/pkgs/by-name/gn/gns3-server/package.nix
+++ b/pkgs/by-name/gn/gns3-server/package.nix
@@ -13,14 +13,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "gns3-server";
-  version = "2.2.56";
+  version = "2.2.56.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "GNS3";
     repo = "gns3-server";
     tag = "v${version}";
-    hash = "sha256-akA6P/ONPioce4pJbg4wAzSvb7aSYGM8NfCs7q9svic=";
+    hash = "sha256-1eYUJtrOfe1DXzxJbT1HQ6oiiiS+xHRG/wg9gOs0uTU=";
   };
 
   # GNS3 2.3.26 requires a static BusyBox for the Docker integration
@@ -29,10 +29,12 @@ python3Packages.buildPythonApplication rec {
   '';
 
   pythonRelaxDeps = [
+    "aiofiles"
     "aiohttp"
     "aiohttp-cors"
     "jsonschema"
     "platformdirs"
+    "psutil"
     "sentry-sdk"
   ];
 
