From: "qubitnano" <146656568+qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glances: 4.3.3 -> 4.4.1
Date: Sat, 13 Dec 2025 22:46:35 +0000
Message-ID: <470558.patch.93321a81a182@nixpkgs.nixlore.dev>
In-Reply-To: <470558@nixpkgs.nixlore.dev>
References: <470558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470558/commits/93321a81a18221256e89d388f3a0e463522400f2
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/system/glances/default.nix | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/system/glances/default.nix b/pkgs/applications/system/glances/default.nix
index 5c25b9ebaabf..953c1a0b5010 100644
--- a/pkgs/applications/system/glances/default.nix
+++ b/pkgs/applications/system/glances/default.nix
@@ -24,11 +24,12 @@
   requests,
   prometheus-client,
   shtab,
+  webdriver-manager,
 }:
 
 buildPythonApplication rec {
   pname = "glances";
-  version = "4.3.3";
+  version = "4.4.1";
   pyproject = true;
 
   disabled = isPyPy || pythonOlder "3.9";
@@ -37,7 +38,7 @@ buildPythonApplication rec {
     owner = "nicolargo";
     repo = "glances";
     tag = "v${version}";
-    hash = "sha256-RmGbd8Aa2jJ2DMrBUUoa8mPBa6bGnQd0s0y3p/zP0ng=";
+    hash = "sha256-gKrSBsPOhaOfhKCYDv4yf+YNX3MzH25vfLHtGkgJ4lI=";
   };
 
   build-system = [ setuptools ];
@@ -53,7 +54,13 @@ buildPythonApplication rec {
   ];
 
   # some tests fail in darwin sandbox
-  doCheck = !stdenv.hostPlatform.isDarwin;
+
+  # 4.4.1 refactored test_perf.py which now fails in the nix sandbox. Adding
+  # more than one test to disabledTestPaths passes multiple --ignore-glob to
+  # pytest but glances instead intreprets them as arguments for itself and
+  # fails to even build. Disable all tests for now for >=4.4.1.
+
+  doCheck = !stdenv.hostPlatform.isDarwin && lib.versionOlder version "4.4.1";
 
   dependencies = [
     defusedxml
@@ -68,6 +75,7 @@ buildPythonApplication rec {
     which
     prometheus-client
     shtab
+    webdriver-manager
   ]
   ++ lib.optional stdenv.hostPlatform.isLinux hddtemp;
 
