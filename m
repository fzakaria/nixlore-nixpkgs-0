From: =?utf-8?q?=E5=A4=9C=E5=9D=82=E9=9B=85?= <23130178+ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bower: Migrate to fetchYarnDeps
Date: Wed, 27 Aug 2025 00:34:04 +0000
Message-ID: <437344.patch.ea2bae55c6c9@nixpkgs.nixlore.dev>
In-Reply-To: <437344@nixpkgs.nixlore.dev>
References: <437344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437344/commits/ea2bae55c6c907c6f226782c433d0ec0cedadc46
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/bower/package.nix             | 42 +++++++++++++++++++
 .../bo/bower/workspace-dependencies.patch     | 28 +++++++++++++
 .../bower-modules/generic/default.nix         |  2 +-
 pkgs/development/node-packages/aliases.nix    |  1 +
 .../node-packages/node-packages.json          |  1 -
 .../node-packages/node-packages.nix           | 18 --------
 6 files changed, 72 insertions(+), 20 deletions(-)
 create mode 100644 pkgs/by-name/bo/bower/package.nix
 create mode 100644 pkgs/by-name/bo/bower/workspace-dependencies.patch

diff --git a/pkgs/by-name/bo/bower/package.nix b/pkgs/by-name/bo/bower/package.nix
new file mode 100644
index 000000000000..e640fc621382
--- /dev/null
+++ b/pkgs/by-name/bo/bower/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchYarnDeps,
+  yarnConfigHook,
+  yarnInstallHook,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "bower";
+  version = "1.8.12";
+
+  src = fetchFromGitHub {
+    owner = "bower";
+    repo = "bower";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-ZjDq4ExQebGB855bbRZCX62YkrrClhZJqU+ipv5v7BM=";
+  };
+
+  patches = [
+    ./workspace-dependencies.patch
+  ];
+
+  yarnOfflineCache = fetchYarnDeps {
+    yarnLock = finalAttrs.src + "/yarn.lock";
+    hash = "sha256-Y7tjFbyz3AKMvHAOB9U0KPdxmiO7tHPP+RdkSlSQJUc=";
+  };
+
+  nativeBuildInputs = [
+    yarnConfigHook
+    yarnInstallHook
+  ];
+
+  meta = {
+    changelog = "https://github.com/bower/bower/releases/tag/v${finalAttrs.version}";
+    description = "Package manager for the web";
+    homepage = "https://bower.io";
+    license = lib.licenses.mit;
+    mainProgram = "bower";
+  };
+})
diff --git a/pkgs/by-name/bo/bower/workspace-dependencies.patch b/pkgs/by-name/bo/bower/workspace-dependencies.patch
new file mode 100644
index 000000000000..57fc3f59a463
--- /dev/null
+++ b/pkgs/by-name/bo/bower/workspace-dependencies.patch
@@ -0,0 +1,28 @@
+--- a/package.json
++++ b/package.json
+@@ -16,6 +16,11 @@
+     "bower"
+   ],
+   "dependencies": {
++    "bower-config": "file:./packages/bower-config",
++    "bower-endpoint-parser": "file:./packages/bower-endpoint-parser",
++    "bower-json": "file:./packages/bower-json",
++    "bower-logger": "file:./packages/bower-logger",
++    "bower-registry-client": "file:./packages/bower-registry-client",
+     "abbrev": "^1.0.5",
+     "archy": "1.0.0",
+     "cardinal": "0.4.4",
+@@ -98,12 +103,5 @@
+   "resolutions": {
+     "deep-extend": "0.5.1",
+     "minimist": "0.2.1"
+-  },
+-  "workspaces": [
+-    "packages/bower-config",
+-    "packages/bower-endpoint-parser",
+-    "packages/bower-json",
+-    "packages/bower-logger",
+-    "packages/bower-registry-client"
+-  ]
++  }
+ }
diff --git a/pkgs/development/bower-modules/generic/default.nix b/pkgs/development/bower-modules/generic/default.nix
index 65d3dd4d6e39..850726a82acf 100644
--- a/pkgs/development/bower-modules/generic/default.nix
+++ b/pkgs/development/bower-modules/generic/default.nix
@@ -45,7 +45,7 @@ pkgs.stdenv.mkDerivation (
 
     buildInputs = buildInputs ++ [
       pkgs.git
-      pkgs.nodePackages.bower
+      pkgs.bower
     ];
   }
 )
diff --git a/pkgs/development/node-packages/aliases.nix b/pkgs/development/node-packages/aliases.nix
index 80024647fc3f..206e4ca3dcbf 100644
--- a/pkgs/development/node-packages/aliases.nix
+++ b/pkgs/development/node-packages/aliases.nix
@@ -63,6 +63,7 @@ mapAliases {
   inherit (pkgs) bash-language-server; # added 2024-06-07
   bibtex-tidy = pkgs.bibtex-tidy; # added 2023-07-30
   bitwarden-cli = pkgs.bitwarden-cli; # added 2023-07-25
+  inherit (pkgs) bower; # added 2025-08-27
   inherit (pkgs) bower2nix; # added 2024-08-23
   inherit (pkgs) btc-rpc-explorer; # added 2023-08-17
   inherit (pkgs) carbon-now-cli; # added 2023-08-17
diff --git a/pkgs/development/node-packages/node-packages.json b/pkgs/development/node-packages/node-packages.json
index a2ad4054fe62..a129bf53e60e 100644
--- a/pkgs/development/node-packages/node-packages.json
+++ b/pkgs/development/node-packages/node-packages.json
@@ -18,7 +18,6 @@
 , "audiosprite"
 , "aws-cdk"
 , "awesome-lint"
-, "bower"
 , "browserify"
 , "browser-sync"
 , "cdk8s-cli"
diff --git a/pkgs/development/node-packages/node-packages.nix b/pkgs/development/node-packages/node-packages.nix
index 6e7242c1f9c0..9430caa19fab 100644
--- a/pkgs/development/node-packages/node-packages.nix
+++ b/pkgs/development/node-packages/node-packages.nix
@@ -46557,24 +46557,6 @@ in
     bypassCache = true;
     reconstructLock = true;
   };
-  bower = nodeEnv.buildNodePackage {
-    name = "bower";
-    packageName = "bower";
-    version = "1.8.14";
-    src = fetchurl {
-      url = "https://registry.npmjs.org/bower/-/bower-1.8.14.tgz";
-      sha512 = "8Rq058FD91q9Nwthyhw0la9fzpBz0iwZTrt51LWl+w+PnJgZk9J+5wp3nibsJcIUPglMYXr4NRBaR+TUj0OkBQ==";
-    };
-    buildInputs = globalBuildInputs;
-    meta = {
-      description = "The browser package manager";
-      homepage = "http://bower.io";
-      license = "MIT";
-    };
-    production = true;
-    bypassCache = true;
-    reconstructLock = true;
-  };
   browserify = nodeEnv.buildNodePackage {
     name = "browserify";
     packageName = "browserify";
