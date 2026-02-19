From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 079/100] nodePackages.@tailwindcss/aspect-ratio: drop
Date: Thu, 19 Feb 2026 22:54:54 +0000
Message-ID: <492288.patch.e84d4a5951a7@nixpkgs.nixlore.dev>
In-Reply-To: <492288@nixpkgs.nixlore.dev>
References: <492288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492288/commits/e84d4a5951a7895f58bf23fc56b6931031949afa
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/node-packages/aliases.nix    |  2 ++
 .../node-packages/node-packages.json          | 15 +++++++------
 .../node-packages/node-packages.nix           | 21 -------------------
 3 files changed, 9 insertions(+), 29 deletions(-)

diff --git a/pkgs/development/node-packages/aliases.nix b/pkgs/development/node-packages/aliases.nix
index 46bbebc01531..124f18863066 100644
--- a/pkgs/development/node-packages/aliases.nix
+++ b/pkgs/development/node-packages/aliases.nix
@@ -58,6 +58,8 @@ mapAliases {
   "@nestjs/cli" = pkgs.nest-cli; # Added 2023-05-06
   "@prisma/language-server" = throw "@prisma/language-server has been removed because it was broken"; # added 2025-03-23
   "@shopify/cli" = throw "@shopify/cli has been removed because it was broken"; # added 2025-03-12
+  "@tailwindcss/aspect-ratio" =
+    throw "@tailwindcss/aspect-ratio has been removed because it is a library and your JS project should lock it instead."; # Added 2026-02-19
   "@tailwindcss/language-server" = pkgs.tailwindcss-language-server; # added 2024-01-22
   "@uppy/companion" = pkgs.uppy-companion; # Added 2025-11-01
   "@volar/vue-language-server" = pkgs.vue-language-server; # added 2024-06-15
diff --git a/pkgs/development/node-packages/node-packages.json b/pkgs/development/node-packages/node-packages.json
index 0e9c9a210911..452afb9a7a4f 100644
--- a/pkgs/development/node-packages/node-packages.json
+++ b/pkgs/development/node-packages/node-packages.json
@@ -1,10 +1,9 @@
 [
-  "@tailwindcss/aspect-ratio"
-, "@tailwindcss/forms"
-, "@tailwindcss/line-clamp"
-, "@tailwindcss/typography"
-, "browserify"
-, "node2nix"
-, "sass"
-, "semver"
+  "@tailwindcss/forms",
+  "@tailwindcss/line-clamp",
+  "@tailwindcss/typography",
+  "browserify",
+  "node2nix",
+  "sass",
+  "semver"
 ]
diff --git a/pkgs/development/node-packages/node-packages.nix b/pkgs/development/node-packages/node-packages.nix
index b3c4da6853d4..0e18432dbc7f 100644
--- a/pkgs/development/node-packages/node-packages.nix
+++ b/pkgs/development/node-packages/node-packages.nix
@@ -5298,27 +5298,6 @@ let
   };
 in
 {
-  "@tailwindcss/aspect-ratio" = nodeEnv.buildNodePackage {
-    name = "_at_tailwindcss_slash_aspect-ratio";
-    packageName = "@tailwindcss/aspect-ratio";
-    version = "0.4.2";
-    src = fetchurl {
-      url = "https://registry.npmjs.org/@tailwindcss/aspect-ratio/-/aspect-ratio-0.4.2.tgz";
-      sha512 = "8QPrypskfBa7QIMuKHg2TA7BqES6vhBrDLOv8Unb6FcFyd3TjKbc6lcmb9UPQHxfl24sXoJ41ux/H7qQQvfaSQ==";
-    };
-    dependencies = [
-      sources."tailwindcss-4.0.14"
-    ];
-    buildInputs = globalBuildInputs;
-    meta = {
-      description = "Composable API for giving elements a fixed aspect ratio";
-      homepage = "https://github.com/tailwindlabs/tailwindcss-aspect-ratio#readme";
-      license = "MIT";
-    };
-    production = true;
-    bypassCache = true;
-    reconstructLock = true;
-  };
   "@tailwindcss/forms" = nodeEnv.buildNodePackage {
     name = "_at_tailwindcss_slash_forms";
     packageName = "@tailwindcss/forms";
