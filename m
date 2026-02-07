From: "HigherOrderLogic" <73709188+HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] fetchFromGitea: allow overriding function name
Date: Sat, 07 Feb 2026 04:46:44 +0000
Message-ID: <487838.patch.db29024dbc11@nixpkgs.nixlore.dev>
In-Reply-To: <487838@nixpkgs.nixlore.dev>
References: <487838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487838/commits/db29024dbc110383e66abc6198cd77690e42a2d7
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchgitea/default.nix | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/fetchgitea/default.nix b/pkgs/build-support/fetchgitea/default.nix
index a7910b671e9b..cfa7c592db1f 100644
--- a/pkgs/build-support/fetchgitea/default.nix
+++ b/pkgs/build-support/fetchgitea/default.nix
@@ -3,7 +3,20 @@
 { lib, fetchFromGitHub }:
 
 lib.makeOverridable (
-  { domain, ... }@args:
+  {
+    domain,
+    functionName ? "fetchFromGitea",
+    ...
+  }@args:
 
-  fetchFromGitHub ((removeAttrs args [ "domain" ]) // { githubBase = domain; })
+  fetchFromGitHub (
+    (removeAttrs args [
+      "domain"
+      "functionName"
+    ])
+    // {
+      inherit functionName;
+      githubBase = domain;
+    }
+  )
 )
