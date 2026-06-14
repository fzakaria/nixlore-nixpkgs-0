From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/22] fetchFromGitHub: reference to fetchFromGitProvider with finalAttrs
Date: Sun, 14 Jun 2026 16:08:39 +0000
Message-ID: <531707.patch.f532f259b816@nixpkgs.nixlore.dev>
In-Reply-To: <531707@nixpkgs.nixlore.dev>
References: <531707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531707/commits/f532f259b816551d056be29f1463e5e4dc61066e
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchgithub/default.nix | 44 +++++++++++-----------
 1 file changed, 22 insertions(+), 22 deletions(-)

diff --git a/pkgs/build-support/fetchgithub/default.nix b/pkgs/build-support/fetchgithub/default.nix
index 58f2765c1c5e..77368ecbb1e4 100644
--- a/pkgs/build-support/fetchgithub/default.nix
+++ b/pkgs/build-support/fetchgithub/default.nix
@@ -2,28 +2,28 @@
   lib,
   fetchFromGitProvider,
 }:
-let
-  decorate =
-    f:
-    lib.makeOverridable (
-      lib.setFunctionArgs f (lib.functionArgs fetchFromGitProvider // lib.functionArgs f)
-    );
-in
-decorate (
-  {
-    githubBase ? "github.com",
-    ...
-  }@args:
-  fetchFromGitProvider (
-    removeAttrs args [
+lib.makeOverridable (
+  lib.extendMkDerivation {
+    constructDrv = fetchFromGitProvider;
+    excludeDrvArgNames = [
       "githubBase"
-    ]
-    // {
-      domain = githubBase;
-      functionName = "fetchFromGitHub";
-      derivationArgs = {
-        inherit githubBase;
+    ];
+    extendDrvArgs =
+      finalAttrs:
+      {
+        domain ? finalAttrs.githubBase,
+        functionName ? "fetchFromGitHub",
+        githubBase ? "github.com",
+        ...
+      }:
+      {
+        inherit
+          domain
+          functionName
+          ;
+        derivationArgs = {
+          inherit githubBase;
+        };
       };
-    }
-  )
+  }
 )
