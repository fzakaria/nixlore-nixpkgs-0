From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] rust/import-cargo-lock: avoid optionalAttrs, use head
Date: Wed, 15 Jul 2026 01:49:08 +0000
Message-ID: <542030.patch.1de59380f947@nixpkgs.nixlore.dev>
In-Reply-To: <542030@nixpkgs.nixlore.dev>
References: <542030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542030/commits/1de59380f9479e84f817c5f4ae3ca37fcfc47153
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/rust/import-cargo-lock.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/build-support/rust/import-cargo-lock.nix b/pkgs/build-support/rust/import-cargo-lock.nix
index 3672666cbfab..28588cd54ed0 100644
--- a/pkgs/build-support/rust/import-cargo-lock.nix
+++ b/pkgs/build-support/rust/import-cargo-lock.nix
@@ -18,10 +18,10 @@ let
     getExe
     hasAttr
     hasPrefix
+    head
     listToAttrs
     mapAttrs'
     match
-    optionalAttrs
     optionalString
     readFile
     removePrefix
@@ -44,10 +44,11 @@ let
       null
     else
       {
-        url = elemAt parts 0;
+        url = head parts;
         sha = elemAt parts 4;
-      }
-      // optionalAttrs (type != null) { inherit type value; };
+        ${if type == null then null else "type"} = type;
+        ${if type == null then null else "value"} = value;
+      };
 
   nameGitSha =
     pkg:
