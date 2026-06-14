From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/22] fetchFromGitea: based on fetchFromGitHub
Date: Sun, 14 Jun 2026 16:08:52 +0000
Message-ID: <531707.patch.0f09298dd1b7@nixpkgs.nixlore.dev>
In-Reply-To: <531707@nixpkgs.nixlore.dev>
References: <531707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531707/commits/0f09298dd1b77830d6e47e204853472324478f4a
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchgitea/default.nix | 48 ++++++++++++++---------
 1 file changed, 30 insertions(+), 18 deletions(-)

diff --git a/pkgs/build-support/fetchgitea/default.nix b/pkgs/build-support/fetchgitea/default.nix
index cfa7c592db1f..d02e76d47f25 100644
--- a/pkgs/build-support/fetchgitea/default.nix
+++ b/pkgs/build-support/fetchgitea/default.nix
@@ -1,22 +1,34 @@
-# Gitea's URLs are compatible with GitHub
+# Gitea's URLs are largely compatible with GitHub
 
-{ lib, fetchFromGitHub }:
+{
+  lib,
+  fetchFromGitHub,
+}:
 
 lib.makeOverridable (
-  {
-    domain,
-    functionName ? "fetchFromGitea",
-    ...
-  }@args:
-
-  fetchFromGitHub (
-    (removeAttrs args [
-      "domain"
-      "functionName"
-    ])
-    // {
-      inherit functionName;
-      githubBase = domain;
-    }
-  )
+  lib.extendMkDerivation {
+    constructDrv = fetchFromGitHub;
+    extendDrvArgs =
+      finalAttrs:
+      {
+        # Domain required
+        domain,
+        providerName ? "Gitea",
+        # Documentation:
+        # - Gitea: https://docs.gitea.com/api/#tag/repository/operation/repoGetArchive
+        # - Forgejo: https://code.forgejo.org/api/swagger#/repository/repoGetArchive
+        # - Codeberg: https://codeberg.org/api/swagger#/repository/repoGetArchive
+        apiVersion ? 1,
+        ...
+      }:
+      {
+        inherit
+          domain
+          apiVersion
+          providerName
+          ;
+        # Use domain instead of githubBase
+        githubBase = null;
+      };
+  }
 )
