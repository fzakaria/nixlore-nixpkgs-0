From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.imeon-inverter-api: don't depend on async-timeout
Date: Mon, 20 Oct 2025 04:29:13 +0000
Message-ID: <453710.patch.1a53727e5fee@nixpkgs.nixlore.dev>
In-Reply-To: <453710@nixpkgs.nixlore.dev>
References: <453710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453710/commits/1a53727e5feeae2c4bc837c56db85ca757be43ef
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/imeon-inverter-api/default.nix          | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/imeon-inverter-api/default.nix b/pkgs/development/python-modules/imeon-inverter-api/default.nix
index 6eb1bcacc2f3..ccb608ae2186 100644
--- a/pkgs/development/python-modules/imeon-inverter-api/default.nix
+++ b/pkgs/development/python-modules/imeon-inverter-api/default.nix
@@ -4,7 +4,6 @@
   fetchFromGitHub,
   pdm-pep517,
   aiohttp,
-  async-timeout,
 }:
 
 buildPythonPackage rec {
@@ -21,9 +20,13 @@ buildPythonPackage rec {
 
   build-system = [ pdm-pep517 ];
 
+  pythonRemoveDeps = [
+    # https://github.com/Imeon-Inverters-for-Home-Assistant/inverter-api/pull/1
+    "async-timeout"
+  ];
+
   dependencies = [
     aiohttp
-    async-timeout
   ];
 
   pythonImportsCheck = [ "imeon_inverter_api" ];
