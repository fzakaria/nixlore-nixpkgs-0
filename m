From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/22] fetchFromCodeBerg: restrucutre with lib.extendMkDerivation but keep proivderName unchanged
Date: Sun, 14 Jun 2026 16:08:53 +0000
Message-ID: <531707.patch.75df79bd883f@nixpkgs.nixlore.dev>
In-Reply-To: <531707@nixpkgs.nixlore.dev>
References: <531707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531707/commits/75df79bd883f7f38b1fcecba0259c2465a732717
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchcodeberg/default.nix | 30 ++++++++++++++------
 1 file changed, 21 insertions(+), 9 deletions(-)

diff --git a/pkgs/build-support/fetchcodeberg/default.nix b/pkgs/build-support/fetchcodeberg/default.nix
index aac1f97a7fdb..44ac5ad32ba8 100644
--- a/pkgs/build-support/fetchcodeberg/default.nix
+++ b/pkgs/build-support/fetchcodeberg/default.nix
@@ -1,11 +1,23 @@
-{ lib, fetchFromGitea }:
+{
+  lib,
+  fetchFromGitea,
+}:
 lib.makeOverridable (
-  args:
-  fetchFromGitea (
-    {
-      domain = "codeberg.org";
-      functionName = "fetchFromCodeberg";
-    }
-    // args
-  )
+  lib.extendMkDerivation {
+    constructDrv = fetchFromGitea;
+    extendDrvArgs =
+      finalAttrs:
+      {
+        domain ? "codeberg.org",
+        # Keep providerName as "Gitea" to have unified netrcImpureVars.
+        functionName ? "fetchFromCodeberg",
+        ...
+      }:
+      {
+        inherit
+          domain
+          functionName
+          ;
+      };
+  }
 )
