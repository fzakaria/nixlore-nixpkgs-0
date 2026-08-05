From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.claude-agent-sdk: 0.2.110 -> 0.2.130
Date: Wed, 05 Aug 2026 22:02:32 +0000
Message-ID: <549686.patch.7a33ffe222af@nixpkgs.nixlore.dev>
In-Reply-To: <549686@nixpkgs.nixlore.dev>
References: <549686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549686/commits/7a33ffe222af25bc833e8b4ece6ad6ff2fd31d79
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/anthropics/claude-agent-sdk-python/blob/v0.2.130/CHANGELOG.md
---
 .../python-modules/claude-agent-sdk/default.nix          | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/claude-agent-sdk/default.nix b/pkgs/development/python-modules/claude-agent-sdk/default.nix
index b9aed7f1f68f..8bbc247598db 100644
--- a/pkgs/development/python-modules/claude-agent-sdk/default.nix
+++ b/pkgs/development/python-modules/claude-agent-sdk/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "claude-agent-sdk";
-  version = "0.2.110";
+  version = "0.2.130";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "anthropics";
     repo = "claude-agent-sdk-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-tz26ueGAMFM7sD95FoAzhKHvNo7NV9fYZoKfJy/t8Lw=";
+    hash = "sha256-7hFgXoQ1OlKMrHWc2nhfqPuj1pDRw5OfIOgeGlc4CFw=";
   };
 
   build-system = [ hatchling ];
@@ -48,6 +48,11 @@ buildPythonPackage (finalAttrs: {
     "test_query_with_async_iterable"
   ];
 
+  disabledTestPaths = [
+    # Tests require claude code with is non-free
+    "tests/test_close_cancellation.py"
+  ];
+
   meta = {
     description = "Python SDK for Claude Agent";
     homepage = "https://github.com/anthropics/claude-agent-sdk-python";
