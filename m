From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.claude-agent-sdk: 0.2.153 -> 0.2.163
Date: Sun, 04 Oct 2026 15:12:55 +0000
Message-ID: <570187.patch.fbfc841c58c8@nixpkgs.nixlore.dev>
In-Reply-To: <570187@nixpkgs.nixlore.dev>
References: <570187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570187/commits/fbfc841c58c8755f13929311a2e8fb3b2ab1e827
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/anthropics/claude-agent-sdk-python/blob/v0.2.163/CHANGELOG.md
---
 .../python-modules/claude-agent-sdk/default.nix           | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/claude-agent-sdk/default.nix b/pkgs/development/python-modules/claude-agent-sdk/default.nix
index 776baec8032c..fbae3b45e47c 100644
--- a/pkgs/development/python-modules/claude-agent-sdk/default.nix
+++ b/pkgs/development/python-modules/claude-agent-sdk/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "claude-agent-sdk";
-  version = "0.2.153";
+  version = "0.2.163";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "anthropics";
     repo = "claude-agent-sdk-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-lGLTNY+XtudqR0SzkDw+HrU1k53mm37inmczfB5jw4I=";
+    hash = "sha256-QG6y0/VGhyqBMiBarGfHxwF61qieDhzveQtA3cNWPok=";
   };
 
   build-system = [ hatchling ];
@@ -46,6 +46,10 @@ buildPythonPackage (finalAttrs: {
   disabledTests = [
     # Code not available
     "test_query_with_async_iterable"
+    # Tests require claude code with is non-free
+    "test_ceiling_closes_stdin_when_idle_never_comes"
+    "test_caller_who_opted_in_sees_the_frames"
+    "test_follow_up_turn_is_served_and_sdk_frames_stay_hidden"
   ];
 
   disabledTestPaths = [
