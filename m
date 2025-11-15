From: "Tyce Herrman" <Tyce.Herrman@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] claude-code-acp: 0.4.5 -> 0.10.3 and add nix-update-script
Date: Sat, 15 Nov 2025 22:45:14 +0000
Message-ID: <462067.patch.88bd3ab984f0@nixpkgs.nixlore.dev>
In-Reply-To: <462067@nixpkgs.nixlore.dev>
References: <462067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462067/commits/88bd3ab984f03bfc6b60b9df0ec2bf06be003c3f
X-GitHub-Login: TyceHerrman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: zed-industries/claude-code-acp@v0.4.5...v0.10.3

Changelog: https://github.com/zed-industries/claude-code-acp/releases/tag/v0.10.3
---
 pkgs/by-name/cl/claude-code-acp/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cl/claude-code-acp/package.nix b/pkgs/by-name/cl/claude-code-acp/package.nix
index 58701b21394f..777aae3fa251 100644
--- a/pkgs/by-name/cl/claude-code-acp/package.nix
+++ b/pkgs/by-name/cl/claude-code-acp/package.nix
@@ -2,20 +2,23 @@
   lib,
   buildNpmPackage,
   fetchFromGitHub,
+  nix-update-script,
 }:
 
 buildNpmPackage (finalAttrs: {
   pname = "claude-code-acp";
-  version = "0.4.5";
+  version = "0.10.3";
 
   src = fetchFromGitHub {
     owner = "zed-industries";
     repo = "claude-code-acp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-kkAQuYP2S5EwIGJV8TLrlYzHOC54vmxEHwwuZD5P1hI=";
+    hash = "sha256-f9NGkSH3+4jB5lyol0iQ/EvCvM+vmJLsMrfgxhYeAHA=";
   };
 
-  npmDepsHash = "sha256-IR88NP1AiR6t/MLDdaZY1Np0AE7wfqEUfmnohaf0ymc=";
+  npmDepsHash = "sha256-I5/f4H/aW+lexBriVZoqIzbhwmdW1eZTMZftoE9XaAs=";
+
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "ACP-compatible coding agent powered by the Claude Code SDK";
