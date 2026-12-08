From: "jaredmontoya" <49511278+jaredmontoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] whichllm: add version test
Date: Tue, 08 Dec 2026 17:23:52 +0000
Message-ID: <599498.patch.81aef552fc4e@nixpkgs.nixlore.dev>
In-Reply-To: <599498@nixpkgs.nixlore.dev>
References: <599498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599498/commits/81aef552fc4ea9a45796aba487164230575a1c97
X-GitHub-Login: jaredmontoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wh/whichllm/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/wh/whichllm/package.nix b/pkgs/by-name/wh/whichllm/package.nix
index 266db22f7a4a..51c77cd6dc4f 100644
--- a/pkgs/by-name/wh/whichllm/package.nix
+++ b/pkgs/by-name/wh/whichllm/package.nix
@@ -3,6 +3,7 @@
   python3Packages,
   fetchFromGitHub,
   versionCheckHook,
+  testers,
 }:
 
 python3Packages.buildPythonApplication (finalAttrs: {
@@ -45,6 +46,10 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   pythonImportsCheck = [ "whichllm" ];
 
+  passthru = {
+    tests.version = testers.testVersion { package = finalAttrs.finalPackage; };
+  };
+
   meta = {
     description = "Find the local LLM that actually runs and performs best on your hardware";
     homepage = "https://github.com/Andyyyy64/whichllm";
