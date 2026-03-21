From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.prometrix: 0.1.18-unstable-2024-04-30 -> 0.2.12-unstable-2026-06-08
Date: Sat, 21 Mar 2026 21:00:17 +0000
Message-ID: <502031.patch.59337f5954a1@nixpkgs.nixlore.dev>
In-Reply-To: <502031@nixpkgs.nixlore.dev>
References: <502031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502031/commits/59337f5954a168b156d9a5eddc76dfd948ed2aa4
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/prometrix/default.nix      | 27 +++++++------------
 1 file changed, 9 insertions(+), 18 deletions(-)

diff --git a/pkgs/development/python-modules/prometrix/default.nix b/pkgs/development/python-modules/prometrix/default.nix
index 649602bd5069..738df948204f 100644
--- a/pkgs/development/python-modules/prometrix/default.nix
+++ b/pkgs/development/python-modules/prometrix/default.nix
@@ -3,11 +3,7 @@
   boto3,
   botocore,
   buildPythonPackage,
-  dateparser,
   fetchFromGitHub,
-  matplotlib,
-  numpy,
-  pandas,
   poetry-core,
   prometheus-api-client,
   pydantic,
@@ -16,20 +12,22 @@
 
 buildPythonPackage {
   pname = "prometrix";
-  version = "0.1.18-unstable-2024-04-30";
+  version = "0.2.12-unstable-2026-06-08";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "robusta-dev";
     repo = "prometrix";
-    # https://github.com/robusta-dev/prometrix/issues/19
-    rev = "35128847d46016b88455e0a98f0eeec08d042107";
-    hash = "sha256-g8ZqgL9ETVwpKLMQS7s7A4GpSGfaFEDLOr8JBvFl2C4=";
+    # Upstream does not publish tags or releases, see:
+    # https://github.com/robusta-dev/prometrix/issues/8
+    rev = "4830ebd9726075ac3e12a5644a9e4668c0bba419";
+    hash = "sha256-K8IKfI9vxz251+CZ/L/c1oPxgST6fOiCGJCasw+KBFs=";
   };
 
-  pythonRelaxDeps = [
-    "pydantic"
-    "urllib3"
+  pythonRemoveDeps = [
+    # Added upstream only to pin a transitive dependency for CVE remediation:
+    # https://github.com/robusta-dev/prometrix/commit/9a320185d12c8239a7fda95d78bf928cb0975eb7
+    "zipp"
   ];
 
   build-system = [ poetry-core ];
@@ -37,10 +35,6 @@ buildPythonPackage {
   dependencies = [
     boto3
     botocore
-    dateparser
-    matplotlib
-    numpy
-    pandas
     prometheus-api-client
     pydantic
     requests
@@ -61,8 +55,5 @@ buildPythonPackage {
     homepage = "https://github.com/robusta-dev/prometrix";
     license = lib.licenses.mit;
     maintainers = [ ];
-    # prometheus-api-client 0.5.5 is not working
-    # https://github.com/robusta-dev/prometrix/issues/14
-    broken = lib.versionAtLeast prometheus-api-client.version "0.5.3";
   };
 }
