From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python313Packages.anthropic: adjust options-dependencies
Date: Thu, 05 Feb 2026 23:28:37 +0000
Message-ID: <487464.patch.9d47822f0f44@nixpkgs.nixlore.dev>
In-Reply-To: <487464@nixpkgs.nixlore.dev>
References: <487464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487464/commits/9d47822f0f44ac9afb75a3afe8b1dd58ce57632f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/anthropic/default.nix           | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/anthropic/default.nix b/pkgs/development/python-modules/anthropic/default.nix
index ee0e03de351c..9fd45085942c 100644
--- a/pkgs/development/python-modules/anthropic/default.nix
+++ b/pkgs/development/python-modules/anthropic/default.nix
@@ -21,6 +21,10 @@
 
   # optional dependencies
   google-auth,
+  boto3,
+  botocore,
+  aiohttp,
+  httpx-aiohttp,
 
   # test
   dirty-equals,
@@ -67,7 +71,15 @@ buildPythonPackage (finalAttrs: {
   ];
 
   optional-dependencies = {
-    vertex = [ google-auth ];
+    aiohttp = [
+      aiohttp
+      httpx-aiohttp
+    ];
+    bedrock = [
+      boto3
+      botocore
+    ];
+    vertex = [ google-auth ] ++ google-auth.optional-dependencies.requests;
   };
 
   nativeCheckInputs = [
