From: "etwas" <ein@etwas.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mitmproxy: move aioquic v1.2.0 to top-level module definition
Date: Thu, 26 Feb 2026 19:21:10 +0000
Message-ID: <494462.patch.ef7a1aaacc26@nixpkgs.nixlore.dev>
In-Reply-To: <494462@nixpkgs.nixlore.dev>
References: <494462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494462/commits/ef7a1aaacc263e1b5e092afce704693c1ac0ff70
X-GitHub-Login: eetwas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mitmproxy/default.nix       | 18 ++----------------
 pkgs/top-level/python-packages.nix             | 10 ++++++++++
 2 files changed, 12 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/python-modules/mitmproxy/default.nix b/pkgs/development/python-modules/mitmproxy/default.nix
index 975fef721a06..04289631d194 100644
--- a/pkgs/development/python-modules/mitmproxy/default.nix
+++ b/pkgs/development/python-modules/mitmproxy/default.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  aioquic,
+  aioquic_1_2,
   argon2-cffi,
   asgiref,
   bcrypt,
@@ -9,7 +9,6 @@
   certifi,
   cryptography,
   fetchFromGitHub,
-  fetchPypi,
   flask,
   h11,
   h2,
@@ -29,7 +28,6 @@
   pytest-timeout,
   pytest-xdist,
   pytestCheckHook,
-  pythonRelaxDepsHook,
   requests,
   ruamel-yaml,
   setuptools,
@@ -40,18 +38,6 @@
   zstandard,
 }:
 
-let
-  # Workaround for https://github.com/mitmproxy/mitmproxy/pull/7953
-  # nixpkgs' aioquic was updated to 1.3.0, which contains breaking changes that are unpatched in mitmproxy as of right now
-  aioquic' = aioquic.overrideAttrs (old: rec {
-    version = "1.2.0";
-    src = fetchPypi {
-      pname = "aioquic";
-      inherit version;
-      hash = "sha256-+RJjuz9xlIxciRW01Q7jcABPIKQW9n+rPcyQVWx+cZk=";
-    };
-  });
-in
 buildPythonPackage rec {
   pname = "mitmproxy";
   version = "12.2.1";
@@ -81,7 +67,7 @@ buildPythonPackage rec {
   build-system = [ setuptools ];
 
   dependencies = [
-    aioquic'
+    aioquic_1_2
     argon2-cffi
     asgiref
     brotli
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 21b64b48e01d..ec4b0203c571 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -458,6 +458,16 @@ self: super: with self; {
 
   aioquic = callPackage ../development/python-modules/aioquic { };
 
+  aioquic_1_2 = self.aioquic.overrideAttrs rec {
+    version = "1.2.0";
+
+    src = pkgs.fetchPypi {
+      pname = "aioquic";
+      inherit version;
+      hash = "sha256-+RJjuz9xlIxciRW01Q7jcABPIKQW9n+rPcyQVWx+cZk=";
+    };
+  };
+
   aioraven = callPackage ../development/python-modules/aioraven { };
 
   aiorecollect = callPackage ../development/python-modules/aiorecollect { };
