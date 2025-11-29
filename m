From: =?utf-8?q?Martin_Ha=CC=88cker?= <spamfaenger@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sandbox-runtime: init at unstable-2026-01-11
Date: Sat, 29 Nov 2025 21:26:44 +0000
Message-ID: <466385.patch.890140839e81@nixpkgs.nixlore.dev>
In-Reply-To: <466385@nixpkgs.nixlore.dev>
References: <466385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466385/commits/890140839e815f1b0ab583cd340f4e7ac8ee217b
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/sandbox-runtime/package.nix | 42 +++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/sa/sandbox-runtime/package.nix

diff --git a/pkgs/by-name/sa/sandbox-runtime/package.nix b/pkgs/by-name/sa/sandbox-runtime/package.nix
new file mode 100644
index 000000000000..9337d0d5569d
--- /dev/null
+++ b/pkgs/by-name/sa/sandbox-runtime/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  buildNpmPackage,
+  ripgrep,
+  bubblewrap,
+  socat,
+}:
+
+buildNpmPackage (finalAttrs: {
+  pname = "sandbox-runtime";
+  version = "unstable-2025-11-29";
+
+  src = fetchFromGitHub {
+    owner = "anthropic-experimental";
+    repo = "sandbox-runtime";
+    rev = "f5902cd08e6eb396d148b7cb69cef8d3c7fe7ba7";
+    hash = "sha256-Aab/MtXtAShkH4toQfD2w1tc9kdqXcGjM0/N6HI27TI=";
+  };
+  npmDepsHash = "sha256-bKR7jDF/FYnKvsD77oseqHq/UHg5nRHiPoTxbUOkwNk=";
+
+  buildInputs = [
+    ripgrep
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    bubblewrap
+    socat
+  ];
+
+  meta = {
+    description = ''
+      A lightweight sandboxing tool for enforcing filesystem and network restrictions on arbitrary processes at the OS level, without requiring a container.
+
+      srt uses native OS sandboxing primitives (sandbox-exec on macOS, bubblewrap on Linux) and proxy-based network filtering. It can be used to sandbox the behaviour of agents, local MCP servers, bash commands and arbitrary processes.'';
+    homepage = "https://github.com/anthropic-experimental/sandbox-runtime";
+    license = lib.licenses.asl20;
+    maintainers = [ ];
+    mainProgram = "srt";
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+})
