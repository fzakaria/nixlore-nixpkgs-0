From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.posthog: fix tests
Date: Wed, 11 Nov 2026 19:39:31 +0000
Message-ID: <586879.patch.71d91e12af8c@nixpkgs.nixlore.dev>
In-Reply-To: <586879@nixpkgs.nixlore.dev>
References: <586879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586879/commits/71d91e12af8cd17ae367844a0abed055f2374cd5
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/posthog/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/posthog/default.nix b/pkgs/development/python-modules/posthog/default.nix
index e9d28b593cbd..349efa167a89 100644
--- a/pkgs/development/python-modules/posthog/default.nix
+++ b/pkgs/development/python-modules/posthog/default.nix
@@ -73,8 +73,13 @@ buildPythonPackage (finalAttrs: {
     "test_excepthook"
     "test_request"
     "test_upload"
+    # AttributeError: 'CallToolResult' object has no attribute 'structuredContent'
+    # (field changed in mcp2)
+    "test_prepare_tool_result_delivers_into_call_tool_result_models"
   ];
 
+  __darwinAllowLocalNetworking = true; # for the transport tests
+
   meta = {
     description = "Module for interacting with PostHog";
     homepage = "https://github.com/PostHog/posthog-python";
