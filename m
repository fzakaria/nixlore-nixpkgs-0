From: "James Brink" <brink.james@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] python3Packages.ha-mcp, music-assistant, python3Packages.pylitterbot: fix for mcp 2 / fastmcp 4
Date: Sat, 05 Sep 2026 04:19:28 +0000
Message-ID: <560102.patch.b9c3d3694246@nixpkgs.nixlore.dev>
In-Reply-To: <560102@nixpkgs.nixlore.dev>
References: <560102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560102/commits/b9c3d3694246a4f33d0cabc955fba243bb3d90a6
X-GitHub-Login: jamesbrink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- ha-mcp: ToolResult moved to fastmcp.tools.base in FastMCP 4; upstream
  still pins fastmcp==3.4.7.
- music-assistant: mcp 2 renamed McpError to MCPError in the fastmcp_server
  provider and its tests.
- pylitterbot: the optional mcp extra imports mcp.server.fastmcp, which
  mcp 2 removed. Drop fastmcp from the dependencies (the core library does
  not need it) and skip the extra's tests until upstream migrates.
---
 pkgs/by-name/mu/music-assistant/package.nix          |  9 +++++++++
 pkgs/development/python-modules/ha-mcp/default.nix   | 10 ++++++++++
 .../python-modules/pylitterbot/default.nix           | 12 ++++++++++--
 3 files changed, 29 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mu/music-assistant/package.nix b/pkgs/by-name/mu/music-assistant/package.nix
index f588e525b18f..3ae6cb55260d 100644
--- a/pkgs/by-name/mu/music-assistant/package.nix
+++ b/pkgs/by-name/mu/music-assistant/package.nix
@@ -92,6 +92,12 @@ pythonPackages.buildPythonApplication (finalAttrs: {
       --replace-fail "0.0.0" "${finalAttrs.version}" \
       --replace-fail "==" ">="
 
+    # mcp 2 renamed McpError to MCPError; the fastmcp_server provider pins
+    # fastmcp 3 upstream and has not migrated yet (see disabledTestPaths).
+    substituteInPlace \
+      music_assistant/providers/fastmcp_server/tools/_common.py \
+      --replace-fail McpError MCPError
+
     rm -rv \
       music_assistant/providers/airplay/bin/{cliap2-*,cliraop-*} \
       music_assistant/providers/airplay_receiver/bin/{build_binaries.sh,shairport-sync-*} \
@@ -234,6 +240,9 @@ pythonPackages.buildPythonApplication (finalAttrs: {
     "tests/providers/yandex_music"
     "tests/providers/yandex_ynison"
     "tests/providers/zvuk_music"
+    # provider pins fastmcp 3 upstream; elicitation and MCPError semantics
+    # changed in FastMCP 4 / mcp 2 and the tests encode the old behaviour
+    "tests/providers/fastmcp_server"
     # mocking music_assistant.providers.airplay.pairing.AirPlayPairing does not work
     "tests/providers/airplay/test_player.py::test_start_pairing__pin_decision"
   ];
diff --git a/pkgs/development/python-modules/ha-mcp/default.nix b/pkgs/development/python-modules/ha-mcp/default.nix
index c59d5c42ef31..86f8dd88e31a 100644
--- a/pkgs/development/python-modules/ha-mcp/default.nix
+++ b/pkgs/development/python-modules/ha-mcp/default.nix
@@ -31,6 +31,16 @@ buildPythonPackage (finalAttrs: {
     setuptools
   ];
 
+  # Upstream pins fastmcp==3.4.7. The only API it uses that moved in
+  # FastMCP 4 is ToolResult, now exported from fastmcp.tools.base.
+  postPatch = ''
+    substituteInPlace \
+      src/ha_mcp/tools/tools_config_dashboards.py \
+      src/ha_mcp/tools/tools_dashboard_screenshot.py \
+      src/ha_mcp/visibility/enforcement.py \
+      --replace-fail "from fastmcp.tools.tool import" "from fastmcp.tools.base import"
+  '';
+
   pythonRelaxDeps = true;
 
   dependencies = [
diff --git a/pkgs/development/python-modules/pylitterbot/default.nix b/pkgs/development/python-modules/pylitterbot/default.nix
index 37505091f67c..66d6f947762e 100644
--- a/pkgs/development/python-modules/pylitterbot/default.nix
+++ b/pkgs/development/python-modules/pylitterbot/default.nix
@@ -5,7 +5,6 @@
   aioresponses,
   buildPythonPackage,
   deepdiff,
-  fastmcp,
   fetchFromGitHub,
   hatchling,
   pycognito,
@@ -41,11 +40,15 @@ buildPythonPackage (finalAttrs: {
     aiointercept
     aiohttp
     deepdiff
-    fastmcp
     pycognito
     pyjwt
   ];
 
+  # The optional `mcp` extra imports `mcp.server.fastmcp`, which mcp 2 removed
+  # (FastMCP moved to the fastmcp package). Drop it until pylitterbot migrates;
+  # the core library, which Home Assistant uses, does not import it.
+  # https://github.com/natekspencer/pylitterbot/blob/2025.6.4/pylitterbot/mcp/server.py
+
   nativeCheckInputs = [
     aioresponses
     pytest-aiohttp
@@ -55,6 +58,11 @@ buildPythonPackage (finalAttrs: {
     pytestCheckHook
   ];
 
+  disabledTestPaths = [
+    # exercise the mcp extra, see above
+    "tests/test_mcp_*.py"
+  ];
+
   pythonImportsCheck = [ "pylitterbot" ];
 
   meta = {
