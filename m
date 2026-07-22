From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.reptor: adjust optional-dependencies
Date: Wed, 22 Jul 2026 19:20:21 +0000
Message-ID: <544653.patch.2131905ebfb6@nixpkgs.nixlore.dev>
In-Reply-To: <544653@nixpkgs.nixlore.dev>
References: <544653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544653/commits/2131905ebfb6cc248884014aa09ea678ae20d522
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/reptor/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/python-modules/reptor/default.nix b/pkgs/development/python-modules/reptor/default.nix
index a1bb99212ca6..95f29cd53e9e 100644
--- a/pkgs/development/python-modules/reptor/default.nix
+++ b/pkgs/development/python-modules/reptor/default.nix
@@ -7,6 +7,8 @@
   django,
   fetchFromGitHub,
   gql,
+  mcp,
+  openai,
   pytestCheckHook,
   pyyaml,
   requests,
@@ -54,7 +56,15 @@ buildPythonPackage (finalAttrs: {
   ];
 
   optional-dependencies = {
+    ai = [ openai ];
+    all = [
+      openai
+      mcp
+      gql
+      deepl
+    ];
     ghostwriter = [ gql ] ++ gql.optional-dependencies.aiohttp;
+    mcp = [ mcp ];
     translate = [ deepl ];
   };
 
