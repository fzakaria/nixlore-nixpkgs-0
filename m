From: "Kyle Manna" <kyle@kylemanna.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.ouster-sdk: Fix Darwin socket tests
Date: Sun, 22 Nov 2026 08:47:25 +0000
Message-ID: <591646.patch.2b72e59f91a8@nixpkgs.nixlore.dev>
In-Reply-To: <591646@nixpkgs.nixlore.dev>
References: <591646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591646/commits/2b72e59f91a88836a425c76da2fc77be265a7f64
X-GitHub-Login: kylemanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Allow local networking so the sensor tests can bind UDP sockets on
  loopback in the Darwin sandbox.
- Skip the two discovery tests that bind the fixed mDNS port on Darwin,
  where concurrent builds can contend for that port.

Assisted-by: Codex (GPT-6)
---
 pkgs/development/python-modules/ouster-sdk/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/python-modules/ouster-sdk/default.nix b/pkgs/development/python-modules/ouster-sdk/default.nix
index c1012e869de0..debafb66e5e6 100644
--- a/pkgs/development/python-modules/ouster-sdk/default.nix
+++ b/pkgs/development/python-modules/ouster-sdk/default.nix
@@ -125,6 +125,15 @@ buildPythonPackage (finalAttrs: {
     pytest-asyncio
   ];
 
+  # Sensor tests bind loopback UDP sockets in the Darwin sandbox.
+  __darwinAllowLocalNetworking = true;
+
+  # Concurrent Darwin builds can contend for the mDNS port (UDP 5353).
+  disabledTestPaths = lib.optionals stdenv.hostPlatform.isDarwin [
+    "tests/documentation/test_cli_commands.py::test_discover"
+    "tests/test_discover.py::test_fleetsw_5814"
+  ];
+
   pythonImportsCheck = [
     "ouster.sdk"
     "ouster.cli.core"
