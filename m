From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/40] python3Packages.openinference-instrumentation-openai: disable test requiring API access
Date: Thu, 17 Sep 2026 21:42:20 +0000
Message-ID: <564353.patch.065752ffb4b3@nixpkgs.nixlore.dev>
In-Reply-To: <564353@nixpkgs.nixlore.dev>
References: <564353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564353/commits/065752ffb4b3477387a02d6040f7ed36ad282cef
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../openinference-instrumentation-openai/default.nix         | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/openinference-instrumentation-openai/default.nix b/pkgs/development/python-modules/openinference-instrumentation-openai/default.nix
index 60e327ed4294..bb9bf89224ee 100644
--- a/pkgs/development/python-modules/openinference-instrumentation-openai/default.nix
+++ b/pkgs/development/python-modules/openinference-instrumentation-openai/default.nix
@@ -72,6 +72,11 @@ buildPythonPackage (finalAttrs: {
     "test_tool_calls"
   ];
 
+  disabledTestPaths = [
+    # want to connect to OpenAI's API
+    "tests/openinference/instrumentation/openai/test_instrumentor.py"
+  ];
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
