From: "Jhyan-Adam" <48757732+Jhyan-Adam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ms-toolsai.jupyter: fix wrong-architecture VSIX on x86_64-linux
Date: Thu, 05 Nov 2026 00:00:41 +0000
Message-ID: <583387.patch.d7b688a482e7@nixpkgs.nixlore.dev>
In-Reply-To: <583387@nixpkgs.nixlore.dev>
References: <583387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583387/commits/d7b688a482e755ab44d202fb3931e2a798d37d33
X-GitHub-Login: Jhyan-Adam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ms-toolsai.jupyter: fix wrong-architecture VSIX on x86_64-linux

Without an explicit arch, the marketplace fetch for this extension's
VSIX resolves to the linux-arm64 asset rather than linux-x64, leaving
the bundled zeromq native addon unloadable on x86_64-linux and forcing
VS Code's Jupyter extension onto its websocket fallback instead of
direct kernel communication.

Mirrors the existing per-platform arch handling already used by other
multi-platform extensions (e.g. ms-vscode.cpptools): fetch the
linux-x64-targeted asset, and give the bundled native addon's RPATH a
pointer to libstdc++ via autoPatchelfHook, since it has none of its own
as a foreign prebuilt binary.

Verified on x86_64-linux: built successfully and the native module
loads and creates a working socket. Other platforms are unchanged.

Assisted-by: Claude Code (claude-sonnet-5)
---
 .../extensions/ms-toolsai.jupyter/default.nix | 28 +++++++++++++++++--
 1 file changed, 25 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/ms-toolsai.jupyter/default.nix b/pkgs/applications/editors/vscode/extensions/ms-toolsai.jupyter/default.nix
index 414b384fb37e..171a27a4f237 100644
--- a/pkgs/applications/editors/vscode/extensions/ms-toolsai.jupyter/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/ms-toolsai.jupyter/default.nix
@@ -1,22 +1,44 @@
 {
   lib,
+  stdenv,
   vscode-utils,
   jq,
   moreutils,
+  autoPatchelfHook,
 }:
 
+let
+  isx86_64Linux = stdenv.hostPlatform.system == "x86_64-linux";
+in
 vscode-utils.buildVscodeMarketplaceExtension {
   mktplcRef = {
     name = "jupyter";
     publisher = "ms-toolsai";
     version = "2025.9.1";
-    hash = "sha256-RZMQAeBHW4sY7lZlxo6YbMoFyzcsW6jOOHLCgtzczzQ=";
-  };
+  }
+  // (
+    if isx86_64Linux then
+      {
+        arch = "linux-x64";
+        hash = "sha256-v5WsVVbz23Dy+Bb7r3NerlUBNDWElL0yOH/oZjYicRk=";
+      }
+    else
+      {
+        hash = "sha256-RZMQAeBHW4sY7lZlxo6YbMoFyzcsW6jOOHLCgtzczzQ=";
+      }
+  );
 
   nativeBuildInputs = [
     jq
     moreutils
-  ];
+  ]
+  ++ lib.optionals isx86_64Linux [ autoPatchelfHook ];
+
+  buildInputs = lib.optionals isx86_64Linux [ (lib.getLib stdenv.cc.cc) ];
+
+  # The bundled musl-tagged prebuild is never loaded on glibc NixOS.
+  # Its own libc is irrelevant and would otherwise be reported as missing.
+  autoPatchelfIgnoreMissingDeps = lib.optionals isx86_64Linux [ "libc.musl-x86_64.so.1" ];
 
   postPatch = ''
     # Patch 'packages.json' so that the expected '__metadata' field exists.
