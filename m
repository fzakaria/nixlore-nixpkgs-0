From: "William Phetsinorath" <william.phetsinorath@shikanime.studio>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] mistral-vibe: init at 1.1.3
Date: Sat, 13 Dec 2025 00:23:32 +0000
Message-ID: <470305.patch.7e3e731d2c71@nixpkgs.nixlore.dev>
In-Reply-To: <470305@nixpkgs.nixlore.dev>
References: <470305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470305/commits/7e3e731d2c716be8c59974eb83de3a1795f4db86
X-GitHub-Login: shikanime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: William Phetsinorath <william.phetsinorath@shikanime.studio>
Change-Id: I2617c16050098c675a7d1cbe29194a326a6a6964
---
 doc/release-notes/rl-2605.section.md     |  2 +
 pkgs/by-name/mi/mistral-vibe/package.nix | 65 ++++++++++++++++++++++++
 2 files changed, 67 insertions(+)
 create mode 100644 pkgs/by-name/mi/mistral-vibe/package.nix

diff --git a/doc/release-notes/rl-2605.section.md b/doc/release-notes/rl-2605.section.md
index ae075ecb8f54..26f13a148861 100644
--- a/doc/release-notes/rl-2605.section.md
+++ b/doc/release-notes/rl-2605.section.md
@@ -39,6 +39,8 @@
 
 - Added `dell-bios-fan-control` package and service.
 
+- Added `mistral-vibe` package.
+
 - We now use the upstream wrapper script for Gradle, supporting both the `JAVA_HOME` and `GRADLE_OPTS` environment variables.
 
 ## Nixpkgs Library {#sec-nixpkgs-release-26.05-lib}
diff --git a/pkgs/by-name/mi/mistral-vibe/package.nix b/pkgs/by-name/mi/mistral-vibe/package.nix
new file mode 100644
index 000000000000..9e81a024c46d
--- /dev/null
+++ b/pkgs/by-name/mi/mistral-vibe/package.nix
@@ -0,0 +1,65 @@
+{
+  fetchFromGitHub,
+  lib,
+  python3,
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "mistral-vibe";
+  version = "1.1.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "mistralai";
+    repo = "mistral-vibe";
+    rev = "v${version}";
+    hash = "sha256-m9VeTqe6/d9WWXnYqXrUakVMrOda78A38vUm5ABUFPg=";
+  };
+
+  build-system = with python3.pkgs; [
+    hatch-vcs
+    hatchling
+  ];
+
+  dependencies = with python3.pkgs; [
+    agent-client-protocol
+    aiofiles
+    httpx
+    mcp
+    mistralai
+    packaging
+    pexpect
+    pydantic
+    pydantic-settings
+    pyperclip
+    python-dotenv
+    rich
+    textual
+    textual-speedups
+    tomli-w
+    watchfiles
+  ];
+
+  pythonRelaxDeps = [
+    "agent-client-protocol"
+    "pydantic-settings"
+    "pydantic"
+    "watchfiles"
+  ];
+
+  pythonImportsCheck = [ "vibe.cli.entrypoint" ];
+
+  # The package tries to create a log directory at import time
+  # We need to set HOME to a writable directory for the import check
+  preInstallCheck = ''
+    export HOME=$(mktemp -d)
+  '';
+
+  meta = with lib; {
+    description = " Minimal CLI coding agent";
+    homepage = "https://github.com/mistralai/mistral-vibe";
+    license = licenses.asl20;
+    maintainers = with lib.maintainers; [ shikanime ];
+    mainProgram = "vibe";
+  };
+}
