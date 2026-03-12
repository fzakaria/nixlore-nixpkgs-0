From: "Ahmed Khanzada" <me@enzu.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] claude-code-acp: 0.16.1 -> 0.21.0, rename to claude-agent-acp
Date: Thu, 12 Mar 2026 19:44:27 +0000
Message-ID: <499357.patch.36a560410203@nixpkgs.nixlore.dev>
In-Reply-To: <499357@nixpkgs.nixlore.dev>
References: <499357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499357/commits/36a560410203ca37c700b6d06851ef1825dbf819
X-GitHub-Login: enzuru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/claude-agent-acp/package.nix | 27 ++++++++++++++++++++
 pkgs/by-name/cl/claude-code-acp/package.nix  | 27 --------------------
 pkgs/development/node-packages/aliases.nix   |  1 +
 3 files changed, 28 insertions(+), 27 deletions(-)
 create mode 100644 pkgs/by-name/cl/claude-agent-acp/package.nix
 delete mode 100644 pkgs/by-name/cl/claude-code-acp/package.nix

diff --git a/pkgs/by-name/cl/claude-agent-acp/package.nix b/pkgs/by-name/cl/claude-agent-acp/package.nix
new file mode 100644
index 000000000000..d8633b21a70a
--- /dev/null
+++ b/pkgs/by-name/cl/claude-agent-acp/package.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+}:
+
+buildNpmPackage (finalAttrs: {
+  pname = "claude-agent-acp";
+  version = "0.21.0";
+
+  src = fetchFromGitHub {
+    owner = "zed-industries";
+    repo = "claude-agent-acp";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-6c6bHuso3diW5ZfHiM2xcxGDTNG0LIL0TZd0MFVpW/E=";
+  };
+
+  npmDepsHash = "sha256-UtiIcjgNCYMFrRpO5AlUbOyutJ3ipwIbcpMi2BqawEk=";
+
+  meta = {
+    description = "ACP-compatible coding agent powered by the Claude Agent SDK";
+    homepage = "https://github.com/zed-industries/claude-agent-acp";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ storopoli ];
+    mainProgram = "claude-agent-acp";
+  };
+})
diff --git a/pkgs/by-name/cl/claude-code-acp/package.nix b/pkgs/by-name/cl/claude-code-acp/package.nix
deleted file mode 100644
index 92c4bec7ade0..000000000000
--- a/pkgs/by-name/cl/claude-code-acp/package.nix
+++ /dev/null
@@ -1,27 +0,0 @@
-{
-  lib,
-  buildNpmPackage,
-  fetchFromGitHub,
-}:
-
-buildNpmPackage (finalAttrs: {
-  pname = "claude-code-acp";
-  version = "0.16.1";
-
-  src = fetchFromGitHub {
-    owner = "zed-industries";
-    repo = "claude-code-acp";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-/HeAz0jdXhLhYGcwTgthrE7cGjKjro30GQUmAn4egXs=";
-  };
-
-  npmDepsHash = "sha256-poTtwIIPHcgQ2uyIUIWVOpHbdDIzVgympa7aHtuSMok=";
-
-  meta = {
-    description = "ACP-compatible coding agent powered by the Claude Code SDK";
-    homepage = "https://github.com/zed-industries/claude-code-acp";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ storopoli ];
-    mainProgram = "claude-code-acp";
-  };
-})
diff --git a/pkgs/development/node-packages/aliases.nix b/pkgs/development/node-packages/aliases.nix
index a673be5d9ab9..6c88feb865a7 100644
--- a/pkgs/development/node-packages/aliases.nix
+++ b/pkgs/development/node-packages/aliases.nix
@@ -78,6 +78,7 @@ mapAliases {
   "@webassemblyjs/wast-refmt-1.11.1" = pkgs.wast-refmt; # Added 2025-11-06
   "@withgraphite/graphite-cli" = pkgs.graphite-cli; # added 2024-01-25
   "@yaegassy/coc-nginx" = pkgs.coc-nginx; # Added 2025-11-08
+  "@zed-industries/claude-code-acp" = pkgs.claude-agent-acp; # Added 2026-03-12
   "@zwave-js/server" = pkgs.zwave-js-server; # Added 2023-09-09
   alex = throw "'alex' has been removed because it was unmaintainable in nixpkgs"; # Added 2026-02-12
   audiosprite = throw "'audiosprite' has been removed because it was abandoned upstream"; # Added 2025-11-14
