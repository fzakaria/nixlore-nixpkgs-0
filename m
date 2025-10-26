From: "Alois Wohlschlager" <alois1@gmx-topmail.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lixPackageSets.lix_2_94: init at 2.94.0
Date: Sun, 26 Oct 2025 08:48:40 +0000
Message-ID: <455756.patch.0518f011db04@nixpkgs.nixlore.dev>
In-Reply-To: <455756@nixpkgs.nixlore.dev>
References: <455756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455756/commits/0518f011db04993b1aba84f5861a0a8ca1a8c3d1
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/lix/default.nix | 24 ++++++++++++++++++-
 1 file changed, 23 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/package-management/lix/default.nix b/pkgs/tools/package-management/lix/default.nix
index 81fdfafdc0bc..3d402d6fd06e 100644
--- a/pkgs/tools/package-management/lix/default.nix
+++ b/pkgs/tools/package-management/lix/default.nix
@@ -213,6 +213,28 @@ lib.makeExtensible (
       };
     };
 
+    lix_2_94 = self.makeLixScope {
+      attrName = "lix_2_94";
+
+      lix-args = rec {
+        version = "2.94.0";
+
+        src = fetchFromGitea {
+          domain = "git.lix.systems";
+          owner = "lix-project";
+          repo = "lix";
+          rev = version;
+          hash = "sha256-X6X3NhgLnpkgWUbLs0nLjusNx/el3L1EkVm6OHqY2z8=";
+        };
+
+        cargoDeps = rustPlatform.fetchCargoVendor {
+          name = "lix-${version}";
+          inherit src;
+          hash = "sha256-APm8m6SVEAO17BBCka13u85/87Bj+LePP7Y3zHA3Mpg=";
+        };
+      };
+    };
+
     git = self.makeLixScope {
       attrName = "git";
 
@@ -235,7 +257,7 @@ lib.makeExtensible (
       };
     };
 
-    latest = self.lix_2_93;
+    latest = self.lix_2_94;
 
     stable = self.lix_2_93;
 
