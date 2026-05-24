From: "Admin" <admin@plan.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 60/85] unsloth: wire llama-cpp's llama-server into the wrapper
Date: Sun, 24 May 2026 16:41:19 +0000
Message-ID: <523674.patch.85152875a557@nixpkgs.nixlore.dev>
In-Reply-To: <523674@nixpkgs.nixlore.dev>
References: <523674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523674/commits/85152875a557d8687ab4a73ea7c69d3a8d2e5145
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Studio's GGUF inference backend looks for LLAMA_SERVER_PATH or a
binary at ~/.unsloth/llama.cpp/, both of which require running the
upstream install.sh. Set LLAMA_SERVER_PATH to nixpkgs' llama-cpp
in makeWrapperArgs so `unsloth studio` can load GGUF models out
of the box.

Co-Authored-By: Claude Opus 4.7 (1M context) <noreply@anthropic.com>
---
 pkgs/by-name/un/unsloth/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/un/unsloth/package.nix b/pkgs/by-name/un/unsloth/package.nix
index d905b520cefa..494a2f743d48 100644
--- a/pkgs/by-name/un/unsloth/package.nix
+++ b/pkgs/by-name/un/unsloth/package.nix
@@ -6,6 +6,7 @@
   nodejs_22,
   cudaPackages,
   gcc,
+  llama-cpp,
 }:
 
 let
@@ -151,6 +152,16 @@ python3.pkgs.buildPythonApplication {
   # NotImplementedError: Unsloth: No NVIDIA GPU found?
   dontUsePythonImportsCheck = true;
 
+  # Studio's GGUF backend probes LLAMA_SERVER_PATH first, then falls
+  # back to ~/.unsloth/llama.cpp (which only exists after install.sh).
+  # Point it at the Nix-built binary so `unsloth studio` can load
+  # GGUF models without the user-side build step.
+  makeWrapperArgs = [
+    "--set-default"
+    "LLAMA_SERVER_PATH"
+    "${lib.getBin llama-cpp}/bin/llama-server"
+  ];
+
   passthru = {
     inherit studio-frontend;
     tests.cuda =
