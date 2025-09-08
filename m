From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] snallygaster: 0.0.13 -> 0.0.14
Date: Mon, 08 Sep 2025 16:54:23 +0000
Message-ID: <441251.patch.2c7e3d7af640@nixpkgs.nixlore.dev>
In-Reply-To: <441251@nixpkgs.nixlore.dev>
References: <441251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441251/commits/2c7e3d7af640eb3d1afa895692b8b209fb7a0433
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/hannob/snallygaster/releases/tag/v0.0.14
---
 pkgs/by-name/sn/snallygaster/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sn/snallygaster/package.nix b/pkgs/by-name/sn/snallygaster/package.nix
index 986766ef54d3..63be148936bd 100644
--- a/pkgs/by-name/sn/snallygaster/package.nix
+++ b/pkgs/by-name/sn/snallygaster/package.nix
@@ -6,21 +6,21 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "snallygaster";
-  version = "0.0.13";
+  version = "0.0.14";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "hannob";
     repo = "snallygaster";
     tag = "v${version}";
-    hash = "sha256-d94Z/vLOcOa9N8WIgCkiZAciNUzdI4qbGXQOc8KNDEE=";
+    hash = "sha256-H5rptK12p5dRKYjoQ6Nr8hxq8pL/3jFDgX1gnRZABTo=";
   };
 
   build-system = with python3Packages; [ setuptools ];
 
   dependencies = with python3Packages; [
-    beautifulsoup4
     dnspython
+    lxml
     urllib3
   ];
 
@@ -34,6 +34,7 @@ python3Packages.buildPythonApplication rec {
   meta = with lib; {
     description = "Tool to scan for secret files on HTTP servers";
     homepage = "https://github.com/hannob/snallygaster";
+    changelog = "https://github.com/hannob/snallygaster/releases/tag/${src.tag}";
     license = licenses.bsd0;
     maintainers = with maintainers; [ fab ];
     mainProgram = "snallygaster";
