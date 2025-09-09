From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 080/100] smtp4dev: 3.8.6 -> 3.9.0
Date: Tue, 09 Sep 2025 12:18:20 +0000
Message-ID: <441448.patch.82822c923204@nixpkgs.nixlore.dev>
In-Reply-To: <441448@nixpkgs.nixlore.dev>
References: <441448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441448/commits/82822c9232046ab7add756aac4fd4e1a53735b0f
X-GitHub-Login: timothyklim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/rnwood/smtp4dev/compare/3.8.6...3.9.0
(cherry picked from commit 545f5c6268cdbd30333d8b173ea73b12db47753c)
---
 pkgs/by-name/sm/smtp4dev/deps.json            |  56 +-
 pkgs/by-name/sm/smtp4dev/package.nix          |   6 +-
 .../sm/smtp4dev/smtp4dev-npm-packages.patch   | 663 +++++++-----------
 3 files changed, 267 insertions(+), 458 deletions(-)

diff --git a/pkgs/by-name/sm/smtp4dev/deps.json b/pkgs/by-name/sm/smtp4dev/deps.json
index a3e7e8fa90f8..a9645096e9a7 100644
--- a/pkgs/by-name/sm/smtp4dev/deps.json
+++ b/pkgs/by-name/sm/smtp4dev/deps.json
@@ -211,8 +211,8 @@
   },
   {
     "pname": "Microsoft.Extensions.ApiDescription.Server",
-    "version": "6.0.3",
-    "hash": "sha256-1G+68E/fg89Vkgo4V7pCGqWlDdBErZMFfW+AV1q5brA="
+    "version": "8.0.14",
+    "hash": "sha256-mfNB1+5kcIr8burRrsr5LR5pVEAISQ8o9m8FrCtye3M="
   },
   {
     "pname": "Microsoft.Extensions.Caching.Abstractions",
@@ -581,8 +581,8 @@
   },
   {
     "pname": "Microsoft.TypeScript.MSBuild",
-    "version": "5.8.1",
-    "hash": "sha256-5x81TEhXaEEYnBeosK8zmBwPLKPifMf4JUFrGsk/IxA="
+    "version": "5.8.3",
+    "hash": "sha256-zL02BnZRCc5v1GUmzhaL1TnUq9+8Vkz5rGDPt+7CkD8="
   },
   {
     "pname": "Microsoft.VisualStudio.Web.CodeGeneration.Contracts",
@@ -636,8 +636,8 @@
   },
   {
     "pname": "Namotion.Reflection",
-    "version": "3.3.0",
-    "hash": "sha256-YBYWLYmnCZrKfiJWQo7tofiz2A7ROpxFfAYdYLa5cgI="
+    "version": "3.4.2",
+    "hash": "sha256-iaQrE5VwRHqXOyzym4vY3+4aDw6eswN5P3LDd3FoFZk="
   },
   {
     "pname": "NETStandard.Library",
@@ -666,53 +666,53 @@
   },
   {
     "pname": "NJsonSchema",
-    "version": "11.2.0",
-    "hash": "sha256-Y1FggfzRf54+ioMKvyyzMW30psrHF7hmAwnYom/Ud8s="
+    "version": "11.3.2",
+    "hash": "sha256-x+vNknToh2X1qk7NmsQEUWCoEJ5CGc1b9XNOrIbCOLc="
   },
   {
     "pname": "NJsonSchema.Annotations",
-    "version": "11.2.0",
-    "hash": "sha256-uQYU/NuAbz+HlImemuv1Yi4ODKoaQ38BSrWONOR9jFs="
+    "version": "11.3.2",
+    "hash": "sha256-MWC0Hvd6knCAjViSKOY7lugxGbVEcn3lyzEUO5unphQ="
   },
   {
     "pname": "NJsonSchema.NewtonsoftJson",
-    "version": "11.2.0",
-    "hash": "sha256-NyXB3rcdPpjaZq0CAZy5xMmvLqqzPGyddeTVtowqaBU="
+    "version": "11.3.2",
+    "hash": "sha256-jIRsXWHVNmWgz2WlmiJnfyXNofwrrdkLVlx4x3PPPlM="
   },
   {
     "pname": "NJsonSchema.Yaml",
-    "version": "11.2.0",
-    "hash": "sha256-NtlUldW5D0VSj10XqfMvxDMVULdw99owTS1zGYg4aKg="
+    "version": "11.3.2",
+    "hash": "sha256-7IzmfufXlhTZoESAIsd5zqBZ/x30tAAZl9Bx/m3QaxA="
   },
   {
     "pname": "NSwag.Annotations",
-    "version": "14.3.0",
-    "hash": "sha256-kz+fEwUlEjsPsOiFCTcXYHAAYCJa2cepDRIY4mkye4U="
+    "version": "14.4.0",
+    "hash": "sha256-NbAAQ+tlgi+/766JeEsD+W6SQMEHy2qyTsoMlxvuuo8="
   },
   {
     "pname": "NSwag.AspNetCore",
-    "version": "14.3.0",
-    "hash": "sha256-lGeH27yzj5fXPpBMqtoFOTRiu+gve8oSgugW2u4tMAk="
+    "version": "14.4.0",
+    "hash": "sha256-3nMNWDrr6k6q5vaskxWc6oioUkLoyJciZ4ocyW5oN+w="
   },
   {
     "pname": "NSwag.Core",
-    "version": "14.3.0",
-    "hash": "sha256-FjWms/V5+j4ut1TShKWDsTr1LuBsHxRQIFs1fwD0jGw="
+    "version": "14.4.0",
+    "hash": "sha256-l1nBCyf/ed2Xm8Yk5TL3ni8kQxQSAf0ajAfwaAL3/6I="
   },
   {
     "pname": "NSwag.Core.Yaml",
-    "version": "14.3.0",
-    "hash": "sha256-CcGXuyNUvF/e3f9K3wZY+h0RIbzoLOLLguUcj+VVFXI="
+    "version": "14.4.0",
+    "hash": "sha256-YBlNeIqgZgcYvf/VvJXelTIxDCRqyPJPo7ZzTIo16ak="
   },
   {
     "pname": "NSwag.Generation",
-    "version": "14.3.0",
-    "hash": "sha256-M487C7OsnZnURcAN90DGIhZTnxlToaIskkztCKkXzQc="
+    "version": "14.4.0",
+    "hash": "sha256-DH7C00KVAiv6i8lJxNAzkDtuNHykyGQAfgT6MAbeBko="
   },
   {
     "pname": "NSwag.Generation.AspNetCore",
-    "version": "14.3.0",
-    "hash": "sha256-DvjSjbM2ug0AvjAE8CwVUej2hZbLWopmZMbOx4Oy2IU="
+    "version": "14.4.0",
+    "hash": "sha256-YT2v9ddGAFk8gMj1aQ2yHOK3UWX3mcIoGYWBl+OsJ2s="
   },
   {
     "pname": "NuGet.Frameworks",
@@ -1396,8 +1396,8 @@
   },
   {
     "pname": "System.Linq.Dynamic.Core",
-    "version": "1.6.0.2",
-    "hash": "sha256-5qzEVm+33ATR+SQljwe/LcP5o0MNjv49nHfXIVG27dw="
+    "version": "1.6.4",
+    "hash": "sha256-Mpp+3UYARo+Hnh3ybtHtdN0LI5HQV07CBZP7jRnVk10="
   },
   {
     "pname": "System.Linq.Expressions",
diff --git a/pkgs/by-name/sm/smtp4dev/package.nix b/pkgs/by-name/sm/smtp4dev/package.nix
index 896b574b41e8..d59f12863677 100644
--- a/pkgs/by-name/sm/smtp4dev/package.nix
+++ b/pkgs/by-name/sm/smtp4dev/package.nix
@@ -11,13 +11,13 @@
 
 buildDotnetModule (finalAttrs: {
   pname = "smtp4dev";
-  version = "3.8.6";
+  version = "3.9.0";
 
   src = fetchFromGitHub {
     owner = "rnwood";
     repo = "smtp4dev";
     tag = finalAttrs.version;
-    hash = "sha256-k4nerh4cVVcFQF7a4Wvcfhefa3SstEOASk+0soN0n9k=";
+    hash = "sha256-LGhx+i4PIExC6GbBwDOLi/g1TxNoMFMZomdnbtc/wNc=";
   };
 
   patches = [ ./smtp4dev-npm-packages.patch ];
@@ -33,7 +33,7 @@ buildDotnetModule (finalAttrs: {
 
   npmDeps = fetchNpmDeps {
     inherit (finalAttrs) src patches;
-    hash = "sha256-Uj0EnnsA+QHq5KHF2B93OG8rwxYrV6sEgMTbd43ttCA=";
+    hash = "sha256-Xjx3V5FH72D+CXBRZgmlkbp5evnp6F4zaHMWQB5o61w=";
     postPatch = "cd ${finalAttrs.npmRoot}";
   };
 
diff --git a/pkgs/by-name/sm/smtp4dev/smtp4dev-npm-packages.patch b/pkgs/by-name/sm/smtp4dev/smtp4dev-npm-packages.patch
index 6889e774cad2..0d65bea9a725 100644
--- a/pkgs/by-name/sm/smtp4dev/smtp4dev-npm-packages.patch
+++ b/pkgs/by-name/sm/smtp4dev/smtp4dev-npm-packages.patch
@@ -1,18 +1,17 @@
 diff --git a/Rnwood.Smtp4dev/ClientApp/package-lock.json b/Rnwood.Smtp4dev/ClientApp/package-lock.json
-index be143b7..6e8b0b4 100644
+index c25a9ca..59acfb5 100644
 --- a/Rnwood.Smtp4dev/ClientApp/package-lock.json
 +++ b/Rnwood.Smtp4dev/ClientApp/package-lock.json
-@@ -20,7 +20,8 @@
+@@ -21,7 +21,7 @@
          "@microsoft/signalr": "^8.0.0",
          "@types/jest": "^29.5.12",
          "@types/sanitize-html": "^2.11.0",
 -        "@typescript-eslint/parser": "^8.0.0",
-+        "@typescript-eslint/eslint-plugin": "^8.31.1",
-+        "@typescript-eslint/parser": "^8.31.1",
++        "@typescript-eslint/parser": "^8.32.1",
          "@vitejs/plugin-vue": "^5.0.4",
          "@vue/eslint-config-typescript": "^13.0.0",
          "@vue/vue3-jest": "^29.2.6",
-@@ -2937,7 +2938,8 @@
+@@ -2938,7 +2938,8 @@
        "version": "7.0.15",
        "resolved": "https://registry.npmjs.org/@types/json-schema/-/json-schema-7.0.15.tgz",
        "integrity": "sha512-5+fP8P8MFNC+AyZCDxrB2pkZFPGzqQWUzpSeuuVLvm8VMcorNYavBqoFcxK8bQz4Qsbn4oUEEem4wDLfcysGHA==",
@@ -22,7 +21,7 @@ index be143b7..6e8b0b4 100644
      },
      "node_modules/@types/lodash": {
        "version": "4.17.0",
-@@ -2993,12 +2995,6 @@
+@@ -2994,12 +2995,6 @@
          "entities": "^4.4.0"
        }
      },
@@ -35,45 +34,36 @@ index be143b7..6e8b0b4 100644
      "node_modules/@types/stack-utils": {
        "version": "2.0.3",
        "resolved": "https://registry.npmjs.org/@types/stack-utils/-/stack-utils-2.0.3.tgz",
-@@ -3039,84 +3035,59 @@
+@@ -3039,74 +3034,6 @@
+       "integrity": "sha512-I4q9QU9MQv4oEOz4tAHJtNz1cwuLxn2F3xcc2iV5WdqLPpUnj30aUuxt1mAxYTG+oe8CZMV/+6rU4S4gRDzqtQ==",
        "dev": true
      },
-     "node_modules/@typescript-eslint/eslint-plugin": {
+-    "node_modules/@typescript-eslint/eslint-plugin": {
 -      "version": "7.6.0",
 -      "resolved": "https://registry.npmjs.org/@typescript-eslint/eslint-plugin/-/eslint-plugin-7.6.0.tgz",
 -      "integrity": "sha512-gKmTNwZnblUdnTIJu3e9kmeRRzV2j1a/LUO27KNNAnIC5zjy1aSvXSRp4rVNlmAoHlQ7HzX42NbKpcSr4jF80A==",
-+      "version": "8.31.1",
-+      "resolved": "https://registry.npmjs.org/@typescript-eslint/eslint-plugin/-/eslint-plugin-8.31.1.tgz",
-+      "integrity": "sha512-oUlH4h1ABavI4F0Xnl8/fOtML/eu8nI2A1nYd+f+55XI0BLu+RIqKoCiZKNo6DtqZBEQm5aNKA20G3Z5w3R6GQ==",
-       "dev": true,
-+      "license": "MIT",
-       "dependencies": {
-         "@eslint-community/regexpp": "^4.10.0",
+-      "dev": true,
+-      "dependencies": {
+-        "@eslint-community/regexpp": "^4.10.0",
 -        "@typescript-eslint/scope-manager": "7.6.0",
 -        "@typescript-eslint/type-utils": "7.6.0",
 -        "@typescript-eslint/utils": "7.6.0",
 -        "@typescript-eslint/visitor-keys": "7.6.0",
 -        "debug": "^4.3.4",
-+        "@typescript-eslint/scope-manager": "8.31.1",
-+        "@typescript-eslint/type-utils": "8.31.1",
-+        "@typescript-eslint/utils": "8.31.1",
-+        "@typescript-eslint/visitor-keys": "8.31.1",
-         "graphemer": "^1.4.0",
-         "ignore": "^5.3.1",
-         "natural-compare": "^1.4.0",
+-        "graphemer": "^1.4.0",
+-        "ignore": "^5.3.1",
+-        "natural-compare": "^1.4.0",
 -        "semver": "^7.6.0",
 -        "ts-api-utils": "^1.3.0"
-+        "ts-api-utils": "^2.0.1"
-       },
-       "engines": {
+-      },
+-      "engines": {
 -        "node": "^18.18.0 || >=20.0.0"
-+        "node": "^18.18.0 || ^20.9.0 || >=21.1.0"
-       },
-       "funding": {
-         "type": "opencollective",
-         "url": "https://opencollective.com/typescript-eslint"
-       },
-       "peerDependencies": {
+-      },
+-      "funding": {
+-        "type": "opencollective",
+-        "url": "https://opencollective.com/typescript-eslint"
+-      },
+-      "peerDependencies": {
 -        "@typescript-eslint/parser": "^7.0.0",
 -        "eslint": "^8.56.0"
 -      },
@@ -81,25 +71,17 @@ index be143b7..6e8b0b4 100644
 -        "typescript": {
 -          "optional": true
 -        }
-+        "@typescript-eslint/parser": "^8.0.0 || ^8.0.0-alpha.0",
-+        "eslint": "^8.57.0 || ^9.0.0",
-+        "typescript": ">=4.8.4 <5.9.0"
-       }
-     },
+-      }
+-    },
 -    "node_modules/@typescript-eslint/eslint-plugin/node_modules/lru-cache": {
 -      "version": "6.0.0",
 -      "resolved": "https://registry.npmjs.org/lru-cache/-/lru-cache-6.0.0.tgz",
 -      "integrity": "sha512-Jo6dJ04CmSjuznwJSS3pUeWmd/H0ffTlkXXgwZi+eq1UCmqQwCh+eLsYOYCwY991i2Fah4h1BEMCx4qThGbsiA==",
-+    "node_modules/@typescript-eslint/eslint-plugin/node_modules/ts-api-utils": {
-+      "version": "2.1.0",
-+      "resolved": "https://registry.npmjs.org/ts-api-utils/-/ts-api-utils-2.1.0.tgz",
-+      "integrity": "sha512-CUgTZL1irw8u29bzrOD/nH85jqyc74D6SshFgujOIA7osm2Rz7dYH77agkx7H4FBNxDq7Cjf+IjaX/8zwFW+ZQ==",
-       "dev": true,
+-      "dev": true,
 -      "dependencies": {
 -        "yallist": "^4.0.0"
 -      },
-+      "license": "MIT",
-       "engines": {
+-      "engines": {
 -        "node": ">=10"
 -      }
 -    },
@@ -113,14 +95,11 @@ index be143b7..6e8b0b4 100644
 -      },
 -      "bin": {
 -        "semver": "bin/semver.js"
-+        "node": ">=18.12"
-       },
+-      },
 -      "engines": {
 -        "node": ">=10"
-+      "peerDependencies": {
-+        "typescript": ">=4.8.4"
-       }
-     },
+-      }
+-    },
 -    "node_modules/@typescript-eslint/eslint-plugin/node_modules/yallist": {
 -      "version": "4.0.0",
 -      "resolved": "https://registry.npmjs.org/yallist/-/yallist-4.0.0.tgz",
@@ -128,281 +107,93 @@ index be143b7..6e8b0b4 100644
 -      "dev": true
 -    },
      "node_modules/@typescript-eslint/parser": {
--      "version": "8.31.0",
--      "resolved": "https://registry.npmjs.org/@typescript-eslint/parser/-/parser-8.31.0.tgz",
--      "integrity": "sha512-67kYYShjBR0jNI5vsf/c3WG4u+zDnCTHTPqVMQguffaWWFs7artgwKmfwdifl+r6XyM5LYLas/dInj2T0SgJyw==",
-+      "version": "8.31.1",
-+      "resolved": "https://registry.npmjs.org/@typescript-eslint/parser/-/parser-8.31.1.tgz",
-+      "integrity": "sha512-oU/OtYVydhXnumd0BobL9rkJg7wFJ9bFFPmSmB/bf/XWN85hlViji59ko6bSKBXyseT9V8l+CN1nwmlbiN0G7Q==",
-       "dev": true,
-       "license": "MIT",
-       "dependencies": {
--        "@typescript-eslint/scope-manager": "8.31.0",
--        "@typescript-eslint/types": "8.31.0",
--        "@typescript-eslint/typescript-estree": "8.31.0",
--        "@typescript-eslint/visitor-keys": "8.31.0",
-+        "@typescript-eslint/scope-manager": "8.31.1",
-+        "@typescript-eslint/types": "8.31.1",
-+        "@typescript-eslint/typescript-estree": "8.31.1",
-+        "@typescript-eslint/visitor-keys": "8.31.1",
-         "debug": "^4.3.4"
-       },
-       "engines": {
-@@ -3131,15 +3102,15 @@
-         "typescript": ">=4.8.4 <5.9.0"
+       "version": "8.32.1",
+       "resolved": "https://registry.npmjs.org/@typescript-eslint/parser/-/parser-8.32.1.tgz",
+@@ -3275,13 +3202,14 @@
        }
      },
--    "node_modules/@typescript-eslint/parser/node_modules/@typescript-eslint/scope-manager": {
--      "version": "8.31.0",
--      "resolved": "https://registry.npmjs.org/@typescript-eslint/scope-manager/-/scope-manager-8.31.0.tgz",
--      "integrity": "sha512-knO8UyF78Nt8O/B64i7TlGXod69ko7z6vJD9uhSlm0qkAbGeRUSudcm0+K/4CrRjrpiHfBCjMWlc08Vav1xwcw==",
-+    "node_modules/@typescript-eslint/scope-manager": {
-+      "version": "8.31.1",
-+      "resolved": "https://registry.npmjs.org/@typescript-eslint/scope-manager/-/scope-manager-8.31.1.tgz",
-+      "integrity": "sha512-BMNLOElPxrtNQMIsFHE+3P0Yf1z0dJqV9zLdDxN/xLlWMlXK/ApEsVEKzpizg9oal8bAT5Sc7+ocal7AC1HCVw==",
+     "node_modules/@typescript-eslint/scope-manager": {
+-      "version": "7.6.0",
+-      "resolved": "https://registry.npmjs.org/@typescript-eslint/scope-manager/-/scope-manager-7.6.0.tgz",
+-      "integrity": "sha512-ngttyfExA5PsHSx0rdFgnADMYQi+Zkeiv4/ZxGYUWd0nLs63Ha0ksmp8VMxAIC0wtCFxMos7Lt3PszJssG/E6w==",
++      "version": "7.18.0",
++      "resolved": "https://registry.npmjs.org/@typescript-eslint/scope-manager/-/scope-manager-7.18.0.tgz",
++      "integrity": "sha512-jjhdIE/FPF2B7Z1uzc6i3oWKbGcHb87Qw7AWj6jmEqNOfDFbJWtjt/XfwCpvNkpGWlcJaog5vTR+VV8+w9JflA==",
        "dev": true,
-       "license": "MIT",
++      "license": "MIT",
        "dependencies": {
--        "@typescript-eslint/types": "8.31.0",
--        "@typescript-eslint/visitor-keys": "8.31.0"
-+        "@typescript-eslint/types": "8.31.1",
-+        "@typescript-eslint/visitor-keys": "8.31.1"
+-        "@typescript-eslint/types": "7.6.0",
+-        "@typescript-eslint/visitor-keys": "7.6.0"
++        "@typescript-eslint/types": "7.18.0",
++        "@typescript-eslint/visitor-keys": "7.18.0"
        },
        "engines": {
-         "node": "^18.18.0 || ^20.9.0 || >=21.1.0"
-@@ -3149,34 +3120,16 @@
-         "url": "https://opencollective.com/typescript-eslint"
+         "node": "^18.18.0 || >=20.0.0"
+@@ -3292,13 +3220,14 @@
        }
      },
--    "node_modules/@typescript-eslint/parser/node_modules/@typescript-eslint/types": {
--      "version": "8.31.0",
--      "resolved": "https://registry.npmjs.org/@typescript-eslint/types/-/types-8.31.0.tgz",
--      "integrity": "sha512-Ch8oSjVyYyJxPQk8pMiP2FFGYatqXQfQIaMp+TpuuLlDachRWpUAeEu1u9B/v/8LToehUIWyiKcA/w5hUFRKuQ==",
--      "dev": true,
--      "license": "MIT",
--      "engines": {
--        "node": "^18.18.0 || ^20.9.0 || >=21.1.0"
--      },
--      "funding": {
--        "type": "opencollective",
--        "url": "https://opencollective.com/typescript-eslint"
--      }
--    },
--    "node_modules/@typescript-eslint/parser/node_modules/@typescript-eslint/typescript-estree": {
--      "version": "8.31.0",
--      "resolved": "https://registry.npmjs.org/@typescript-eslint/typescript-estree/-/typescript-estree-8.31.0.tgz",
--      "integrity": "sha512-xLmgn4Yl46xi6aDSZ9KkyfhhtnYI15/CvHbpOy/eR5NWhK/BK8wc709KKwhAR0m4ZKRP7h07bm4BWUYOCuRpQQ==",
-+    "node_modules/@typescript-eslint/type-utils": {
-+      "version": "8.31.1",
-+      "resolved": "https://registry.npmjs.org/@typescript-eslint/type-utils/-/type-utils-8.31.1.tgz",
-+      "integrity": "sha512-fNaT/m9n0+dpSp8G/iOQ05GoHYXbxw81x+yvr7TArTuZuCA6VVKbqWYVZrV5dVagpDTtj/O8k5HBEE/p/HM5LA==",
+     "node_modules/@typescript-eslint/type-utils": {
+-      "version": "7.6.0",
+-      "resolved": "https://registry.npmjs.org/@typescript-eslint/type-utils/-/type-utils-7.6.0.tgz",
+-      "integrity": "sha512-NxAfqAPNLG6LTmy7uZgpK8KcuiS2NZD/HlThPXQRGwz6u7MDBWRVliEEl1Gj6U7++kVJTpehkhZzCJLMK66Scw==",
++      "version": "7.18.0",
++      "resolved": "https://registry.npmjs.org/@typescript-eslint/type-utils/-/type-utils-7.18.0.tgz",
++      "integrity": "sha512-XL0FJXuCLaDuX2sYqZUUSOJ2sG5/i1AAze+axqmLnSkNEVMVYLF+cbwlB2w8D1tinFuSikHmFta+P+HOofrLeA==",
        "dev": true,
-       "license": "MIT",
++      "license": "MIT",
        "dependencies": {
--        "@typescript-eslint/types": "8.31.0",
--        "@typescript-eslint/visitor-keys": "8.31.0",
-+        "@typescript-eslint/typescript-estree": "8.31.1",
-+        "@typescript-eslint/utils": "8.31.1",
+-        "@typescript-eslint/typescript-estree": "7.6.0",
+-        "@typescript-eslint/utils": "7.6.0",
++        "@typescript-eslint/typescript-estree": "7.18.0",
++        "@typescript-eslint/utils": "7.18.0",
          "debug": "^4.3.4",
--        "fast-glob": "^3.3.2",
--        "is-glob": "^4.0.3",
--        "minimatch": "^9.0.4",
--        "semver": "^7.6.0",
-         "ts-api-utils": "^2.0.1"
+         "ts-api-utils": "^1.3.0"
        },
-       "engines": {
-@@ -3187,80 +3140,11 @@
-         "url": "https://opencollective.com/typescript-eslint"
-       },
-       "peerDependencies": {
-+        "eslint": "^8.57.0 || ^9.0.0",
-         "typescript": ">=4.8.4 <5.9.0"
-       }
-     },
--    "node_modules/@typescript-eslint/parser/node_modules/@typescript-eslint/visitor-keys": {
--      "version": "8.31.0",
--      "resolved": "https://registry.npmjs.org/@typescript-eslint/visitor-keys/-/visitor-keys-8.31.0.tgz",
--      "integrity": "sha512-QcGHmlRHWOl93o64ZUMNewCdwKGU6WItOU52H0djgNmn1EOrhVudrDzXz4OycCRSCPwFCDrE2iIt5vmuUdHxuQ==",
--      "dev": true,
--      "license": "MIT",
--      "dependencies": {
--        "@typescript-eslint/types": "8.31.0",
--        "eslint-visitor-keys": "^4.2.0"
--      },
--      "engines": {
--        "node": "^18.18.0 || ^20.9.0 || >=21.1.0"
--      },
--      "funding": {
--        "type": "opencollective",
--        "url": "https://opencollective.com/typescript-eslint"
--      }
--    },
--    "node_modules/@typescript-eslint/parser/node_modules/brace-expansion": {
--      "version": "2.0.1",
--      "resolved": "https://registry.npmjs.org/brace-expansion/-/brace-expansion-2.0.1.tgz",
--      "integrity": "sha512-XnAIvQ8eM+kC6aULx6wuQiwVsnzsi9d3WxzV3FpWTGA19F621kwdbsAcFKXgKUHZWsy+mY6iL1sHTxWEFCytDA==",
--      "dev": true,
--      "license": "MIT",
--      "dependencies": {
--        "balanced-match": "^1.0.0"
--      }
--    },
--    "node_modules/@typescript-eslint/parser/node_modules/eslint-visitor-keys": {
--      "version": "4.2.0",
--      "resolved": "https://registry.npmjs.org/eslint-visitor-keys/-/eslint-visitor-keys-4.2.0.tgz",
--      "integrity": "sha512-UyLnSehNt62FFhSwjZlHmeokpRK59rcz29j+F1/aDgbkbRTk7wIc9XzdoasMUbRNKDM0qQt/+BJ4BrpFeABemw==",
--      "dev": true,
--      "license": "Apache-2.0",
--      "engines": {
--        "node": "^18.18.0 || ^20.9.0 || >=21.1.0"
--      },
--      "funding": {
--        "url": "https://opencollective.com/eslint"
--      }
--    },
--    "node_modules/@typescript-eslint/parser/node_modules/minimatch": {
--      "version": "9.0.5",
--      "resolved": "https://registry.npmjs.org/minimatch/-/minimatch-9.0.5.tgz",
--      "integrity": "sha512-G6T0ZX48xgozx7587koeX9Ys2NYy6Gmv//P89sEte9V9whIapMNF4idKxnW2QtCcLiTWlb/wfCabAtAFWhhBow==",
--      "dev": true,
--      "license": "ISC",
--      "dependencies": {
--        "brace-expansion": "^2.0.1"
--      },
--      "engines": {
--        "node": ">=16 || 14 >=14.17"
--      },
--      "funding": {
--        "url": "https://github.com/sponsors/isaacs"
--      }
--    },
--    "node_modules/@typescript-eslint/parser/node_modules/semver": {
--      "version": "7.7.1",
--      "resolved": "https://registry.npmjs.org/semver/-/semver-7.7.1.tgz",
--      "integrity": "sha512-hlq8tAfn0m/61p4BVRcPzIGr6LKiMwo4VM6dGi6pt4qcRkmNzTcWq6eCEjEh+qXjkMDvPlOFFSGwQjoEa6gyMA==",
--      "dev": true,
--      "license": "ISC",
--      "bin": {
--        "semver": "bin/semver.js"
--      },
--      "engines": {
--        "node": ">=10"
--      }
--    },
--    "node_modules/@typescript-eslint/parser/node_modules/ts-api-utils": {
-+    "node_modules/@typescript-eslint/type-utils/node_modules/ts-api-utils": {
-       "version": "2.1.0",
-       "resolved": "https://registry.npmjs.org/ts-api-utils/-/ts-api-utils-2.1.0.tgz",
-       "integrity": "sha512-CUgTZL1irw8u29bzrOD/nH85jqyc74D6SshFgujOIA7osm2Rz7dYH77agkx7H4FBNxDq7Cjf+IjaX/8zwFW+ZQ==",
-@@ -3273,57 +3157,14 @@
-         "typescript": ">=4.8.4"
+@@ -3319,10 +3248,11 @@
        }
      },
--    "node_modules/@typescript-eslint/scope-manager": {
--      "version": "7.6.0",
--      "resolved": "https://registry.npmjs.org/@typescript-eslint/scope-manager/-/scope-manager-7.6.0.tgz",
--      "integrity": "sha512-ngttyfExA5PsHSx0rdFgnADMYQi+Zkeiv4/ZxGYUWd0nLs63Ha0ksmp8VMxAIC0wtCFxMos7Lt3PszJssG/E6w==",
--      "dev": true,
--      "dependencies": {
--        "@typescript-eslint/types": "7.6.0",
--        "@typescript-eslint/visitor-keys": "7.6.0"
--      },
--      "engines": {
--        "node": "^18.18.0 || >=20.0.0"
--      },
--      "funding": {
--        "type": "opencollective",
--        "url": "https://opencollective.com/typescript-eslint"
--      }
--    },
--    "node_modules/@typescript-eslint/type-utils": {
--      "version": "7.6.0",
--      "resolved": "https://registry.npmjs.org/@typescript-eslint/type-utils/-/type-utils-7.6.0.tgz",
--      "integrity": "sha512-NxAfqAPNLG6LTmy7uZgpK8KcuiS2NZD/HlThPXQRGwz6u7MDBWRVliEEl1Gj6U7++kVJTpehkhZzCJLMK66Scw==",
--      "dev": true,
--      "dependencies": {
--        "@typescript-eslint/typescript-estree": "7.6.0",
--        "@typescript-eslint/utils": "7.6.0",
--        "debug": "^4.3.4",
--        "ts-api-utils": "^1.3.0"
--      },
--      "engines": {
--        "node": "^18.18.0 || >=20.0.0"
--      },
--      "funding": {
--        "type": "opencollective",
--        "url": "https://opencollective.com/typescript-eslint"
--      },
--      "peerDependencies": {
--        "eslint": "^8.56.0"
--      },
--      "peerDependenciesMeta": {
--        "typescript": {
--          "optional": true
--        }
--      }
--    },
      "node_modules/@typescript-eslint/types": {
 -      "version": "7.6.0",
 -      "resolved": "https://registry.npmjs.org/@typescript-eslint/types/-/types-7.6.0.tgz",
 -      "integrity": "sha512-h02rYQn8J+MureCvHVVzhl69/GAfQGPQZmOMjG1KfCl7o3HtMSlPaPUAPu6lLctXI5ySRGIYk94clD/AUMCUgQ==",
-+      "version": "8.31.1",
-+      "resolved": "https://registry.npmjs.org/@typescript-eslint/types/-/types-8.31.1.tgz",
-+      "integrity": "sha512-SfepaEFUDQYRoA70DD9GtytljBePSj17qPxFHA/h3eg6lPTqGJ5mWOtbXCk1YrVU1cTJRd14nhaXWFu0l2troQ==",
++      "version": "7.18.0",
++      "resolved": "https://registry.npmjs.org/@typescript-eslint/types/-/types-7.18.0.tgz",
++      "integrity": "sha512-iZqi+Ds1y4EDYUtlOOC+aUmxnE9xS/yCigkjA7XpTKV6nCBd3Hp/PRGGmdwnfkV2ThMyYldP1wRpm/id99spTQ==",
        "dev": true,
 +      "license": "MIT",
        "engines": {
--        "node": "^18.18.0 || >=20.0.0"
-+        "node": "^18.18.0 || ^20.9.0 || >=21.1.0"
+         "node": "^18.18.0 || >=20.0.0"
        },
-       "funding": {
-         "type": "opencollective",
-@@ -3331,31 +3172,30 @@
+@@ -3332,13 +3262,14 @@
        }
      },
      "node_modules/@typescript-eslint/typescript-estree": {
 -      "version": "7.6.0",
 -      "resolved": "https://registry.npmjs.org/@typescript-eslint/typescript-estree/-/typescript-estree-7.6.0.tgz",
 -      "integrity": "sha512-+7Y/GP9VuYibecrCQWSKgl3GvUM5cILRttpWtnAu8GNL9j11e4tbuGZmZjJ8ejnKYyBRb2ddGQ3rEFCq3QjMJw==",
-+      "version": "8.31.1",
-+      "resolved": "https://registry.npmjs.org/@typescript-eslint/typescript-estree/-/typescript-estree-8.31.1.tgz",
-+      "integrity": "sha512-kaA0ueLe2v7KunYOyWYtlf/QhhZb7+qh4Yw6Ni5kgukMIG+iP773tjgBiLWIXYumWCwEq3nLW+TUywEp8uEeag==",
++      "version": "7.18.0",
++      "resolved": "https://registry.npmjs.org/@typescript-eslint/typescript-estree/-/typescript-estree-7.18.0.tgz",
++      "integrity": "sha512-aP1v/BSPnnyhMHts8cf1qQ6Q1IFwwRvAQGRvBFkWlo3/lH29OXA3Pts+c10nxRxIBrDnoMqzhgdwVe5f2D6OzA==",
        "dev": true,
-+      "license": "MIT",
++      "license": "BSD-2-Clause",
        "dependencies": {
 -        "@typescript-eslint/types": "7.6.0",
 -        "@typescript-eslint/visitor-keys": "7.6.0",
-+        "@typescript-eslint/types": "8.31.1",
-+        "@typescript-eslint/visitor-keys": "8.31.1",
++        "@typescript-eslint/types": "7.18.0",
++        "@typescript-eslint/visitor-keys": "7.18.0",
          "debug": "^4.3.4",
--        "globby": "^11.1.0",
-+        "fast-glob": "^3.3.2",
+         "globby": "^11.1.0",
          "is-glob": "^4.0.3",
-         "minimatch": "^9.0.4",
-         "semver": "^7.6.0",
--        "ts-api-utils": "^1.3.0"
-+        "ts-api-utils": "^2.0.1"
-       },
-       "engines": {
--        "node": "^18.18.0 || >=20.0.0"
-+        "node": "^18.18.0 || ^20.9.0 || >=21.1.0"
-       },
-       "funding": {
-         "type": "opencollective",
-         "url": "https://opencollective.com/typescript-eslint"
-       },
--      "peerDependenciesMeta": {
--        "typescript": {
--          "optional": true
--        }
-+      "peerDependencies": {
-+        "typescript": ">=4.8.4 <5.9.0"
+@@ -3360,31 +3291,21 @@
        }
      },
      "node_modules/@typescript-eslint/typescript-estree/node_modules/brace-expansion": {
-@@ -3363,27 +3203,17 @@
-       "resolved": "https://registry.npmjs.org/brace-expansion/-/brace-expansion-2.0.1.tgz",
-       "integrity": "sha512-XnAIvQ8eM+kC6aULx6wuQiwVsnzsi9d3WxzV3FpWTGA19F621kwdbsAcFKXgKUHZWsy+mY6iL1sHTxWEFCytDA==",
+-      "version": "2.0.1",
+-      "resolved": "https://registry.npmjs.org/brace-expansion/-/brace-expansion-2.0.1.tgz",
+-      "integrity": "sha512-XnAIvQ8eM+kC6aULx6wuQiwVsnzsi9d3WxzV3FpWTGA19F621kwdbsAcFKXgKUHZWsy+mY6iL1sHTxWEFCytDA==",
++      "version": "2.0.2",
++      "resolved": "https://registry.npmjs.org/brace-expansion/-/brace-expansion-2.0.2.tgz",
++      "integrity": "sha512-Jt0vHyM+jmUBqojB7E1NIYadt0vI0Qxjxd2TErW94wDz+E2LAm5vKMXXwg6ZZBTHPuUlDgQHKXvjGBdfcF1ZDQ==",
        "dev": true,
 +      "license": "MIT",
        "dependencies": {
@@ -433,16 +224,16 @@ index be143b7..6e8b0b4 100644
        "dependencies": {
          "brace-expansion": "^2.0.1"
        },
-@@ -3395,13 +3225,11 @@
+@@ -3396,13 +3317,11 @@
        }
      },
      "node_modules/@typescript-eslint/typescript-estree/node_modules/semver": {
 -      "version": "7.6.0",
 -      "resolved": "https://registry.npmjs.org/semver/-/semver-7.6.0.tgz",
 -      "integrity": "sha512-EnwXhrlwXMk9gKu5/flx5sv/an57AkRplG3hTK68W7FRDN+k+OWBj65M7719OkA82XLBxrcX0KSHj+X5COhOVg==",
-+      "version": "7.7.1",
-+      "resolved": "https://registry.npmjs.org/semver/-/semver-7.7.1.tgz",
-+      "integrity": "sha512-hlq8tAfn0m/61p4BVRcPzIGr6LKiMwo4VM6dGi6pt4qcRkmNzTcWq6eCEjEh+qXjkMDvPlOFFSGwQjoEa6gyMA==",
++      "version": "7.7.2",
++      "resolved": "https://registry.npmjs.org/semver/-/semver-7.7.2.tgz",
++      "integrity": "sha512-RF0Fw+rO5AMf9MAyaRXI4AV0Ulj5lMHqVxxdSgiVbixSCXoEmmX/jk0CuJw4+3SqroYO9VoUh+HcuJivvtJemA==",
        "dev": true,
 -      "dependencies": {
 -        "lru-cache": "^6.0.0"
@@ -451,7 +242,7 @@ index be143b7..6e8b0b4 100644
        "bin": {
          "semver": "bin/semver.js"
        },
-@@ -3409,85 +3237,72 @@
+@@ -3410,25 +3329,17 @@
          "node": ">=10"
        }
      },
@@ -460,26 +251,14 @@ index be143b7..6e8b0b4 100644
 -      "resolved": "https://registry.npmjs.org/yallist/-/yallist-4.0.0.tgz",
 -      "integrity": "sha512-3wdGidZyq5PB084XLES5TpOSRA3wjXAlIWMhum2kRcv/41Sn2emQ0dycQW4uZXLejwKvg6EsvbdlVL+FYEct7A==",
 -      "dev": true
-+    "node_modules/@typescript-eslint/typescript-estree/node_modules/ts-api-utils": {
-+      "version": "2.1.0",
-+      "resolved": "https://registry.npmjs.org/ts-api-utils/-/ts-api-utils-2.1.0.tgz",
-+      "integrity": "sha512-CUgTZL1irw8u29bzrOD/nH85jqyc74D6SshFgujOIA7osm2Rz7dYH77agkx7H4FBNxDq7Cjf+IjaX/8zwFW+ZQ==",
-+      "dev": true,
-+      "license": "MIT",
-+      "engines": {
-+        "node": ">=18.12"
-+      },
-+      "peerDependencies": {
-+        "typescript": ">=4.8.4"
-+      }
-     },
+-    },
      "node_modules/@typescript-eslint/utils": {
 -      "version": "7.6.0",
 -      "resolved": "https://registry.npmjs.org/@typescript-eslint/utils/-/utils-7.6.0.tgz",
 -      "integrity": "sha512-x54gaSsRRI+Nwz59TXpCsr6harB98qjXYzsRxGqvA5Ue3kQH+FxS7FYU81g/omn22ML2pZJkisy6Q+ElK8pBCA==",
-+      "version": "8.31.1",
-+      "resolved": "https://registry.npmjs.org/@typescript-eslint/utils/-/utils-8.31.1.tgz",
-+      "integrity": "sha512-2DSI4SNfF5T4oRveQ4nUrSjUqjMND0nLq9rEkz0gfGr3tg0S5KB6DhwR+WZPCjzkZl3cH+4x2ce3EsL50FubjQ==",
++      "version": "7.18.0",
++      "resolved": "https://registry.npmjs.org/@typescript-eslint/utils/-/utils-7.18.0.tgz",
++      "integrity": "sha512-kK0/rNa2j74XuHVcoCZxdFBMF+aq/vH83CXAOHieC+2Gis4mF8jJXT5eAfyD3K0sAxtPuwxaIOIOvhwzVDt/kw==",
        "dev": true,
 +      "license": "MIT",
        "dependencies": {
@@ -490,40 +269,25 @@ index be143b7..6e8b0b4 100644
 -        "@typescript-eslint/types": "7.6.0",
 -        "@typescript-eslint/typescript-estree": "7.6.0",
 -        "semver": "^7.6.0"
-+        "@typescript-eslint/scope-manager": "8.31.1",
-+        "@typescript-eslint/types": "8.31.1",
-+        "@typescript-eslint/typescript-estree": "8.31.1"
++        "@typescript-eslint/scope-manager": "7.18.0",
++        "@typescript-eslint/types": "7.18.0",
++        "@typescript-eslint/typescript-estree": "7.18.0"
        },
        "engines": {
--        "node": "^18.18.0 || >=20.0.0"
-+        "node": "^18.18.0 || ^20.9.0 || >=21.1.0"
-       },
-       "funding": {
-         "type": "opencollective",
-         "url": "https://opencollective.com/typescript-eslint"
-       },
-       "peerDependencies": {
--        "eslint": "^8.56.0"
-+        "eslint": "^8.57.0 || ^9.0.0",
-+        "typescript": ">=4.8.4 <5.9.0"
+         "node": "^18.18.0 || >=20.0.0"
+@@ -3441,46 +3352,14 @@
+         "eslint": "^8.56.0"
        }
      },
 -    "node_modules/@typescript-eslint/utils/node_modules/lru-cache": {
 -      "version": "6.0.0",
 -      "resolved": "https://registry.npmjs.org/lru-cache/-/lru-cache-6.0.0.tgz",
 -      "integrity": "sha512-Jo6dJ04CmSjuznwJSS3pUeWmd/H0ffTlkXXgwZi+eq1UCmqQwCh+eLsYOYCwY991i2Fah4h1BEMCx4qThGbsiA==",
-+    "node_modules/@typescript-eslint/visitor-keys": {
-+      "version": "8.31.1",
-+      "resolved": "https://registry.npmjs.org/@typescript-eslint/visitor-keys/-/visitor-keys-8.31.1.tgz",
-+      "integrity": "sha512-I+/rgqOVBn6f0o7NDTmAPWWC6NuqhV174lfYvAm9fUaWeiefLdux9/YI3/nLugEn9L8fcSi0XmpKi/r5u0nmpw==",
-       "dev": true,
-+      "license": "MIT",
-       "dependencies": {
+-      "dev": true,
+-      "dependencies": {
 -        "yallist": "^4.0.0"
-+        "@typescript-eslint/types": "8.31.1",
-+        "eslint-visitor-keys": "^4.2.0"
-       },
-       "engines": {
+-      },
+-      "engines": {
 -        "node": ">=10"
 -      }
 -    },
@@ -537,47 +301,33 @@ index be143b7..6e8b0b4 100644
 -      },
 -      "bin": {
 -        "semver": "bin/semver.js"
-+        "node": "^18.18.0 || ^20.9.0 || >=21.1.0"
-       },
+-      },
 -      "engines": {
 -        "node": ">=10"
-+      "funding": {
-+        "type": "opencollective",
-+        "url": "https://opencollective.com/typescript-eslint"
-       }
-     },
+-      }
+-    },
 -    "node_modules/@typescript-eslint/utils/node_modules/yallist": {
 -      "version": "4.0.0",
 -      "resolved": "https://registry.npmjs.org/yallist/-/yallist-4.0.0.tgz",
 -      "integrity": "sha512-3wdGidZyq5PB084XLES5TpOSRA3wjXAlIWMhum2kRcv/41Sn2emQ0dycQW4uZXLejwKvg6EsvbdlVL+FYEct7A==",
 -      "dev": true
 -    },
--    "node_modules/@typescript-eslint/visitor-keys": {
+     "node_modules/@typescript-eslint/visitor-keys": {
 -      "version": "7.6.0",
 -      "resolved": "https://registry.npmjs.org/@typescript-eslint/visitor-keys/-/visitor-keys-7.6.0.tgz",
 -      "integrity": "sha512-4eLB7t+LlNUmXzfOu1VAIAdkjbu5xNSerURS9X/S5TUKWFRpXRQZbmtPqgKmYx8bj3J0irtQXSiWAOY82v+cgw==",
-+    "node_modules/@typescript-eslint/visitor-keys/node_modules/eslint-visitor-keys": {
-+      "version": "4.2.0",
-+      "resolved": "https://registry.npmjs.org/eslint-visitor-keys/-/eslint-visitor-keys-4.2.0.tgz",
-+      "integrity": "sha512-UyLnSehNt62FFhSwjZlHmeokpRK59rcz29j+F1/aDgbkbRTk7wIc9XzdoasMUbRNKDM0qQt/+BJ4BrpFeABemw==",
++      "version": "7.18.0",
++      "resolved": "https://registry.npmjs.org/@typescript-eslint/visitor-keys/-/visitor-keys-7.18.0.tgz",
++      "integrity": "sha512-cDF0/Gf81QpY3xYyJKDV14Zwdmid5+uuENhjH2EqFaF0ni+yAyq/LzMaIJdhNJXZI7uLzwIlA+V7oWoyn6Curg==",
        "dev": true,
--      "dependencies": {
++      "license": "MIT",
+       "dependencies": {
 -        "@typescript-eslint/types": "7.6.0",
--        "eslint-visitor-keys": "^3.4.3"
--      },
-+      "license": "Apache-2.0",
-       "engines": {
--        "node": "^18.18.0 || >=20.0.0"
-+        "node": "^18.18.0 || ^20.9.0 || >=21.1.0"
++        "@typescript-eslint/types": "7.18.0",
+         "eslint-visitor-keys": "^3.4.3"
        },
-       "funding": {
--        "type": "opencollective",
--        "url": "https://opencollective.com/typescript-eslint"
-+        "url": "https://opencollective.com/eslint"
-       }
-     },
-     "node_modules/@ungap/structured-clone": {
-@@ -3591,6 +3406,40 @@
+       "engines": {
+@@ -3592,6 +3471,40 @@
          }
        }
      },
@@ -618,82 +368,141 @@ index be143b7..6e8b0b4 100644
      "node_modules/@vue/eslint-config-typescript/node_modules/@typescript-eslint/parser": {
        "version": "7.18.0",
        "resolved": "https://registry.npmjs.org/@typescript-eslint/parser/-/parser-7.18.0.tgz",
-@@ -3638,6 +3487,34 @@
-         "url": "https://opencollective.com/typescript-eslint"
-       }
-     },
-+    "node_modules/@vue/eslint-config-typescript/node_modules/@typescript-eslint/type-utils": {
-+      "version": "7.18.0",
-+      "resolved": "https://registry.npmjs.org/@typescript-eslint/type-utils/-/type-utils-7.18.0.tgz",
-+      "integrity": "sha512-XL0FJXuCLaDuX2sYqZUUSOJ2sG5/i1AAze+axqmLnSkNEVMVYLF+cbwlB2w8D1tinFuSikHmFta+P+HOofrLeA==",
-+      "dev": true,
-+      "license": "MIT",
-+      "dependencies": {
-+        "@typescript-eslint/typescript-estree": "7.18.0",
-+        "@typescript-eslint/utils": "7.18.0",
-+        "debug": "^4.3.4",
-+        "ts-api-utils": "^1.3.0"
-+      },
-+      "engines": {
-+        "node": "^18.18.0 || >=20.0.0"
-+      },
-+      "funding": {
-+        "type": "opencollective",
-+        "url": "https://opencollective.com/typescript-eslint"
-+      },
-+      "peerDependencies": {
-+        "eslint": "^8.56.0"
-+      },
-+      "peerDependenciesMeta": {
-+        "typescript": {
-+          "optional": true
-+        }
-+      }
-+    },
-     "node_modules/@vue/eslint-config-typescript/node_modules/@typescript-eslint/types": {
-       "version": "7.18.0",
-       "resolved": "https://registry.npmjs.org/@typescript-eslint/types/-/types-7.18.0.tgz",
-@@ -3681,6 +3558,29 @@
+@@ -3621,124 +3534,6 @@
          }
        }
      },
-+    "node_modules/@vue/eslint-config-typescript/node_modules/@typescript-eslint/utils": {
-+      "version": "7.18.0",
-+      "resolved": "https://registry.npmjs.org/@typescript-eslint/utils/-/utils-7.18.0.tgz",
-+      "integrity": "sha512-kK0/rNa2j74XuHVcoCZxdFBMF+aq/vH83CXAOHieC+2Gis4mF8jJXT5eAfyD3K0sAxtPuwxaIOIOvhwzVDt/kw==",
-+      "dev": true,
-+      "license": "MIT",
-+      "dependencies": {
-+        "@eslint-community/eslint-utils": "^4.4.0",
-+        "@typescript-eslint/scope-manager": "7.18.0",
-+        "@typescript-eslint/types": "7.18.0",
-+        "@typescript-eslint/typescript-estree": "7.18.0"
-+      },
-+      "engines": {
-+        "node": "^18.18.0 || >=20.0.0"
-+      },
-+      "funding": {
-+        "type": "opencollective",
-+        "url": "https://opencollective.com/typescript-eslint"
-+      },
-+      "peerDependencies": {
-+        "eslint": "^8.56.0"
-+      }
-+    },
-     "node_modules/@vue/eslint-config-typescript/node_modules/@typescript-eslint/visitor-keys": {
-       "version": "7.18.0",
-       "resolved": "https://registry.npmjs.org/@typescript-eslint/visitor-keys/-/visitor-keys-7.18.0.tgz",
+-    "node_modules/@vue/eslint-config-typescript/node_modules/@typescript-eslint/scope-manager": {
+-      "version": "7.18.0",
+-      "resolved": "https://registry.npmjs.org/@typescript-eslint/scope-manager/-/scope-manager-7.18.0.tgz",
+-      "integrity": "sha512-jjhdIE/FPF2B7Z1uzc6i3oWKbGcHb87Qw7AWj6jmEqNOfDFbJWtjt/XfwCpvNkpGWlcJaog5vTR+VV8+w9JflA==",
+-      "dev": true,
+-      "license": "MIT",
+-      "dependencies": {
+-        "@typescript-eslint/types": "7.18.0",
+-        "@typescript-eslint/visitor-keys": "7.18.0"
+-      },
+-      "engines": {
+-        "node": "^18.18.0 || >=20.0.0"
+-      },
+-      "funding": {
+-        "type": "opencollective",
+-        "url": "https://opencollective.com/typescript-eslint"
+-      }
+-    },
+-    "node_modules/@vue/eslint-config-typescript/node_modules/@typescript-eslint/types": {
+-      "version": "7.18.0",
+-      "resolved": "https://registry.npmjs.org/@typescript-eslint/types/-/types-7.18.0.tgz",
+-      "integrity": "sha512-iZqi+Ds1y4EDYUtlOOC+aUmxnE9xS/yCigkjA7XpTKV6nCBd3Hp/PRGGmdwnfkV2ThMyYldP1wRpm/id99spTQ==",
+-      "dev": true,
+-      "license": "MIT",
+-      "engines": {
+-        "node": "^18.18.0 || >=20.0.0"
+-      },
+-      "funding": {
+-        "type": "opencollective",
+-        "url": "https://opencollective.com/typescript-eslint"
+-      }
+-    },
+-    "node_modules/@vue/eslint-config-typescript/node_modules/@typescript-eslint/typescript-estree": {
+-      "version": "7.18.0",
+-      "resolved": "https://registry.npmjs.org/@typescript-eslint/typescript-estree/-/typescript-estree-7.18.0.tgz",
+-      "integrity": "sha512-aP1v/BSPnnyhMHts8cf1qQ6Q1IFwwRvAQGRvBFkWlo3/lH29OXA3Pts+c10nxRxIBrDnoMqzhgdwVe5f2D6OzA==",
+-      "dev": true,
+-      "license": "BSD-2-Clause",
+-      "dependencies": {
+-        "@typescript-eslint/types": "7.18.0",
+-        "@typescript-eslint/visitor-keys": "7.18.0",
+-        "debug": "^4.3.4",
+-        "globby": "^11.1.0",
+-        "is-glob": "^4.0.3",
+-        "minimatch": "^9.0.4",
+-        "semver": "^7.6.0",
+-        "ts-api-utils": "^1.3.0"
+-      },
+-      "engines": {
+-        "node": "^18.18.0 || >=20.0.0"
+-      },
+-      "funding": {
+-        "type": "opencollective",
+-        "url": "https://opencollective.com/typescript-eslint"
+-      },
+-      "peerDependenciesMeta": {
+-        "typescript": {
+-          "optional": true
+-        }
+-      }
+-    },
+-    "node_modules/@vue/eslint-config-typescript/node_modules/@typescript-eslint/visitor-keys": {
+-      "version": "7.18.0",
+-      "resolved": "https://registry.npmjs.org/@typescript-eslint/visitor-keys/-/visitor-keys-7.18.0.tgz",
+-      "integrity": "sha512-cDF0/Gf81QpY3xYyJKDV14Zwdmid5+uuENhjH2EqFaF0ni+yAyq/LzMaIJdhNJXZI7uLzwIlA+V7oWoyn6Curg==",
+-      "dev": true,
+-      "license": "MIT",
+-      "dependencies": {
+-        "@typescript-eslint/types": "7.18.0",
+-        "eslint-visitor-keys": "^3.4.3"
+-      },
+-      "engines": {
+-        "node": "^18.18.0 || >=20.0.0"
+-      },
+-      "funding": {
+-        "type": "opencollective",
+-        "url": "https://opencollective.com/typescript-eslint"
+-      }
+-    },
+-    "node_modules/@vue/eslint-config-typescript/node_modules/brace-expansion": {
+-      "version": "2.0.1",
+-      "resolved": "https://registry.npmjs.org/brace-expansion/-/brace-expansion-2.0.1.tgz",
+-      "integrity": "sha512-XnAIvQ8eM+kC6aULx6wuQiwVsnzsi9d3WxzV3FpWTGA19F621kwdbsAcFKXgKUHZWsy+mY6iL1sHTxWEFCytDA==",
+-      "dev": true,
+-      "license": "MIT",
+-      "dependencies": {
+-        "balanced-match": "^1.0.0"
+-      }
+-    },
+-    "node_modules/@vue/eslint-config-typescript/node_modules/minimatch": {
+-      "version": "9.0.5",
+-      "resolved": "https://registry.npmjs.org/minimatch/-/minimatch-9.0.5.tgz",
+-      "integrity": "sha512-G6T0ZX48xgozx7587koeX9Ys2NYy6Gmv//P89sEte9V9whIapMNF4idKxnW2QtCcLiTWlb/wfCabAtAFWhhBow==",
+-      "dev": true,
+-      "license": "ISC",
+-      "dependencies": {
+-        "brace-expansion": "^2.0.1"
+-      },
+-      "engines": {
+-        "node": ">=16 || 14 >=14.17"
+-      },
+-      "funding": {
+-        "url": "https://github.com/sponsors/isaacs"
+-      }
+-    },
+-    "node_modules/@vue/eslint-config-typescript/node_modules/semver": {
+-      "version": "7.6.3",
+-      "resolved": "https://registry.npmjs.org/semver/-/semver-7.6.3.tgz",
+-      "integrity": "sha512-oVekP1cKtI+CTDvHWYFUcMtsK/00wmAEfyqKfNdARm8u1wNVhSgaX7A8d4UuIlUI5e84iEwOhs7ZPYRmzU9U6A==",
+-      "dev": true,
+-      "license": "ISC",
+-      "bin": {
+-        "semver": "bin/semver.js"
+-      },
+-      "engines": {
+-        "node": ">=10"
+-      }
+-    },
+     "node_modules/@vue/reactivity": {
+       "version": "3.5.13",
+       "resolved": "https://registry.npmjs.org/@vue/reactivity/-/reactivity-3.5.13.tgz",
 diff --git a/Rnwood.Smtp4dev/ClientApp/package.json b/Rnwood.Smtp4dev/ClientApp/package.json
-index a9e301a..619e55b 100644
+index 46c7a6f..75a3a4a 100644
 --- a/Rnwood.Smtp4dev/ClientApp/package.json
 +++ b/Rnwood.Smtp4dev/ClientApp/package.json
-@@ -19,7 +19,8 @@
+@@ -19,7 +19,7 @@
      "@microsoft/signalr": "^8.0.0",
      "@types/jest": "^29.5.12",
      "@types/sanitize-html": "^2.11.0",
 -    "@typescript-eslint/parser": "^8.0.0",
-+    "@typescript-eslint/eslint-plugin": "^8.31.1",
-+    "@typescript-eslint/parser": "^8.31.1",
++    "@typescript-eslint/parser": "^8.32.1",
      "@vitejs/plugin-vue": "^5.0.4",
      "@vue/eslint-config-typescript": "^13.0.0",
      "@vue/vue3-jest": "^29.2.6",
