From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.zigpy-zboss: replace async-timeout with asyncio.timeout
Date: Mon, 20 Oct 2025 02:01:58 +0000
Message-ID: <453682.patch.5694c90793e4@nixpkgs.nixlore.dev>
In-Reply-To: <453682@nixpkgs.nixlore.dev>
References: <453682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453682/commits/5694c90793e4b6c7b08b3c4ccaef1ff47e03bc04
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/zigpy-zboss/default.nix        | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/zigpy-zboss/default.nix b/pkgs/development/python-modules/zigpy-zboss/default.nix
index 6345cc2de86b..0a7684367172 100644
--- a/pkgs/development/python-modules/zigpy-zboss/default.nix
+++ b/pkgs/development/python-modules/zigpy-zboss/default.nix
@@ -1,8 +1,8 @@
 {
-  async-timeout,
   buildPythonPackage,
   coloredlogs,
   fetchFromGitHub,
+  fetchpatch,
   jsonschema,
   lib,
   pytest-asyncio_0,
@@ -25,10 +25,21 @@ buildPythonPackage rec {
     hash = "sha256-T2R291GeFIsnDRI1tAydTlLamA3LF5tKxKFhPtcEUus=";
   };
 
+  patches = [
+    # https://github.com/kardia-as/zigpy-zboss/pull/66
+    (fetchpatch {
+      name = "replace-async-timeout-with-asyncio-timeout.patch";
+      url = "https://github.com/kardia-as/zigpy-zboss/commit/91688873ddbcd0c2196f0da69a857b2e2bec75a6.patch";
+      excludes = [ "setup.cfg" ];
+      hash = "sha256-aC0+FbbtuHDW3ApJDnTG3TUeNWhzecEYVuiSOik03uU=";
+    })
+  ];
+
+  pythonRemoveDeps = [ "async_timeout" ];
+
   build-system = [ setuptools ];
 
   dependencies = [
-    async-timeout
     coloredlogs
     jsonschema
     voluptuous
