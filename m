From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] helix: fix tree-sitter runtime build
Date: Fri, 26 Jun 2026 16:21:23 +0000
Message-ID: <535723.patch.6ae4a2ab2c9e@nixpkgs.nixlore.dev>
In-Reply-To: <535723@nixpkgs.nixlore.dev>
References: <535723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535723/commits/6ae4a2ab2c9e93e084ce6ad47162ec53dc9ff2a5
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Helix pins older wit and yuck grammar sources that do not have tree-sitter.json, so reset the inherited metadata override in its runtime overlay.
---
 pkgs/by-name/he/helix/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/he/helix/package.nix b/pkgs/by-name/he/helix/package.nix
index 37fc4ea9105d..fe7aca303770 100644
--- a/pkgs/by-name/he/helix/package.nix
+++ b/pkgs/by-name/he/helix/package.nix
@@ -40,6 +40,12 @@
       tree-sitter-vue = prev.tree-sitter-vue.override {
         excludeBrokenTreeSitterJson = false;
       };
+      tree-sitter-wit = prev.tree-sitter-wit.override {
+        excludeBrokenTreeSitterJson = false;
+      };
+      tree-sitter-yuck = prev.tree-sitter-yuck.override {
+        excludeBrokenTreeSitterJson = false;
+      };
     }
   ),
 }:
