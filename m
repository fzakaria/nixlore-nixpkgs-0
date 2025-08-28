From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] python313Packages.flametree: modernize
Date: Thu, 28 Aug 2025 10:31:17 +0000
Message-ID: <437875.patch.d5559d26609f@nixpkgs.nixlore.dev>
In-Reply-To: <437875@nixpkgs.nixlore.dev>
References: <437875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437875/commits/d5559d26609f15ed8c8546252e26ec02082d759f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/flametree/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/flametree/default.nix b/pkgs/development/python-modules/flametree/default.nix
index 8070c91bc66e..106d424c9bcc 100644
--- a/pkgs/development/python-modules/flametree/default.nix
+++ b/pkgs/development/python-modules/flametree/default.nix
@@ -6,13 +6,14 @@
   matplotlib,
   pandas,
   pytestCheckHook,
+  setuptools,
   weasyprint,
 }:
 
 buildPythonPackage rec {
   pname = "flametree";
   version = "0.2.1";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Edinburgh-Genome-Foundry";
@@ -21,6 +22,8 @@ buildPythonPackage rec {
     hash = "sha256-5vtDfGmSX5niMXLnMqmafhq6D1gxhxVS3xbOAvQs3Po=";
   };
 
+  build-system = [ setuptools ];
+
   nativeCheckInputs = [
     matplotlib
     pandas
