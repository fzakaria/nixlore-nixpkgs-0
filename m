From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/21] pkgs/fetchgithub: move constant names to higher scope
Date: Tue, 17 Nov 2026 00:17:50 +0000
Message-ID: <589252.patch.08866fb2c7ae@nixpkgs.nixlore.dev>
In-Reply-To: <589252@nixpkgs.nixlore.dev>
References: <589252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589252/commits/08866fb2c7aebd11b5b471991eb065ac171e6292
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchgithub/default.nix | 37 ++++++++++++----------
 1 file changed, 20 insertions(+), 17 deletions(-)

diff --git a/pkgs/build-support/fetchgithub/default.nix b/pkgs/build-support/fetchgithub/default.nix
index 22694aa44a33..6c7bb8589363 100644
--- a/pkgs/build-support/fetchgithub/default.nix
+++ b/pkgs/build-support/fetchgithub/default.nix
@@ -19,6 +19,25 @@ let
     xor
     ;
 
+  removedPassthruBaseNames = [
+    "owner"
+    "repo"
+    "tag"
+    "rev"
+    "functionName"
+    "private"
+    "githubBase"
+    "varPrefix"
+  ];
+  # useFetchGitArgsWD to exclude from automatic passing.
+  # Other useFetchGitArgsWD will pass down to fetchgit.
+  excludeUseFetchGitArgNames = [
+    "forceFetchGit"
+  ];
+
+  removedPassthruFetchGitNames = removedPassthruBaseNames ++ excludeUseFetchGitArgNames;
+  removedPassthruFetchZipNames = removedPassthruBaseNames ++ attrNames useFetchGitArgsDefault;
+
   # Here defines fetchFromGitHub arguments that determines useFetchGit,
   # The attribute value is their default values.
   # As fetchFromGitHub prefers fetchzip for hash stability,
@@ -40,12 +59,6 @@ let
 
   useFetchGitargsDefaultNonNull = useFetchGitArgsDefault // useFetchGitArgsDefaultNullable;
 
-  # useFetchGitArgsWD to exclude from automatic passing.
-  # Other useFetchGitArgsWD will pass down to fetchgit.
-  excludeUseFetchGitArgNames = [
-    "forceFetchGit"
-  ];
-
   faUseFetchGit = mapAttrs (_: _: true) useFetchGitArgsDefault;
 
   adjustFunctionArgs = f: setFunctionArgs f (faUseFetchGit // functionArgs f);
@@ -125,17 +138,7 @@ decorate (
         position = "${position.file}:${toString position.line}";
       };
     passthruAttrs = removeAttrs args (
-      [
-        "owner"
-        "repo"
-        "tag"
-        "rev"
-        "functionName"
-        "private"
-        "githubBase"
-        "varPrefix"
-      ]
-      ++ (if useFetchGit then excludeUseFetchGitArgNames else attrNames faUseFetchGit)
+      if useFetchGit then removedPassthruFetchGitNames else removedPassthruFetchZipNames
     );
     varBase = "NIX${optionalString (varPrefix != null) "_${varPrefix}"}_GITHUB_PRIVATE_";
     # We prefer fetchzip in cases we don't need submodules as the hash
