From: "Junaid Q" <j@junaidq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/14] cozempic: init at 1.7.1
Date: Thu, 16 Apr 2026 08:57:01 +0000
Message-ID: <510534.patch.3ebd3e963588@nixpkgs.nixlore.dev>
In-Reply-To: <510534@nixpkgs.nixlore.dev>
References: <510534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510534/commits/3ebd3e963588962f187335f4075b5168bb161c98
X-GitHub-Login: junaidtitan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Context cleaning CLI for Claude Code — prunes bloated JSONL session files,
protects agent teams from compaction, monitors token usage via MCP tools.

Zero runtime dependencies (stdlib only).

Upstream: https://github.com/Ruya-AI/cozempic
Homebrew tap: https://github.com/Ruya-AI/homebrew-cozempic
PyPI: https://pypi.org/project/cozempic/
---
 maintainers/maintainer-list.nix      |  6 ++++++
 pkgs/by-name/co/cozempic/package.nix | 31 ++++++++++++++++++++++++++++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/co/cozempic/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index b29cbc80ba65..b2086d8b5a4a 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -13537,6 +13537,12 @@
     githubId = 39434424;
     name = "Felix Springer";
   };
+  junaidtitan = {
+    email = "j@junaidq.com";
+    github = "junaidtitan";
+    githubId = 23725493;
+    name = "Junaid Q";
+  };
   junestepp = {
     email = "git@junestepp.me";
     github = "junestepp";
diff --git a/pkgs/by-name/co/cozempic/package.nix b/pkgs/by-name/co/cozempic/package.nix
new file mode 100644
index 000000000000..d8dad5b9183f
--- /dev/null
+++ b/pkgs/by-name/co/cozempic/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  python3Packages,
+  fetchPypi,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "cozempic";
+  version = "1.7.1";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-mHjKHg3d5ptHjWbwzgtNWrtJ7MEF9JPlH/+gpzhDaog=";
+  };
+
+  build-system = [ python3Packages.setuptools ];
+
+  # Zero runtime dependencies — Python stdlib only.
+  pythonImportsCheck = [ "cozempic" ];
+
+  meta = {
+    description = "Context cleaning CLI for Claude Code — prune bloat, protect agent teams from compaction";
+    homepage = "https://github.com/Ruya-AI/cozempic";
+    changelog = "https://github.com/Ruya-AI/cozempic/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    mainProgram = "cozempic";
+    maintainers = with lib.maintainers; [ junaidtitan ];
+    platforms = lib.platforms.all;
+  };
+}
