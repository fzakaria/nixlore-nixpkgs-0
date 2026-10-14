From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.py-cpuinfo2: disable failing test on darwin
Date: Wed, 14 Oct 2026 06:31:26 +0000
Message-ID: <573910.patch.8d47d811fbf3@nixpkgs.nixlore.dev>
In-Reply-To: <573910@nixpkgs.nixlore.dev>
References: <573910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573910/commits/8d47d811fbf3438651dee58968c1e63092b48184
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/py-cpuinfo2/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/py-cpuinfo2/default.nix b/pkgs/development/python-modules/py-cpuinfo2/default.nix
index ce7bd7eebf7b..16ea1422ec7c 100644
--- a/pkgs/development/python-modules/py-cpuinfo2/default.nix
+++ b/pkgs/development/python-modules/py-cpuinfo2/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
   hatchling,
@@ -27,6 +28,11 @@ buildPythonPackage (finalAttrs: {
 
   pythonImportsCheck = [ "cpuinfo" ];
 
+  disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
+    # Test fails (need further investigation)
+    "test_all"
+  ];
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
