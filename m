From: "Damien Nguyen" <ngn.damien@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.dohq-artifactory: 1.0.1 -> 1.0.2
Date: Fri, 20 Nov 2026 22:15:10 +0000
Message-ID: <591033.patch.3c5494862926@nixpkgs.nixlore.dev>
In-Reply-To: <591033@nixpkgs.nixlore.dev>
References: <591033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591033/commits/3c5494862926e730b068edb5466b4c1ed3243bfd
X-GitHub-Login: Takishima
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Fable 5.2)
---
 .../python-modules/dohq-artifactory/default.nix       | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/dohq-artifactory/default.nix b/pkgs/development/python-modules/dohq-artifactory/default.nix
index efcef57ba417..e2b5a970a085 100644
--- a/pkgs/development/python-modules/dohq-artifactory/default.nix
+++ b/pkgs/development/python-modules/dohq-artifactory/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  pythonAtLeast,
   setuptools,
   requests,
   python-dateutil,
@@ -14,17 +13,19 @@
 
 buildPythonPackage rec {
   pname = "dohq-artifactory";
-  version = "1.0.1";
+  version = "1.0.2";
 
   src = fetchFromGitHub {
     owner = "devopshq";
     repo = "artifactory";
     tag = version;
-    hash = "sha256-oGv7sZWi/e9WWa5W82pJ6d8S2d2e9gaoGZ3P/97IWoI=";
+    hash = "sha256-bZdCRYnTi0jt1E2s4LropEClDsNHbKb2XAHwuVpgemU=";
   };
 
-  # https://github.com/devopshq/artifactory/issues/470
-  disabled = pythonAtLeast "3.13";
+  # version.txt in the tagged source holds a placeholder (0.10.0.alpha0)
+  postPatch = ''
+    echo "${version}" > version.txt
+  '';
 
   pyproject = true;
 
