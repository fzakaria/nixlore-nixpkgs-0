From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/12] lib/modules/evalOptionValue: inline mkOptionDefault
Date: Wed, 02 Dec 2026 06:59:01 +0000
Message-ID: <596454.patch.d46196bceb20@nixpkgs.nixlore.dev>
In-Reply-To: <596454@nixpkgs.nixlore.dev>
References: <596454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596454/commits/d46196bceb20a4034964ed1e27fd6b141814ff61
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is one of the most called functions according to NIX_COUNT_CALLS.
---
 lib/modules.nix | 19 ++++++++++++++++---
 1 file changed, 16 insertions(+), 3 deletions(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index 58aa049173b5..6a4619b6d9fe 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -1191,7 +1191,13 @@ let
           [
             {
               file = _file;
-              value = mkOptionDefault options.default;
+              # Inlined `mkOptionDefault options.default`, since this is an
+              # extremely hot function
+              value = {
+                _type = "override";
+                priority = mkOptionDefaultPrio;
+                content = options.default;
+              };
             }
           ]
           ++ defs
@@ -1263,7 +1269,13 @@ let
           [
             {
               file = head opt.declarations;
-              value = mkOptionDefault opt.default;
+              # Inlined `mkOptionDefault opt.default`, since this is an
+              # extremely hot function
+              value = {
+                _type = "override";
+                priority = mkOptionDefaultPrio;
+                content = opt.default;
+              };
             }
           ]
           ++ defs
@@ -1788,7 +1800,8 @@ let
   /**
     Labels a definition with the priority of option declaration defaults.
   */
-  mkOptionDefault = mkOverride 1500;
+  mkOptionDefault = mkOverride mkOptionDefaultPrio;
+  mkOptionDefaultPrio = 1500;
 
   /**
     Labels a definition with the priority used in config sections of non-user modules to set a default.
