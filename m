From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.firecrawl-py: migrate to finalAttrs
Date: Thu, 26 Feb 2026 01:08:14 +0000
Message-ID: <494206.patch.40970e914a19@nixpkgs.nixlore.dev>
In-Reply-To: <494206@nixpkgs.nixlore.dev>
References: <494206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494206/commits/40970e914a192f9942fe12a38f419375726bcfa8
X-GitHub-Login: codgician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/firecrawl-py/default.nix            | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/firecrawl-py/default.nix b/pkgs/development/python-modules/firecrawl-py/default.nix
index 70614b4e32d5..efc8e3752b31 100644
--- a/pkgs/development/python-modules/firecrawl-py/default.nix
+++ b/pkgs/development/python-modules/firecrawl-py/default.nix
@@ -12,7 +12,7 @@
   websockets,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "firecrawl-py";
   version = "2.8.0";
   pyproject = true;
@@ -20,11 +20,11 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "mendableai";
     repo = "firecrawl";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-7dB3jdp5jkRiNx63C5sjs3t85fuz5vzurfvYY5jWQyU=";
   };
 
-  sourceRoot = "${src.name}/apps/python-sdk";
+  sourceRoot = "${finalAttrs.src.name}/apps/python-sdk";
 
   build-system = [ setuptools ];
 
@@ -46,8 +46,8 @@ buildPythonPackage rec {
   meta = {
     description = "Turn entire websites into LLM-ready markdown or structured data. Scrape, crawl and extract with a single API";
     homepage = "https://firecrawl.dev";
-    changelog = "https://github.com/mendableai/firecrawl/releases/tag/${src.tag}";
+    changelog = "https://github.com/mendableai/firecrawl/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = [ ];
   };
-}
+})
