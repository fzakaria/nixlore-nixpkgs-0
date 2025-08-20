From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] ci/treefmt: add biome for .js files
Date: Wed, 20 Aug 2025 14:35:41 +0000
Message-ID: <435283.patch.4fdb13500630@nixpkgs.nixlore.dev>
In-Reply-To: <435283@nixpkgs.nixlore.dev>
References: <435283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435283/commits/4fdb135006305b8ec13c4d36376439ef65931008
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This excludes doc and pkgs folders, because there are way too many files
to fix at the moment.

(cherry picked from commit 9d5164bdb89b23103e8fb94d6f0bef75ac85f747)
---
 ci/default.nix | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/ci/default.nix b/ci/default.nix
index c75de0ff2b9a..0b24da8f170c 100644
--- a/ci/default.nix
+++ b/ci/default.nix
@@ -42,6 +42,22 @@ let
 
         programs.actionlint.enable = true;
 
+        programs.biome = {
+          enable = true;
+          settings.formatter = {
+            useEditorconfig = true;
+          };
+          settings.javascript.formatter = {
+            quoteStyle = "single";
+            semicolons = "asNeeded";
+          };
+          settings.json.formatter.enabled = false;
+        };
+        settings.formatter.biome.excludes = [
+          "doc/*"
+          "pkgs/*"
+        ];
+
         programs.keep-sorted.enable = true;
 
         # This uses nixfmt underneath,
