From: "adeci" <alex.decious@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fetchgit, fetchFromGitHub: preserve attributes through overrideAttrs
Date: Sat, 25 Oct 2025 20:38:25 +0000
Message-ID: <455637.patch.ced5d2e9a47e@nixpkgs.nixlore.dev>
In-Reply-To: <455637@nixpkgs.nixlore.dev>
References: <455637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455637/commits/ced5d2e9a47e0ffcfb7c8e8fed1e08891423a690
X-GitHub-Login: adeci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchgit/default.nix    |  9 +++++++--
 pkgs/build-support/fetchgithub/default.nix | 21 +++++++++++++++++++--
 2 files changed, 26 insertions(+), 4 deletions(-)

diff --git a/pkgs/build-support/fetchgit/default.nix b/pkgs/build-support/fetchgit/default.nix
index 45c7599b1c74..806ba325903f 100644
--- a/pkgs/build-support/fetchgit/default.nix
+++ b/pkgs/build-support/fetchgit/default.nix
@@ -68,7 +68,11 @@ lib.makeOverridable (
       rootDir ? "",
       # GIT_CONFIG_GLOBAL (as a file)
       gitConfigFile ? config.gitConfigFile,
-    }:
+      # Passthrough attributes
+      passthru ? { },
+      # Allow other attributes to pass through
+      ...
+    }@args:
 
     /*
       NOTE:
@@ -195,7 +199,8 @@ lib.makeOverridable (
         passthru = {
           gitRepoUrl = url;
           inherit tag;
-        };
+        }
+        // passthru;
       }
   )
 )
diff --git a/pkgs/build-support/fetchgithub/default.nix b/pkgs/build-support/fetchgithub/default.nix
index dfe210f32c41..5cf84bc623bb 100644
--- a/pkgs/build-support/fetchgithub/default.nix
+++ b/pkgs/build-support/fetchgithub/default.nix
@@ -124,6 +124,16 @@ lib.makeOverridable (
               fetchLFS
               ;
             url = gitRepoUrl;
+            passthru = (args.passthru or { }) // {
+              inherit
+                gitRepoUrl
+                owner
+                repo
+                tag
+                ;
+              rev = revWithTag;
+            };
+            meta = newMeta;
           }
           // lib.optionalAttrs (leaveDotGit != null) { inherit leaveDotGit; }
         else
@@ -146,9 +156,16 @@ lib.makeOverridable (
                 "${baseUrl}/archive/${revWithTag}.tar.gz";
             extension = "tar.gz";
 
-            passthru = {
-              inherit gitRepoUrl;
+            passthru = (args.passthru or { }) // {
+              inherit
+                gitRepoUrl
+                owner
+                repo
+                tag
+                ;
+              rev = revWithTag;
             };
+            meta = newMeta;
           }
       )
       // privateAttrs
