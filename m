From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/41] python3Packages.langsmith: 0.14.17 -> 0.15.0
Date: Wed, 18 Nov 2026 23:29:55 +0000
Message-ID: <590152.patch.daea94e7424b@nixpkgs.nixlore.dev>
In-Reply-To: <590152@nixpkgs.nixlore.dev>
References: <590152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590152/commits/daea94e7424b40e0a0d6310369380b9e611eee09
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Devin SWE2
---
 pkgs/development/python-modules/langsmith/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/langsmith/default.nix b/pkgs/development/python-modules/langsmith/default.nix
index ddb39c921f9d..db3c417f3486 100644
--- a/pkgs/development/python-modules/langsmith/default.nix
+++ b/pkgs/development/python-modules/langsmith/default.nix
@@ -41,19 +41,18 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "langsmith";
-  version = "0.14.17";
+  version = "0.15.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "langchain-ai";
     repo = "langsmith-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-D/4tbYB3mKk4mlY7HtBtz/m4Iw/NaDZ5AwyiEkuajqE=";
+    hash = "sha256-N5dv7flAHrXJea8rfYkXLz0NeOpdL1BvBzcDvB1Bq9c=";
   };
 
   postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail "hatchling==" "hatchling>="
+    sed -i -E 's/"hatchling==[^"]+"/"hatchling"/' pyproject.toml
   '';
 
   pythonRelaxDeps = [ "orjson" ];
