From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.clustershell: remove some failing tests
Date: Sat, 14 Nov 2026 07:05:16 +0000
Message-ID: <587992.patch.a9d9d6fefdbf@nixpkgs.nixlore.dev>
In-Reply-To: <587992@nixpkgs.nixlore.dev>
References: <587992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587992/commits/a9d9d6fefdbfa881e50ccc741f37847999e86f5c
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These are trying to import from `.TLib`
---
 .../python-modules/clustershell/default.nix         | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/development/python-modules/clustershell/default.nix b/pkgs/development/python-modules/clustershell/default.nix
index e421c782985a..f9050327ef21 100644
--- a/pkgs/development/python-modules/clustershell/default.nix
+++ b/pkgs/development/python-modules/clustershell/default.nix
@@ -74,6 +74,8 @@ buildPythonPackage (finalAttrs: {
   # https://github.com/cea-hpc/clustershell#test-suite
   #
   # Several tests fail on Darwin
+  #
+  # Lots of them want to import from none exting `.TLib`
   preCheck = ''
     rm tests/CLIClushTest.py
     rm tests/TreeWorkerTest.py
@@ -83,6 +85,17 @@ buildPythonPackage (finalAttrs: {
     rm tests/TaskDistantPdshTest.py
     rm tests/TaskRLimitsTest.py
     rm tests/TreeGatewayTest.py
+    rm tests/WorkerExecTest.py
+    rm tests/TreeTopologyTest.py
+    rm tests/TreeTaskTest.py
+    rm tests/TaskTimerTest.py
+    rm tests/TaskLocalTest.py
+    rm tests/NodeSetGroupTest.py
+    rm tests/MisusageTest.py
+    rm tests/DefaultsTest.py
+    rm tests/CLINodesetTest.py
+    rm tests/CLIConfigTest.py
+    rm tests/CLIClubakTest.py
   '';
 
   postInstall = ''
