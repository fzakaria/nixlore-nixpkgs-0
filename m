From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] jenkins-job-builder: 6.4.4 -> 6.5.0
Date: Sat, 08 Aug 2026 19:08:05 +0000
Message-ID: <550563.patch.8e80630300cd@nixpkgs.nixlore.dev>
In-Reply-To: <550563@nixpkgs.nixlore.dev>
References: <550563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550563/commits/8e80630300cd1ea6eb541c1a74db24aa1de916a5
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
(cherry picked from commit 96a11d00505a49b5a328651bdd41c26e6187f8af)
---
 .../python-modules/jenkins-job-builder/default.nix        | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/jenkins-job-builder/default.nix b/pkgs/development/python-modules/jenkins-job-builder/default.nix
index 83e64b65474b..ef3de8c5dee7 100644
--- a/pkgs/development/python-modules/jenkins-job-builder/default.nix
+++ b/pkgs/development/python-modules/jenkins-job-builder/default.nix
@@ -10,7 +10,7 @@
   six,
   stevedore,
   pytestCheckHook,
-  setuptools,
+  setuptools_80,
   testtools,
   pytest-mock,
   nixosTests,
@@ -18,21 +18,21 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "jenkins-job-builder";
-  version = "6.4.4";
+  version = "6.5.0";
   pyproject = true;
 
   # forge at opendev.org does not provide release tarballs
   src = fetchPypi {
     pname = "jenkins_job_builder";
     inherit (finalAttrs) version;
-    hash = "sha256-7PpCDpe3KLRpt+R/Nu+qxdDxLKWVqTiCPK3j+nNaum8=";
+    hash = "sha256-9E3tWR9olpAZrloh/dxsIztz2PJJfRJrPUzMvpuLFJ0=";
   };
 
   postPatch = ''
     export HOME=$(mktemp -d)
   '';
 
-  build-system = [ setuptools ];
+  build-system = [ setuptools_80 ];
 
   dependencies = [
     pbr
