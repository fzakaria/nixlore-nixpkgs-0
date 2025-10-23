From: "Andrey Kuznetsov" <fear@loathing.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] claudia-statusline: init at 2.16.0
Date: Thu, 23 Oct 2025 18:50:41 +0000
Message-ID: <454990.patch.08917138550d@nixpkgs.nixlore.dev>
In-Reply-To: <454990@nixpkgs.nixlore.dev>
References: <454990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454990/commits/08917138550d03b1157657bd99cf0321d3fb59d2
X-GitHub-Login: onsails
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A high-performance statusline for Claude Code written in Rust.

Features:
- Real-time tracking of Claude API usage costs and context usage
- Git integration showing branch and file changes
- Session duration and burn rate calculations
- SQLite-based persistent stats tracking
- Dark/light theme support

https://github.com/hagan/claudia-statusline
---
 .../by-name/cl/claudia-statusline/package.nix | 32 +++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/cl/claudia-statusline/package.nix

diff --git a/pkgs/by-name/cl/claudia-statusline/package.nix b/pkgs/by-name/cl/claudia-statusline/package.nix
new file mode 100644
index 000000000000..64143cc8508b
--- /dev/null
+++ b/pkgs/by-name/cl/claudia-statusline/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "claudia-statusline";
+  version = "2.16.0";
+
+  src = fetchFromGitHub {
+    owner = "hagan";
+    repo = "claudia-statusline";
+    tag = "v${version}";
+    hash = "sha256-A6BYcHsioybpLRfcHW5KeqnpISFZpMIqVWLEk3Fy6Jc=";
+  };
+
+  cargoHash = "sha256-NAaTUfqhbXFBAh2GQHAFPXjGTC8MnNnTgN1uDA0lhJs=";
+
+  # Tests fail in sandboxed environment due to filesystem and HOME directory requirements
+  doCheck = false;
+
+  meta = {
+    description = "Enhanced statusline for Claude Code - track costs, git status, and context usage in real-time";
+    homepage = "https://github.com/hagan/claudia-statusline";
+    changelog = "https://github.com/hagan/claudia-statusline/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ onsails ];
+    platforms = lib.platforms.unix;
+    mainProgram = "statusline";
+  };
+}
