From: =?utf-8?q?Kuan_Kl=C3=B6then?= <149398532+juacamole@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tapioca: init at 1.2.0
Date: Wed, 23 Sep 2026 11:25:03 +0000
Message-ID: <566153.patch.66e2fec56fdd@nixpkgs.nixlore.dev>
In-Reply-To: <566153@nixpkgs.nixlore.dev>
References: <566153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566153/commits/66e2fec56fdd9a48e510be4762f369eb6616e427
X-GitHub-Login: juacamole
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-fable-5-1, claude-opus-5)
---
 pkgs/by-name/ta/tapioca/package.nix | 47 +++++++++++++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/ta/tapioca/package.nix

diff --git a/pkgs/by-name/ta/tapioca/package.nix b/pkgs/by-name/ta/tapioca/package.nix
new file mode 100644
index 000000000000..d7c2611d2c8e
--- /dev/null
+++ b/pkgs/by-name/ta/tapioca/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  git,
+}:
+
+buildGoModule (finalAttrs: {
+  __structuredAttrs = true;
+
+  pname = "tapioca";
+  version = "1.2.0";
+
+  src = fetchFromGitHub {
+    owner = "juacamole";
+    repo = "tapioca";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-NcDSk0N7r4UWTM+VhqulCmkXE6LfRvBFoNmwVufAaZU=";
+  };
+
+  vendorHash = "sha256-2Kqk4C+Ovy0wDSTVB/IHv+y3bDhCadontTP3GZ7a8/M=";
+
+  # Installs under both names: Shopify's tapioca gem provides a `tapioca`
+  # binary too, so upstream ships `tapio` for when that one wins PATH.
+
+  nativeCheckInputs = [ git ];
+
+  # The suite drives real git repositories and writes under $HOME.
+  preCheck = ''
+    export HOME=$(mktemp -d)
+  '';
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  meta = {
+    description = "Agentic coding TUI for local and hosted LLMs";
+    homepage = "https://github.com/juacamole/tapioca";
+    changelog = "https://github.com/juacamole/tapioca/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    mainProgram = "tapioca";
+    maintainers = with lib.maintainers; [ juacamole ];
+    platforms = lib.platforms.unix;
+  };
+})
