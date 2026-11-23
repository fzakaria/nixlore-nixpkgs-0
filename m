From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.redis: 8.1.0 -> 8.2.0
Date: Mon, 23 Nov 2026 18:31:46 +0000
Message-ID: <592210.patch.94d8b71dd8c7@nixpkgs.nixlore.dev>
In-Reply-To: <592210@nixpkgs.nixlore.dev>
References: <592210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592210/commits/94d8b71dd8c715362d780283e7bd9f4f27e673db
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/redis/redis-py/compare/v8.1.0...v8.2.0

Changelog: https://github.com/redis/redis-py/releases/tag/v8.2.0
---
 pkgs/development/python-modules/redis/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/redis/default.nix b/pkgs/development/python-modules/redis/default.nix
index a8e419108252..969e8cb87ef1 100644
--- a/pkgs/development/python-modules/redis/default.nix
+++ b/pkgs/development/python-modules/redis/default.nix
@@ -42,14 +42,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "redis";
-  version = "8.1.0";
+  version = "8.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "redis";
     repo = "redis-py";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-qKrJaI4IaqTzdeaxx7Q7vEvE6qmmtkrRKefkrhCy4Q4=";
+    hash = "sha256-ewB5lI8Db6voz4AQmatsYRtUcdba4q27MBNU9uEFeXg=";
   };
 
   build-system = [ hatchling ];
@@ -111,6 +111,10 @@ buildPythonPackage (finalAttrs: {
     # FIXME package redis-entraid
     "tests/test_asyncio/test_credentials.py"
     "tests/test_credentials.py"
+    # connect to the internet
+    "tests/test_asyncio/test_scenario/test_maint_notifications.py"
+    "tests/test_scenario/test_maint_notifications.py"
+    "tests/test_scenario/test_pubsub.py"
   ];
 
   disabledTests = [
