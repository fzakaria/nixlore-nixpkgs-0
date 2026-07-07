From: "Ben Brown" <ben@demerara.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.configargparse: 1.7.1 -> 1.7.5
Date: Tue, 07 Jul 2026 23:49:09 +0000
Message-ID: <539414.patch.351fe7aaf70d@nixpkgs.nixlore.dev>
In-Reply-To: <539414@nixpkgs.nixlore.dev>
References: <539414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539414/commits/351fe7aaf70d1f73fe112b883bc1afd64175ea8d
X-GitHub-Login: benjamb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/bw2/ConfigArgParse/compare/refs/tags/1.7.1...v1.7.5
---
 .../python-modules/configargparse/default.nix         | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/configargparse/default.nix b/pkgs/development/python-modules/configargparse/default.nix
index cd3b9b93206a..d6cba9cb5b45 100644
--- a/pkgs/development/python-modules/configargparse/default.nix
+++ b/pkgs/development/python-modules/configargparse/default.nix
@@ -6,20 +6,25 @@
   pytestCheckHook,
   pyyaml,
   pythonAtLeast,
+  setuptools-scm,
 }:
 
 buildPythonPackage rec {
   pname = "configargparse";
-  version = "1.7.1";
+  version = "1.7.5";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "bw2";
     repo = "ConfigArgParse";
-    tag = version;
-    hash = "sha256-wrWfQzr0smM83helOEJPbayrEpAtXJYYXIw4JnGLNho=";
+    tag = "v${version}";
+    hash = "sha256-ZRdwA3X1TCv0BIwr1gFeSi6UuziXiazciKw/6ewkpRE=";
   };
 
+  build-system = [
+    setuptools-scm
+  ];
+
   optional-dependencies = {
     yaml = [ pyyaml ];
   };
