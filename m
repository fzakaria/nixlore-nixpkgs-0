From: "Andreas Wendleder" <andreas.wendleder@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.manim: keep HOME for versionCheckHook
Date: Tue, 01 Dec 2026 08:50:44 +0000
Message-ID: <596018.patch.d8c090d99812@nixpkgs.nixlore.dev>
In-Reply-To: <596018@nixpkgs.nixlore.dev>
References: <596018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596018/commits/d8c090d9981247dd6b54078691f8bbf6e6dc299a
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5, claude-opus-5-5)
Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_015nagR3thVVbRLcqE9rSr6w
---
 pkgs/development/python-modules/manim/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/manim/default.nix b/pkgs/development/python-modules/manim/default.nix
index 2e4ec0a4e14c..14c1e9b25845 100644
--- a/pkgs/development/python-modules/manim/default.nix
+++ b/pkgs/development/python-modules/manim/default.nix
@@ -287,6 +287,7 @@ buildPythonPackage (finalAttrs: {
     typst
     versionCheckHook
   ];
+  versionCheckKeepEnvironment = [ "HOME" ];
 
   # about 45 of ~1050 tests failing mostly due to demand for display
   disabledTests = import ./failing_tests.nix;
