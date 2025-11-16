From: "DashieTM" <fabio.lenherr@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nhentai: Bump urllib3 dependency
Date: Sun, 16 Nov 2025 13:58:36 +0000
Message-ID: <462239.patch.3348120410a7@nixpkgs.nixlore.dev>
In-Reply-To: <462239@nixpkgs.nixlore.dev>
References: <462239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462239/commits/3348120410a70320532b1ed2ed9c79b4deb401dd
X-GitHub-Login: DashieTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nh/nhentai/package.nix | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/nh/nhentai/package.nix b/pkgs/by-name/nh/nhentai/package.nix
index be50623cdefc..dc42621d9d6a 100644
--- a/pkgs/by-name/nh/nhentai/package.nix
+++ b/pkgs/by-name/nh/nhentai/package.nix
@@ -17,14 +17,6 @@ let
             hash = "sha256-MoEee4He7iBj6m0ulPiBmobR84EeSdI2I6QfqDK+8D8=";
           };
         });
-        urllib3 = super.urllib3.overridePythonAttrs (old: rec {
-          version = "1.26.20";
-          src = fetchPypi {
-            pname = "urllib3";
-            inherit version;
-            hash = "sha256-QMLcDGgeR+uPkOfie/b/ffLmd0If1GdW2hFhw5ynDTI=";
-          };
-        });
       };
     in
     python3.override {
@@ -64,6 +56,10 @@ python.pkgs.buildPythonApplication rec {
     chardet
   ];
 
+  pythonRelaxDeps = [
+    "urllib3"
+  ];
+
   meta = {
     homepage = "https://github.com/RicterZ/nhentai";
     description = "CLI tool for downloading doujinshi from adult site(s)";
