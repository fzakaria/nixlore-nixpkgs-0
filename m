From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] strace-tui: init at 1.0.1
Date: Mon, 31 Aug 2026 13:41:50 +0000
Message-ID: <558398.patch.5c6bfcd69512@nixpkgs.nixlore.dev>
In-Reply-To: <558398@nixpkgs.nixlore.dev>
References: <558398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558398/commits/5c6bfcd69512167b3588bde4c442085b22f4d1a3
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/strace-tui/package.nix | 40 ++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/st/strace-tui/package.nix

diff --git a/pkgs/by-name/st/strace-tui/package.nix b/pkgs/by-name/st/strace-tui/package.nix
new file mode 100644
index 000000000000..3d65d1ffa14f
--- /dev/null
+++ b/pkgs/by-name/st/strace-tui/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "strace-tui";
+  version = "1.0.1";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "Rodrigodd";
+    repo = "strace-tui";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-VHBXZ1b5emqroFI5OswxXXq1BFNbm6iJlAAso93+Nr4=";
+  };
+
+  cargoHash = "sha256-8911bjw1v4pq/84L+B+x+WnKxGbTi5Og1xOxcwn9vHI=";
+
+  checkFlags = [
+    "--skip=test_cli_parse_subcommand"
+    "--skip=test_cli_trace_subcommand"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "A terminal user interface (TUI) for visualizing and exploring strace output";
+    homepage = "https://github.com/Rodrigodd/strace-tui";
+    changelog = "https://github.com/Rodrigodd/strace-tui/releases/tag/${finalAttrs.src.tag}";
+    license = with lib.licenses; [
+      asl20
+      mit
+    ];
+    maintainers = with lib.maintainers; [ drupol ];
+    mainProgram = "strace-tui";
+  };
+})
