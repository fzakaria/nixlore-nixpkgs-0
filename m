From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.beanquery: 0.1.0-unstable-2025-01-10 -> 0.2.0
Date: Thu, 24 Jul 2025 06:42:03 +0000
Message-ID: <427977.patch.794b37bae022@nixpkgs.nixlore.dev>
In-Reply-To: <427977@nixpkgs.nixlore.dev>
References: <427977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427977/commits/794b37bae022327503d2c2030c1675ca70081020
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/beanquery/default.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/beanquery/default.nix b/pkgs/development/python-modules/beanquery/default.nix
index 198061c736cf..9e016ec860fc 100644
--- a/pkgs/development/python-modules/beanquery/default.nix
+++ b/pkgs/development/python-modules/beanquery/default.nix
@@ -9,18 +9,16 @@
   setuptools,
   tatsu-lts,
 }:
-buildPythonPackage {
+buildPythonPackage rec {
   pname = "beanquery";
-  version = "0.1.0-unstable-2025-01-10";
+  version = "0.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "beancount";
     repo = "beanquery";
-    # Pinned at commit where tatsu dependency replaced with tatsu-lts
-    # Later snapsot versions break fava build due to API changes at beanquery/shell.py
-    rev = "e77a67996a54eef2e9d77b6352c74a40164e281d";
-    hash = "sha256-XYfKAscm55lY4YjIGTQ6RMFnCPWemfszpheGQ9qjMiM=";
+    tag = "v${version}";
+    hash = "sha256-O7+WCF7s50G14oNTvJAOTvgSoNR9fWcn/m1jv7RHmK8=";
   };
 
   build-system = [ setuptools ];
