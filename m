From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 080/100] nodePackages.@tailwindcss/forms: drop
Date: Thu, 19 Feb 2026 22:54:55 +0000
Message-ID: <492288.patch.f8dc265cbe38@nixpkgs.nixlore.dev>
In-Reply-To: <492288@nixpkgs.nixlore.dev>
References: <492288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492288/commits/f8dc265cbe385eb57f14d352661f19a1c7afec94
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/node-packages/aliases.nix    |  2 ++
 .../node-packages/node-packages.json          |  1 -
 .../node-packages/node-packages.nix           | 31 -------------------
 3 files changed, 2 insertions(+), 32 deletions(-)

diff --git a/pkgs/development/node-packages/aliases.nix b/pkgs/development/node-packages/aliases.nix
index 124f18863066..1ea5e3f7419d 100644
--- a/pkgs/development/node-packages/aliases.nix
+++ b/pkgs/development/node-packages/aliases.nix
@@ -60,6 +60,8 @@ mapAliases {
   "@shopify/cli" = throw "@shopify/cli has been removed because it was broken"; # added 2025-03-12
   "@tailwindcss/aspect-ratio" =
     throw "@tailwindcss/aspect-ratio has been removed because it is a library and your JS project should lock it instead."; # Added 2026-02-19
+  "@tailwindcss/forms" =
+    throw "@tailwindcss/forms has been removed because it is a library and your JS project should lock it instead."; # Added 2026-02-19
   "@tailwindcss/language-server" = pkgs.tailwindcss-language-server; # added 2024-01-22
   "@uppy/companion" = pkgs.uppy-companion; # Added 2025-11-01
   "@volar/vue-language-server" = pkgs.vue-language-server; # added 2024-06-15
diff --git a/pkgs/development/node-packages/node-packages.json b/pkgs/development/node-packages/node-packages.json
index 452afb9a7a4f..7e8897629b39 100644
--- a/pkgs/development/node-packages/node-packages.json
+++ b/pkgs/development/node-packages/node-packages.json
@@ -1,5 +1,4 @@
 [
-  "@tailwindcss/forms",
   "@tailwindcss/line-clamp",
   "@tailwindcss/typography",
   "browserify",
diff --git a/pkgs/development/node-packages/node-packages.nix b/pkgs/development/node-packages/node-packages.nix
index 0e18432dbc7f..f5902beb0c3d 100644
--- a/pkgs/development/node-packages/node-packages.nix
+++ b/pkgs/development/node-packages/node-packages.nix
@@ -3189,15 +3189,6 @@ let
         sha512 = "ZDY+bPm5zTTF+YpCrAU9nK0UgICYPT0QtT1NZWFv4s++TNkcgVaT0g6+4R2uI4MjQjzysHB1zxuWL50hzaeXiw==";
       };
     };
-    "mini-svg-data-uri-1.4.4" = {
-      name = "mini-svg-data-uri";
-      packageName = "mini-svg-data-uri";
-      version = "1.4.4";
-      src = fetchurl {
-        url = "https://registry.npmjs.org/mini-svg-data-uri/-/mini-svg-data-uri-1.4.4.tgz";
-        sha512 = "r9deDe9p5FJUPZAk3A59wGH7Ii9YrjjWw0jmw/liSbHl2CHiyXj6FcDXDu2K3TjVAXqiJdaw3xxwlZZr9E6nHg==";
-      };
-    };
     "minimalistic-assert-1.0.1" = {
       name = "minimalistic-assert";
       packageName = "minimalistic-assert";
@@ -5298,28 +5289,6 @@ let
   };
 in
 {
-  "@tailwindcss/forms" = nodeEnv.buildNodePackage {
-    name = "_at_tailwindcss_slash_forms";
-    packageName = "@tailwindcss/forms";
-    version = "0.5.10";
-    src = fetchurl {
-      url = "https://registry.npmjs.org/@tailwindcss/forms/-/forms-0.5.10.tgz";
-      sha512 = "utI1ONF6uf/pPNO68kmN1b8rEwNXv3czukalo8VtJH8ksIkZXr3Q3VYudZLkCsDd4Wku120uF02hYK25XGPorw==";
-    };
-    dependencies = [
-      sources."mini-svg-data-uri-1.4.4"
-      sources."tailwindcss-4.0.14"
-    ];
-    buildInputs = globalBuildInputs;
-    meta = {
-      description = "Basic reset for form styles that makes form elements easy to override with utilities";
-      homepage = "https://github.com/tailwindlabs/tailwindcss-forms#readme";
-      license = "MIT";
-    };
-    production = true;
-    bypassCache = true;
-    reconstructLock = true;
-  };
   "@tailwindcss/line-clamp" = nodeEnv.buildNodePackage {
     name = "_at_tailwindcss_slash_line-clamp";
     packageName = "@tailwindcss/line-clamp";
