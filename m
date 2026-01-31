From: "Christina O'Donnell" <cdo@mutix.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mcp-obsidian: init at 0.2.2
Date: Sat, 31 Jan 2026 15:57:10 +0000
Message-ID: <485658.patch.a75f19cab45f@nixpkgs.nixlore.dev>
In-Reply-To: <485658@nixpkgs.nixlore.dev>
References: <485658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485658/commits/a75f19cab45f0efbbad61aa0a805511127623f11
X-GitHub-Login: cdo256
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

MCP server to work with Obsidian via the remote REST plugin.

Uses fetchFromGitHub as PyPI only provides wheel distributions
without source tarballs for this package.
---
 .../python-modules/mcp-obsidian/default.nix   | 46 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/development/python-modules/mcp-obsidian/default.nix

diff --git a/pkgs/development/python-modules/mcp-obsidian/default.nix b/pkgs/development/python-modules/mcp-obsidian/default.nix
new file mode 100644
index 000000000000..97c0d4c377de
--- /dev/null
+++ b/pkgs/development/python-modules/mcp-obsidian/default.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  mcp,
+  python-dotenv,
+  requests,
+}:
+
+buildPythonPackage {
+  pname = "mcp-obsidian";
+  version = "0.2.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "MarkusPfundstein";
+    repo = "mcp-obsidian";
+    rev = "4aac5c2b874a219652e783b13fde2fb89e9fb640";
+    hash = "sha256-CWY4rgJZ8T6zRmJy8ueAk4Dg5QE7+BUSPamUuyAuXpw=";
+  };
+
+  build-system = [
+    hatchling
+  ];
+
+  dependencies = [
+    mcp
+    python-dotenv
+    requests
+  ];
+
+  # pythonImportsCheck disabled because the module requires OBSIDIAN_API_KEY
+  # environment variable to be set at import time
+  pythonImportsCheck = [ ];
+
+  # No tests included in PyPI package
+  doCheck = false;
+
+  meta = {
+    description = "MCP server to work with Obsidian via the remote REST plugin";
+    homepage = "https://github.com/MarkusPfundstein/mcp-obsidian";
+    license = lib.licenses.mit;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8e7c3ab75995..e60ce13a707e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9467,6 +9467,8 @@ self: super: with self; {
 
   mcp = callPackage ../development/python-modules/mcp { };
 
+  mcp-obsidian = callPackage ../development/python-modules/mcp-obsidian { };
+
   mcpadapt = callPackage ../development/python-modules/mcpadapt { };
 
   mcstatus = callPackage ../development/python-modules/mcstatus { };
