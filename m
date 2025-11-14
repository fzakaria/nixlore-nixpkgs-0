From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/18] nodePackages.purty: drop
Date: Fri, 14 Nov 2025 06:55:08 +0000
Message-ID: <461486.patch.ba058ddcf74c@nixpkgs.nixlore.dev>
In-Reply-To: <461486@nixpkgs.nixlore.dev>
References: <461486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461486/commits/ba058ddcf74c1d5ddfbc73de1df13611d2a04829
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/node-packages/aliases.nix     |  1 +
 .../node-packages/main-programs.nix            |  1 -
 .../node-packages/node-packages.json           |  1 -
 .../node-packages/node-packages.nix            | 18 ------------------
 4 files changed, 1 insertion(+), 20 deletions(-)

diff --git a/pkgs/development/node-packages/aliases.nix b/pkgs/development/node-packages/aliases.nix
index e023c28ff314..a0400a71aa05 100644
--- a/pkgs/development/node-packages/aliases.nix
+++ b/pkgs/development/node-packages/aliases.nix
@@ -276,6 +276,7 @@ mapAliases {
   prettier_d_slim = pkgs.prettier-d-slim; # added 2023-09-14
   prettier-plugin-toml = throw "prettier-plugin-toml was removed because it provides no executable"; # added 2025-03-23
   inherit (pkgs) prisma; # added 2024-08-31
+  purty = throw "'purty' has been remved because it was unmaintained upstream"; # Added 2025-11-14
   inherit (pkgs) pxder; # added 2023-09-26
   inherit (pkgs) quicktype; # added 2023-09-09
   react-native-cli = throw "react-native-cli was removed because it was deprecated"; # added 2023-09-25
diff --git a/pkgs/development/node-packages/main-programs.nix b/pkgs/development/node-packages/main-programs.nix
index 3e0aa03a85ac..7e0b12823470 100644
--- a/pkgs/development/node-packages/main-programs.nix
+++ b/pkgs/development/node-packages/main-programs.nix
@@ -17,6 +17,5 @@
   purescript-language-server = "purescript-language-server";
   purescript-psa = "psa";
   purs-tidy = "purs-tidy";
-  purty = "purty";
   pscid = "pscid";
 }
diff --git a/pkgs/development/node-packages/node-packages.json b/pkgs/development/node-packages/node-packages.json
index 242a33f2a550..bc8f37595f14 100644
--- a/pkgs/development/node-packages/node-packages.json
+++ b/pkgs/development/node-packages/node-packages.json
@@ -37,7 +37,6 @@
 , "purescript-language-server"
 , "purescript-psa"
 , "purs-tidy"
-, "purty"
 , "sass"
 , "semver"
 , "sloc"
diff --git a/pkgs/development/node-packages/node-packages.nix b/pkgs/development/node-packages/node-packages.nix
index eedf2950a69a..a7219289c487 100644
--- a/pkgs/development/node-packages/node-packages.nix
+++ b/pkgs/development/node-packages/node-packages.nix
@@ -29838,24 +29838,6 @@ in
     bypassCache = true;
     reconstructLock = true;
   };
-  purty = nodeEnv.buildNodePackage {
-    name = "purty";
-    packageName = "purty";
-    version = "7.0.0";
-    src = fetchurl {
-      url = "https://registry.npmjs.org/purty/-/purty-7.0.0.tgz";
-      sha512 = "gHHghPEjRY39GUJ8KnOMRfPArJILGCXwEhX6BmEdNiLgZuCjLLBLyawGiKFjYMfy8H5Dsk5NbgwIGslrPrernA==";
-    };
-    buildInputs = globalBuildInputs;
-    meta = {
-      description = "PureScript pretty printer";
-      homepage = "https://gitlab.com/joneshf/purty#README";
-      license = "BSD-3-Clause";
-    };
-    production = true;
-    bypassCache = true;
-    reconstructLock = true;
-  };
   sass = nodeEnv.buildNodePackage {
     name = "sass";
     packageName = "sass";
