From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.clx-sdk-xms: pin 1.0.0 release
Date: Sun, 01 Nov 2026 00:02:46 +0000
Message-ID: <581596.patch.fc277500a90a@nixpkgs.nixlore.dev>
In-Reply-To: <581596@nixpkgs.nixlore.dev>
References: <581596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581596/commits/fc277500a90a875820f2c7a61a6f2a6cccf066e8
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/clx-sdk-xms/default.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/clx-sdk-xms/default.nix b/pkgs/development/python-modules/clx-sdk-xms/default.nix
index b2dcaa54c0d0..6dd48327190e 100644
--- a/pkgs/development/python-modules/clx-sdk-xms/default.nix
+++ b/pkgs/development/python-modules/clx-sdk-xms/default.nix
@@ -5,7 +5,6 @@
   iso8601,
   requests,
   setuptools,
-  unstableGitUpdater,
 }:
 
 buildPythonPackage {
@@ -16,9 +15,10 @@ buildPythonPackage {
   src = fetchFromGitHub {
     owner = "clxcommunications";
     repo = "sdk-xms-python";
+    # Release 1.0.0. Upstream does not tag releases.
     # https://github.com/clxcommunications/sdk-xms-python/issues/4
-    rev = "8d629cd7bcaf91eaafee265a825e3c52191f1425";
-    hash = "sha256-qMR9OT+QAKZGwDuoZVAtfKD3PQB7rEU/iTRjgACVGBs=";
+    rev = "72cb5e8e449c5b37d7fa2d6a31c988694d1d0e0d";
+    hash = "sha256-m3SCW15U8YSl7k019NKfaygSZKkqTr4CRmLmAodXg6o=";
   };
 
   build-system = [ setuptools ];
@@ -30,8 +30,6 @@ buildPythonPackage {
 
   pythonImportsCheck = [ "clx.xms" ];
 
-  passthru.updateScript = unstableGitUpdater { };
-
   meta = {
     description = "Python SDK for the CLX Communications REST API (XMS) for sending and receiving SMS";
     homepage = "https://github.com/clxcommunications/sdk-xms-python";
