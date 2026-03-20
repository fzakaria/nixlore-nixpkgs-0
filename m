From: "Yureka" <yureka@cyberchaos.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lixPackageSets.lix_2_95.lix: init at 2.95.1
Date: Fri, 20 Mar 2026 10:15:09 +0000
Message-ID: <501571.patch.3c63fb91abe9@nixpkgs.nixlore.dev>
In-Reply-To: <501571@nixpkgs.nixlore.dev>
References: <501571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501571/commits/3c63fb91abe9f3f7b28c03fc52fc3dbdfd0c0c3d
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://git.lix.systems/lix-project/lix/releases/tag/2.95.0
---
 pkgs/tools/package-management/lix/default.nix | 22 +++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/pkgs/tools/package-management/lix/default.nix b/pkgs/tools/package-management/lix/default.nix
index 2640659d43d0..72a3c2b46fe5 100644
--- a/pkgs/tools/package-management/lix/default.nix
+++ b/pkgs/tools/package-management/lix/default.nix
@@ -258,6 +258,28 @@ lib.makeExtensible (
       };
     };
 
+    lix_2_95 = self.makeLixScope {
+      attrName = "lix_2_95";
+
+      lix-args = rec {
+        version = "2.95.1";
+
+        src = fetchFromGitea {
+          domain = "git.lix.systems";
+          owner = "lix-project";
+          repo = "lix";
+          rev = version;
+          hash = "sha256-eZEynXdDcrjDMjGVfDhFJJrU5ENal7wlx7bn/wkggTg=";
+        };
+
+        cargoDeps = rustPlatform.fetchCargoVendor {
+          name = "lix-${version}";
+          inherit src;
+          hash = "sha256-a5XtutX+NS4wOqxeqbscWZMs99teKick5+cQfbCRGxQ=";
+        };
+      };
+    };
+
     git = self.makeLixScope {
       attrName = "git";
 
