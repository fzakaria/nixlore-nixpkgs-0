From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/14] elmPackages.elm-git-install: migrate from internal node-packages.nix set
Date: Fri, 14 Nov 2025 23:10:03 +0000
Message-ID: <461751.patch.d10e9c065621@nixpkgs.nixlore.dev>
In-Reply-To: <461751@nixpkgs.nixlore.dev>
References: <461751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461751/commits/d10e9c065621e33344bb2235a492272ac5a3bd9d
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/elm/default.nix    |  2 +
 .../elm/packages/elm-git-install/default.nix  | 33 +++++++++
 .../compilers/elm/packages/node/default.nix   |  4 -
 .../elm/packages/node/node-packages.json      |  2 +-
 .../elm/packages/node/node-packages.nix       | 73 -------------------
 5 files changed, 36 insertions(+), 78 deletions(-)
 create mode 100644 pkgs/development/compilers/elm/packages/elm-git-install/default.nix

diff --git a/pkgs/development/compilers/elm/default.nix b/pkgs/development/compilers/elm/default.nix
index 62fda4d07031..3108ea298ff1 100644
--- a/pkgs/development/compilers/elm/default.nix
+++ b/pkgs/development/compilers/elm/default.nix
@@ -59,6 +59,8 @@ lib.makeScope pkgs.newScope (
 
       elm-doc-preview = callPackage ./packages/elm-doc-preview { };
 
+      elm-git-install = callPackage ./packages/elm-git-install { };
+
       elm-json = callPackage ./packages/elm-json { };
 
       elm-language-server = callPackage ./packages/elm-language-server { };
diff --git a/pkgs/development/compilers/elm/packages/elm-git-install/default.nix b/pkgs/development/compilers/elm/packages/elm-git-install/default.nix
new file mode 100644
index 000000000000..e4147066a54b
--- /dev/null
+++ b/pkgs/development/compilers/elm/packages/elm-git-install/default.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+buildNpmPackage (finalAttrs: {
+  pname = "elm-git-install";
+  version = "0.1.4";
+
+  src = fetchFromGitHub {
+    owner = "robinheghan";
+    repo = "elm-git-install";
+    tag = finalAttrs.version;
+    hash = "sha256-rWmfhAZ4JrmiLZ4N16OvMp6dtZSMHXBNpOsdW0SqRPU=";
+  };
+
+  npmDepsHash = "sha256-/oVW5gm1llA1+AXkzkjlqBEGLaMFyA+zc8HI9nt8Y0Q=";
+
+  dontNpmBuild = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    changelog = "https://github.com/robinheghan/elm-git-install/blob/${finalAttrs.version}/CHANGES.md";
+    description = "Install private Elm packages from any git url";
+    homepage = "https://github.com/robinheghan/elm-git-install";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ pyrox0 ];
+    mainProgram = "elm-git-install";
+  };
+})
diff --git a/pkgs/development/compilers/elm/packages/node/default.nix b/pkgs/development/compilers/elm/packages/node/default.nix
index e88918dc76ec..f63b153ae696 100644
--- a/pkgs/development/compilers/elm/packages/node/default.nix
+++ b/pkgs/development/compilers/elm/packages/node/default.nix
@@ -16,10 +16,6 @@ in
 with self;
 with elmLib;
 {
-  inherit (nodePkgs)
-    elm-git-install
-    ;
-
   create-elm-app = patchNpmElm nodePkgs.create-elm-app // {
     meta =
       with lib;
diff --git a/pkgs/development/compilers/elm/packages/node/node-packages.json b/pkgs/development/compilers/elm/packages/node/node-packages.json
index 58a78ef219c7..87003fa728b1 100644
--- a/pkgs/development/compilers/elm/packages/node/node-packages.json
+++ b/pkgs/development/compilers/elm/packages/node/node-packages.json
@@ -1 +1 @@
-["create-elm-app", "elm-pages", "elm-git-install", "@dillonkearns/elm-graphql"]
+["create-elm-app", "elm-pages", "@dillonkearns/elm-graphql"]
diff --git a/pkgs/development/compilers/elm/packages/node/node-packages.nix b/pkgs/development/compilers/elm/packages/node/node-packages.nix
index 7a361393d206..43599bfc531b 100644
--- a/pkgs/development/compilers/elm/packages/node/node-packages.nix
+++ b/pkgs/development/compilers/elm/packages/node/node-packages.nix
@@ -984,24 +984,6 @@ let
         sha512 = "sw/RMbehRhN68WRtcKCpQOPfnH6lLP4GJfqzi3iYej8tnzpZUDr6UkZYJjcjjC0FWEJOJbyM3PTIwxucUmDG2A==";
       };
     };
-    "@kwsites/file-exists-1.1.1" = {
-      name = "_at_kwsites_slash_file-exists";
-      packageName = "@kwsites/file-exists";
-      version = "1.1.1";
-      src = fetchurl {
-        url = "https://registry.npmjs.org/@kwsites/file-exists/-/file-exists-1.1.1.tgz";
-        sha512 = "m9/5YGR18lIwxSFDwfE3oA7bWuq9kdau6ugN4H2rJeyhFQZcG9AgSHkQtSD15a8WvTgfz9aikZMrKPHvbpqFiw==";
-      };
-    };
-    "@kwsites/promise-deferred-1.1.1" = {
-      name = "_at_kwsites_slash_promise-deferred";
-      packageName = "@kwsites/promise-deferred";
-      version = "1.1.1";
-      src = fetchurl {
-        url = "https://registry.npmjs.org/@kwsites/promise-deferred/-/promise-deferred-1.1.1.tgz";
-        sha512 = "GaHYm+c0O9MjZRu0ongGBRbinu8gVAMd2UZjji6jVmqKtZluZnptXGWhz1E8j8D2HJ3f/yMxKAUC0b+57wncIw==";
-      };
-    };
     "@mrmlnc/readdir-enhanced-2.2.1" = {
       name = "_at_mrmlnc_slash_readdir-enhanced";
       packageName = "@mrmlnc/readdir-enhanced";
@@ -5133,15 +5115,6 @@ let
         sha512 = "0fzj9JxOLfJ+XGLhR8ze3unN0KZCgZwiSSDz168VERjK8Wl8kVSdcu2kspd4s4wtAa1y/qrVRiAA0WclVsu0ng==";
       };
     };
-    "git-clone-able-0.1.2" = {
-      name = "git-clone-able";
-      packageName = "git-clone-able";
-      version = "0.1.2";
-      src = fetchurl {
-        url = "https://registry.npmjs.org/git-clone-able/-/git-clone-able-0.1.2.tgz";
-        sha512 = "0pcXixfRCfLXdkwC/FJxiYEg5sYnbqYqtMmtXRzlKrStI9tLev7G/PDuFH2GmySJQ3ix5YUPRN/OJEuFD827EA==";
-      };
-    };
     "glob-10.4.5" = {
       name = "glob";
       packageName = "glob";
@@ -10344,15 +10317,6 @@ let
         sha512 = "bzyZ1e88w9O1iNJbKnOlvYTrWPDl46O1bG0D3XInv+9tkPrxrN8jUUTiFlDkkmKWgn1M6CfIA13SuGqOa9Korw==";
       };
     };
-    "simple-git-3.28.0" = {
-      name = "simple-git";
-      packageName = "simple-git";
-      version = "3.28.0";
-      src = fetchurl {
-        url = "https://registry.npmjs.org/simple-git/-/simple-git-3.28.0.tgz";
-        sha512 = "Rs/vQRwsn1ILH1oBUy8NucJlXmnnLeLCfcvbSehkPzbv3wwoFWIdtfd6Ndo6ZPhlPsCZ60CPI4rxurnwAa+a2w==";
-      };
-    };
     "simple-swizzle-0.2.2" = {
       name = "simple-swizzle";
       packageName = "simple-swizzle";
@@ -11658,15 +11622,6 @@ let
         sha512 = "aZwGpamFO61g3OlfT7OQCHqhGnW43ieH9WZeP7QxN/G/jS4jfqUkZxoryvJgVPEcrl5NL/ggHsSmLMHuH64Lhg==";
       };
     };
-    "upath-2.0.1" = {
-      name = "upath";
-      packageName = "upath";
-      version = "2.0.1";
-      src = fetchurl {
-        url = "https://registry.npmjs.org/upath/-/upath-2.0.1.tgz";
-        sha512 = "1uEe95xksV1O0CYKXo8vQvN1JEbtJp7lb7C5U9HMsIp6IVwntkH/oNUzyVNQSd4S1sYk2FpSSW44FqMc8qee5w==";
-      };
-    };
     "update-browserslist-db-1.1.3" = {
       name = "update-browserslist-db";
       packageName = "update-browserslist-db";
@@ -15666,34 +15621,6 @@ in
     bypassCache = true;
     reconstructLock = true;
   };
-  elm-git-install = nodeEnv.buildNodePackage {
-    name = "elm-git-install";
-    packageName = "elm-git-install";
-    version = "0.1.4";
-    src = fetchurl {
-      url = "https://registry.npmjs.org/elm-git-install/-/elm-git-install-0.1.4.tgz";
-      sha512 = "XQ0Jl0RruUpcB4thmX0wnTPhB3fup9klyLmWyYOj0oUcpGlNXWr65cNbEMypxguL7sljU4MRMpItQMxeczgGwg==";
-    };
-    dependencies = [
-      sources."@kwsites/file-exists-1.1.1"
-      sources."@kwsites/promise-deferred-1.1.1"
-      sources."debug-4.4.1"
-      sources."git-clone-able-0.1.2"
-      sources."ms-2.1.3"
-      sources."semver-7.7.2"
-      sources."simple-git-3.28.0"
-      sources."upath-2.0.1"
-    ];
-    buildInputs = globalBuildInputs;
-    meta = {
-      description = "A tool for installing private Elm packages from any git url.";
-      homepage = "https://github.com/robinheghan/elm-git-install#readme";
-      license = "BSD-3-Clause";
-    };
-    production = true;
-    bypassCache = true;
-    reconstructLock = true;
-  };
   "@dillonkearns/elm-graphql" = nodeEnv.buildNodePackage {
     name = "_at_dillonkearns_slash_elm-graphql";
     packageName = "@dillonkearns/elm-graphql";
