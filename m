From: "William Phetsinorath" <william.phetsinorath@shikanime.studio>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] agent-client-protocol: init at 0.7.0
Date: Sat, 13 Dec 2025 00:23:29 +0000
Message-ID: <470305.patch.cae07c9f780c@nixpkgs.nixlore.dev>
In-Reply-To: <470305@nixpkgs.nixlore.dev>
References: <470305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470305/commits/cae07c9f780c515dfefc8156209cb85d8d933f64
X-GitHub-Login: shikanime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: William Phetsinorath <william.phetsinorath@shikanime.studio>
Change-Id: I2617c16050098c675a7d1cbe29194a326a6a6964
---
 .../agent-client-protocol/default.nix         | 37 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/development/python-modules/agent-client-protocol/default.nix

diff --git a/pkgs/development/python-modules/agent-client-protocol/default.nix b/pkgs/development/python-modules/agent-client-protocol/default.nix
new file mode 100644
index 000000000000..1ba238b96152
--- /dev/null
+++ b/pkgs/development/python-modules/agent-client-protocol/default.nix
@@ -0,0 +1,37 @@
+{
+  buildPythonPackage,
+  fetchFromGitHub,
+  lib,
+  pdm-backend,
+  pydantic,
+  python-dateutil,
+}:
+
+buildPythonPackage rec {
+  pname = "agent-client-protocol";
+  version = "0.7.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "agentclientprotocol";
+    repo = "python-sdk";
+    rev = version;
+    hash = "sha256-WgqAm8u/mmMEuObhOp1t1HDL2e00ra9YKXjtDj0NIL8=";
+  };
+
+  build-system = [
+    pdm-backend
+  ];
+
+  dependencies = [
+    pydantic
+    python-dateutil
+  ];
+
+  meta = with lib; {
+    description = "Python SDK for Agent Client Protocol (ACP)";
+    homepage = "https://github.com/agentclientprotocol/python-sdk";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ shikanime ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 605d475eae08..83d34f66c275 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -138,6 +138,8 @@ self: super: with self; {
 
   agate-sql = callPackage ../development/python-modules/agate-sql { };
 
+  agent-client-protocol = callPackage ../development/python-modules/agent-client-protocol { };
+
   agent-py = callPackage ../development/python-modules/agent-py { };
 
   aggdraw = callPackage ../development/python-modules/aggdraw { };
