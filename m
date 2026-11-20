From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] python3Packages.pysigma-backend-crowdstrike: relax pysigma
Date: Fri, 20 Nov 2026 13:52:09 +0000
Message-ID: <590869.patch.4f5d150aac99@nixpkgs.nixlore.dev>
In-Reply-To: <590869@nixpkgs.nixlore.dev>
References: <590869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590869/commits/4f5d150aac99fe6eb4b5af55efd60aa9e5d68d78
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/sigma-cli/package.nix                         | 4 ++--
 .../python-modules/pysigma-backend-crowdstrike/default.nix    | 2 ++
 2 files changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/si/sigma-cli/package.nix b/pkgs/by-name/si/sigma-cli/package.nix
index 5787a04e6e17..6640fc8f64a5 100644
--- a/pkgs/by-name/si/sigma-cli/package.nix
+++ b/pkgs/by-name/si/sigma-cli/package.nix
@@ -7,14 +7,14 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "sigma-cli";
-  version = "3.1.0";
+  version = "4.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "SigmaHQ";
     repo = "sigma-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-cr9MFKot/A08q0fg4RnSU1Rl7YAOvfoyIC8Loas/+X8=";
+    hash = "sha256-vzynkLHgBiKC6hFBd8XMGypXTu3OsBZHM0/cvnwT34M=";
   };
 
   pythonRelaxDeps = [ "click" ];
diff --git a/pkgs/development/python-modules/pysigma-backend-crowdstrike/default.nix b/pkgs/development/python-modules/pysigma-backend-crowdstrike/default.nix
index d341c38c8fe9..77dd482e156e 100644
--- a/pkgs/development/python-modules/pysigma-backend-crowdstrike/default.nix
+++ b/pkgs/development/python-modules/pysigma-backend-crowdstrike/default.nix
@@ -19,6 +19,8 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-c7+4/55rrVVVdw2Yy8emoiWkyKlCgP4PKdAa1XW+aYM=";
   };
 
+  pythonRelaxDeps = [ "pysigma" ];
+
   build-system = [ poetry-core ];
 
   dependencies = [ pysigma ];
