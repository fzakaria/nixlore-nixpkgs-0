From: "AlexAntonik" <antonikavv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.firecrawl-py: fix license
Date: Sun, 04 Oct 2026 11:52:29 +0000
Message-ID: <570132.patch.7af126f217ef@nixpkgs.nixlore.dev>
In-Reply-To: <570132@nixpkgs.nixlore.dev>
References: <570132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570132/commits/7af126f217efc0344da2215e3b89701426639040
X-GitHub-Login: AlexAntonik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: AlexAntonik <antonikavv@gmail.com>
---
 pkgs/development/python-modules/firecrawl-py/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/firecrawl-py/default.nix b/pkgs/development/python-modules/firecrawl-py/default.nix
index 2ccb053ff83f..2fc6ae5dc233 100644
--- a/pkgs/development/python-modules/firecrawl-py/default.nix
+++ b/pkgs/development/python-modules/firecrawl-py/default.nix
@@ -48,7 +48,12 @@ buildPythonPackage (finalAttrs: {
     description = "Turn entire websites into LLM-ready markdown or structured data. Scrape, crawl and extract with a single API";
     homepage = "https://firecrawl.dev";
     changelog = "https://github.com/mendableai/firecrawl/releases/tag/${finalAttrs.src.tag}";
-    license = lib.licenses.mit;
+    license =
+      with lib.licenses;
+      AND [
+        agpl3Only
+        mit
+      ];
     maintainers = [ ];
   };
 })
