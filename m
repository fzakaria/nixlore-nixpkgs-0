From: "kashw2" <supra4keanu@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] documenso: 2.14.0 -> 2.21.1
Date: Mon, 09 Nov 2026 02:58:51 +0000
Message-ID: <585239.patch.b96201c459dc@nixpkgs.nixlore.dev>
In-Reply-To: <585239@nixpkgs.nixlore.dev>
References: <585239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585239/commits/b96201c459dce8b18d507d15c3c1980fb0ce58e6
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/documenso/documenso/releases/tag/v2.21.1

Upstream switched to the @documenso/skia-canvas fork, so fetch its
prebuilt binary and place it in the new module path.
---
 .../do/documenso/package-lock.json.patch      | 255 ++----------------
 pkgs/by-name/do/documenso/package.json.patch  |  14 +-
 pkgs/by-name/do/documenso/package.nix         |  18 +-
 pkgs/by-name/do/documenso/turbo.json.patch    |  12 +-
 .../do/documenso/update-from-upstream.sh      |   2 +-
 5 files changed, 42 insertions(+), 259 deletions(-)

diff --git a/pkgs/by-name/do/documenso/package-lock.json.patch b/pkgs/by-name/do/documenso/package-lock.json.patch
index b14bd0071721..00834194f843 100644
--- a/pkgs/by-name/do/documenso/package-lock.json.patch
+++ b/pkgs/by-name/do/documenso/package-lock.json.patch
@@ -1,25 +1,25 @@
 diff --git a/package-lock.json b/package-lock.json
-index cb4e523..51f3b56 100644
+index b999c2b..84ff8f1 100644
 --- a/package-lock.json
 +++ b/package-lock.json
-@@ -46,7 +46,6 @@
-         "dotenv-cli": "^11.0.0",
+@@ -80,7 +80,6 @@
+         "esbuild": "^0.28.1",
          "husky": "^9.1.7",
          "inngest": "^3.54.0",
--        "inngest-cli": "^1.17.9",
+-        "inngest-cli": "^1.44.0",
          "lint-staged": "^16.2.7",
          "nanoid": "^5.1.6",
-         "nodemailer": "^8.0.5",
-@@ -61,7 +60,7 @@
+         "nodemailer": "^9.0.0",
+@@ -95,7 +94,7 @@
          "rimraf": "^6.1.2",
          "superjson": "^2.2.5",
          "syncpack": "^14.0.0-alpha.27",
--        "turbo": "^1.13.4",
+-        "turbo": "^2.10.0",
 +        "turbo": "^2.10.1",
          "vite": "^7.2.4",
          "vite-plugin-static-copy": "^3.1.4",
          "zod-openapi": "^4.2.4",
-@@ -4519,19 +4518,6 @@
+@@ -4328,19 +4327,6 @@
          "url": "https://github.com/chalk/strip-ansi?sponsor=1"
        }
      },
@@ -39,105 +39,14 @@ index cb4e523..51f3b56 100644
      "node_modules/@jest/schemas": {
        "version": "29.6.3",
        "resolved": "https://registry.npmjs.org/@jest/schemas/-/schemas-29.6.3.tgz",
-@@ -13599,6 +13585,90 @@
-         }
-       }
-     },
-+    "node_modules/@turbo/darwin-64": {
-+      "version": "2.10.1",
-+      "resolved": "https://registry.npmjs.org/@turbo/darwin-64/-/darwin-64-2.10.1.tgz",
-+      "integrity": "sha512-EjfrTXVmT0r4Spv+nu1KRcvjqavCq35F5GRCvoxQi83uoX3wxQ2QTgDkSxO8O4HVXyi28dW0of/y2RFBOD4emA==",
-+      "cpu": [
-+        "x64"
-+      ],
-+      "dev": true,
-+      "license": "MIT",
-+      "optional": true,
-+      "os": [
-+        "darwin"
-+      ]
-+    },
-+    "node_modules/@turbo/darwin-arm64": {
-+      "version": "2.10.1",
-+      "resolved": "https://registry.npmjs.org/@turbo/darwin-arm64/-/darwin-arm64-2.10.1.tgz",
-+      "integrity": "sha512-nVNvaJ7aHxF5zBw8Nc9Er2Iw8A/SPAw25sqlu/63/qGfDMGdarRYrxjdM0O0XK8X8bGg3Yr93Ro7I5tJksrfgA==",
-+      "cpu": [
-+        "arm64"
-+      ],
-+      "dev": true,
-+      "license": "MIT",
-+      "optional": true,
-+      "os": [
-+        "darwin"
-+      ]
-+    },
-+    "node_modules/@turbo/linux-64": {
-+      "version": "2.10.1",
-+      "resolved": "https://registry.npmjs.org/@turbo/linux-64/-/linux-64-2.10.1.tgz",
-+      "integrity": "sha512-jaYr5GQGfW2jMkoux7/Yh+pUhKgqBM0pyAZnNTUybnVPy4qB2jP0C4B32Nmg00BYaAU3FaWr/bQ3CKKIYjdI2Q==",
-+      "cpu": [
-+        "x64"
-+      ],
-+      "dev": true,
-+      "license": "MIT",
-+      "optional": true,
-+      "os": [
-+        "linux"
-+      ]
-+    },
-+    "node_modules/@turbo/linux-arm64": {
-+      "version": "2.10.1",
-+      "resolved": "https://registry.npmjs.org/@turbo/linux-arm64/-/linux-arm64-2.10.1.tgz",
-+      "integrity": "sha512-2Wg5TBGYQjaPMJhQzYf0EEM9N5mSE3AKmWBWKz6fsjZ8dlLL4uV7X3PnwtNO1+kRYjwg34ilJwweaT8MvxZOcA==",
-+      "cpu": [
-+        "arm64"
-+      ],
-+      "dev": true,
-+      "license": "MIT",
-+      "optional": true,
-+      "os": [
-+        "linux"
-+      ]
-+    },
-+    "node_modules/@turbo/windows-64": {
-+      "version": "2.10.1",
-+      "resolved": "https://registry.npmjs.org/@turbo/windows-64/-/windows-64-2.10.1.tgz",
-+      "integrity": "sha512-fRCK6wZiWQgE5fb+WpaBgDsHNo/fKcCoMEOms9E5Il/Bp/ec9uhsVNn0V/2gmN2hSCyFm7oKf0BZY6Lb6CDMOQ==",
-+      "cpu": [
-+        "x64"
-+      ],
-+      "dev": true,
-+      "license": "MIT",
-+      "optional": true,
-+      "os": [
-+        "win32"
-+      ]
-+    },
-+    "node_modules/@turbo/windows-arm64": {
-+      "version": "2.10.1",
-+      "resolved": "https://registry.npmjs.org/@turbo/windows-arm64/-/windows-arm64-2.10.1.tgz",
-+      "integrity": "sha512-6REIwRpmmnJdHYL+fIv2BGBC9PYd+8Ta+J53nmcHjqi46v/z+hS1sirYU5fg7Cg1r9/99dpRtSXHKTgvcLYSpg==",
-+      "cpu": [
-+        "arm64"
-+      ],
-+      "dev": true,
-+      "license": "MIT",
-+      "optional": true,
-+      "os": [
-+        "win32"
-+      ]
-+    },
-     "node_modules/@tybys/wasm-util": {
-       "version": "0.10.1",
-       "resolved": "https://registry.npmjs.org/@tybys/wasm-util/-/wasm-util-0.10.1.tgz",
-@@ -14520,16 +14590,6 @@
+@@ -15099,16 +15085,6 @@
          "acorn": "^6.0.0 || ^7.0.0 || ^8.0.0"
        }
      },
 -    "node_modules/adm-zip": {
--      "version": "0.5.16",
--      "resolved": "https://registry.npmjs.org/adm-zip/-/adm-zip-0.5.16.tgz",
--      "integrity": "sha512-TGw5yVi4saajsSEgz25grObGHEUaDrniwvA2qwSC060KfqGPdglhvPMA2lPIoxs3PQIItj2iag35fONcQqgUaQ==",
+-      "version": "0.5.18",
+-      "resolved": "https://registry.npmjs.org/adm-zip/-/adm-zip-0.5.18.tgz",
+-      "integrity": "sha512-ufJnssQGbxzLNS1Ho9bCtX4rQKCCvoVuDLHoJyc3F9dOGDB4BkWs2Ci0kv53lqocAEQ/Cbi+I2XCsNYGqVYqng==",
 -      "dev": true,
 -      "license": "MIT",
 -      "engines": {
@@ -147,7 +56,7 @@ index cb4e523..51f3b56 100644
      "node_modules/agent-base": {
        "version": "7.1.4",
        "resolved": "https://registry.npmjs.org/agent-base/-/agent-base-7.1.4.tgz",
-@@ -15567,16 +15627,6 @@
+@@ -16200,16 +16176,6 @@
          "fsevents": "~2.3.1"
        }
      },
@@ -164,14 +73,14 @@ index cb4e523..51f3b56 100644
      "node_modules/ci-info": {
        "version": "3.9.0",
        "resolved": "https://registry.npmjs.org/ci-info/-/ci-info-3.9.0.tgz",
-@@ -20684,24 +20734,6 @@
+@@ -20855,24 +20821,6 @@
          }
        }
      },
 -    "node_modules/inngest-cli": {
--      "version": "1.17.9",
--      "resolved": "https://registry.npmjs.org/inngest-cli/-/inngest-cli-1.17.9.tgz",
--      "integrity": "sha512-4s2pwwiDiNS2AAWvX/pWXSnqyGE5b9Uf0qj2MlWmSVCzTNNwoxNWu6GEDfISWnyV2CMAq41CwuzcYzzLmqcNuA==",
+-      "version": "1.46.0",
+-      "resolved": "https://registry.npmjs.org/inngest-cli/-/inngest-cli-1.46.0.tgz",
+-      "integrity": "sha512-1m8kiPEq0CTqrz5/kdQ75pgLu6dNmpPWbL8fwX+mTGKoVPfljaNMxoVcLIc+yCA1I/jLST04i0EADFeRmRHmwA==",
 -      "dev": true,
 -      "hasInstallScript": true,
 -      "license": "SEE LICENSE IN LICENSE.md",
@@ -189,7 +98,7 @@ index cb4e523..51f3b56 100644
      "node_modules/inngest/node_modules/ansi-regex": {
        "version": "4.1.1",
        "resolved": "https://registry.npmjs.org/ansi-regex/-/ansi-regex-4.1.1.tgz",
-@@ -23587,19 +23619,6 @@
+@@ -23786,19 +23734,6 @@
          "node": ">=16 || 14 >=14.17"
        }
      },
@@ -209,14 +118,14 @@ index cb4e523..51f3b56 100644
      "node_modules/mlly": {
        "version": "1.8.0",
        "resolved": "https://registry.npmjs.org/mlly/-/mlly-1.8.0.tgz",
-@@ -28767,33 +28786,6 @@
+@@ -28909,33 +28844,6 @@
          "url": "https://opencollective.com/webpack"
        }
      },
 -    "node_modules/tar": {
--      "version": "7.5.13",
--      "resolved": "https://registry.npmjs.org/tar/-/tar-7.5.13.tgz",
--      "integrity": "sha512-tOG/7GyXpFevhXVh8jOPJrmtRpOTsYqUIkVdVooZYJS/z8WhfQUX8RJILmeuJNinGAMSu1veBr4asSHFt5/hng==",
+-      "version": "7.5.22",
+-      "resolved": "https://registry.npmjs.org/tar/-/tar-7.5.22.tgz",
+-      "integrity": "sha512-MFO/QzvtAOmJbkhOaCTvbGcFN9L9b+JunIsDwaKljSOdcLMea3NJ1k9Usz/rjdfSXTq4dfzfeS7W4p4YOAAHeA==",
 -      "dev": true,
 -      "license": "BlueOak-1.0.0",
 -      "dependencies": {
@@ -243,125 +152,7 @@ index cb4e523..51f3b56 100644
      "node_modules/teeny-request": {
        "version": "10.1.2",
        "resolved": "https://registry.npmjs.org/teeny-request/-/teeny-request-10.1.2.tgz",
-@@ -29178,107 +29170,23 @@
-       "license": "0BSD"
-     },
-     "node_modules/turbo": {
--      "version": "1.13.4",
--      "resolved": "https://registry.npmjs.org/turbo/-/turbo-1.13.4.tgz",
--      "integrity": "sha512-1q7+9UJABuBAHrcC4Sxp5lOqYS5mvxRrwa33wpIyM18hlOCpRD/fTJNxZ0vhbMcJmz15o9kkVm743mPn7p6jpQ==",
-+      "version": "2.10.1",
-+      "resolved": "https://registry.npmjs.org/turbo/-/turbo-2.10.1.tgz",
-+      "integrity": "sha512-z9WGX2bAfElLOri8JY6pcwr+GfS18B5iGefLcvv3nwM9MoE/fPQQhpgZKTRlBciqGSDuLnfNyfP+eji8mEapQA==",
-       "dev": true,
--      "license": "MPL-2.0",
-+      "license": "MIT",
-       "bin": {
-         "turbo": "bin/turbo"
-       },
-       "optionalDependencies": {
--        "turbo-darwin-64": "1.13.4",
--        "turbo-darwin-arm64": "1.13.4",
--        "turbo-linux-64": "1.13.4",
--        "turbo-linux-arm64": "1.13.4",
--        "turbo-windows-64": "1.13.4",
--        "turbo-windows-arm64": "1.13.4"
-+        "@turbo/darwin-64": "2.10.1",
-+        "@turbo/darwin-arm64": "2.10.1",
-+        "@turbo/linux-64": "2.10.1",
-+        "@turbo/linux-arm64": "2.10.1",
-+        "@turbo/windows-64": "2.10.1",
-+        "@turbo/windows-arm64": "2.10.1"
-       }
-     },
--    "node_modules/turbo-darwin-64": {
--      "version": "1.13.4",
--      "resolved": "https://registry.npmjs.org/turbo-darwin-64/-/turbo-darwin-64-1.13.4.tgz",
--      "integrity": "sha512-A0eKd73R7CGnRinTiS7txkMElg+R5rKFp9HV7baDiEL4xTG1FIg/56Vm7A5RVgg8UNgG2qNnrfatJtb+dRmNdw==",
--      "cpu": [
--        "x64"
--      ],
--      "dev": true,
--      "license": "MPL-2.0",
--      "optional": true,
--      "os": [
--        "darwin"
--      ]
--    },
--    "node_modules/turbo-darwin-arm64": {
--      "version": "1.13.4",
--      "resolved": "https://registry.npmjs.org/turbo-darwin-arm64/-/turbo-darwin-arm64-1.13.4.tgz",
--      "integrity": "sha512-eG769Q0NF6/Vyjsr3mKCnkG/eW6dKMBZk6dxWOdrHfrg6QgfkBUk0WUUujzdtVPiUIvsh4l46vQrNVd9EOtbyA==",
--      "cpu": [
--        "arm64"
--      ],
--      "dev": true,
--      "license": "MPL-2.0",
--      "optional": true,
--      "os": [
--        "darwin"
--      ]
--    },
--    "node_modules/turbo-linux-64": {
--      "version": "1.13.4",
--      "resolved": "https://registry.npmjs.org/turbo-linux-64/-/turbo-linux-64-1.13.4.tgz",
--      "integrity": "sha512-Bq0JphDeNw3XEi+Xb/e4xoKhs1DHN7OoLVUbTIQz+gazYjigVZvtwCvgrZI7eW9Xo1eOXM2zw2u1DGLLUfmGkQ==",
--      "cpu": [
--        "x64"
--      ],
--      "dev": true,
--      "license": "MPL-2.0",
--      "optional": true,
--      "os": [
--        "linux"
--      ]
--    },
--    "node_modules/turbo-linux-arm64": {
--      "version": "1.13.4",
--      "resolved": "https://registry.npmjs.org/turbo-linux-arm64/-/turbo-linux-arm64-1.13.4.tgz",
--      "integrity": "sha512-BJcXw1DDiHO/okYbaNdcWN6szjXyHWx9d460v6fCHY65G8CyqGU3y2uUTPK89o8lq/b2C8NK0yZD+Vp0f9VoIg==",
--      "cpu": [
--        "arm64"
--      ],
--      "dev": true,
--      "license": "MPL-2.0",
--      "optional": true,
--      "os": [
--        "linux"
--      ]
--    },
--    "node_modules/turbo-windows-64": {
--      "version": "1.13.4",
--      "resolved": "https://registry.npmjs.org/turbo-windows-64/-/turbo-windows-64-1.13.4.tgz",
--      "integrity": "sha512-OFFhXHOFLN7A78vD/dlVuuSSVEB3s9ZBj18Tm1hk3aW1HTWTuAw0ReN6ZNlVObZUHvGy8d57OAGGxf2bT3etQw==",
--      "cpu": [
--        "x64"
--      ],
--      "dev": true,
--      "license": "MPL-2.0",
--      "optional": true,
--      "os": [
--        "win32"
--      ]
--    },
--    "node_modules/turbo-windows-arm64": {
--      "version": "1.13.4",
--      "resolved": "https://registry.npmjs.org/turbo-windows-arm64/-/turbo-windows-arm64-1.13.4.tgz",
--      "integrity": "sha512-u5A+VOKHswJJmJ8o8rcilBfU5U3Y1TTAfP9wX8bFh8teYF1ghP0EhtMRLjhtp6RPa+XCxHHVA2CiC3gbh5eg5g==",
--      "cpu": [
--        "arm64"
--      ],
--      "dev": true,
--      "license": "MPL-2.0",
--      "optional": true,
--      "os": [
--        "win32"
--      ]
--    },
-     "node_modules/type-is": {
-       "version": "1.6.18",
-       "resolved": "https://registry.npmjs.org/type-is/-/type-is-1.6.18.tgz",
-@@ -30550,6 +30458,8 @@
+@@ -30668,6 +30576,8 @@
      },
      "packages/app-tests/node_modules/@playwright/test": {
        "version": "1.56.1",
diff --git a/pkgs/by-name/do/documenso/package.json.patch b/pkgs/by-name/do/documenso/package.json.patch
index 8b546e93a620..36c828cd2e3c 100644
--- a/pkgs/by-name/do/documenso/package.json.patch
+++ b/pkgs/by-name/do/documenso/package.json.patch
@@ -1,20 +1,20 @@
 diff --git a/package.json b/package.json
-index d0ffcb2..9b47856 100644
+index 6aef8ce..7d88820 100644
 --- a/package.json
 +++ b/package.json
-@@ -63,7 +63,6 @@
-     "dotenv-cli": "^11.0.0",
+@@ -82,7 +82,6 @@
+     "esbuild": "^0.28.1",
      "husky": "^9.1.7",
      "inngest": "^3.54.0",
--    "inngest-cli": "^1.17.9",
+-    "inngest-cli": "^1.44.0",
      "lint-staged": "^16.2.7",
      "nanoid": "^5.1.6",
-     "nodemailer": "^8.0.5",
-@@ -78,7 +77,7 @@
+     "nodemailer": "^9.0.0",
+@@ -97,7 +96,7 @@
      "rimraf": "^6.1.2",
      "superjson": "^2.2.5",
      "syncpack": "^14.0.0-alpha.27",
--    "turbo": "^1.13.4",
+-    "turbo": "^2.10.0",
 +    "turbo": "^2.10.1",
      "vite": "^7.2.4",
      "vite-plugin-static-copy": "^3.1.4",
diff --git a/pkgs/by-name/do/documenso/package.nix b/pkgs/by-name/do/documenso/package.nix
index 8b9b3bfba22d..337bc0c91568 100644
--- a/pkgs/by-name/do/documenso/package.nix
+++ b/pkgs/by-name/do/documenso/package.nix
@@ -22,7 +22,7 @@
 }:
 
 let
-  skiaCanvasVersion = "3.0.8";
+  skiaCanvasVersion = "3.0.8-documenso.3";
   skiaCanvasTriplet =
     {
       x86_64-linux = "linux-x64-glibc";
@@ -31,24 +31,24 @@ let
     .${stdenv.hostPlatform.system}
       or (throw "unsupported skia-canvas platform ${stdenv.hostPlatform.system}");
   skiaCanvasPrebuild = fetchurl {
-    url = "https://github.com/samizdatco/skia-canvas/releases/download/v${skiaCanvasVersion}/${skiaCanvasTriplet}.gz";
+    url = "https://github.com/documenso/skia-canvas/releases/download/v${skiaCanvasVersion}/${skiaCanvasTriplet}.gz";
     hash =
       {
-        x86_64-linux = "sha256-9FklKQWZ1LfLUhHBI/re4nvImddVZpbi4zPQ76xpN7I=";
-        aarch64-linux = "sha256-BmXQemDAXZEqL9FFmus3cU6wRFwveEhAdjhUbD0uGnA=";
+        x86_64-linux = "sha256-fEmaJ5JM6S/z9pWhhlf8maMVOM9u3/eI7VFmbj/Ns44=";
+        aarch64-linux = "sha256-idJa+u84Cc0SjBcZSOs9sZlAHV81yF8eSOzdP5lmCus=";
       }
       .${stdenv.hostPlatform.system};
   };
 in
 buildNpmPackage (finalAttrs: {
   pname = "documenso";
-  version = "2.14.0";
+  version = "2.21.1";
 
   src = fetchFromGitHub {
     owner = "documenso";
     repo = "documenso";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-ZVcbOKBqjDnCo2pZKjaAuO3MK7r/S6k4kEHwBteHVGg=";
+    hash = "sha256-Li8tLI995JBCCkCUTY3HCe56Hp7xtGLDVjsS+Dsk98s=";
   };
 
   patches = [
@@ -57,7 +57,7 @@ buildNpmPackage (finalAttrs: {
     ./turbo.json.patch
   ];
 
-  npmDepsHash = "sha256-/Jt1ct/GSumu/pgTrmnVHdMhhg8J2Epvu7wnnCakqGs=";
+  npmDepsHash = "sha256-5cTOY0yZJGBPfY5eRsCvQR3TeoWBLJDHoTDe1+1ZujE=";
   npmDepsFetcherVersion = 2;
 
   nativeBuildInputs = [
@@ -93,8 +93,8 @@ buildNpmPackage (finalAttrs: {
   };
 
   preBuild = ''
-    mkdir -p node_modules/skia-canvas/lib
-    gzip -dc ${skiaCanvasPrebuild} > node_modules/skia-canvas/lib/skia.node
+    mkdir -p node_modules/@documenso/skia-canvas/lib
+    gzip -dc ${skiaCanvasPrebuild} > node_modules/@documenso/skia-canvas/lib/skia.node
 
     npm exec patch-package
   '';
diff --git a/pkgs/by-name/do/documenso/turbo.json.patch b/pkgs/by-name/do/documenso/turbo.json.patch
index 3377eba78b78..71ebf3569c8a 100644
--- a/pkgs/by-name/do/documenso/turbo.json.patch
+++ b/pkgs/by-name/do/documenso/turbo.json.patch
@@ -1,16 +1,8 @@
 diff --git a/turbo.json b/turbo.json
-index c5c0db0..8c79030 100644
+index b3b002d..6efd744 100644
 --- a/turbo.json
 +++ b/turbo.json
-@@ -1,6 +1,6 @@
- {
-   "$schema": "https://turbo.build/schema.json",
--  "pipeline": {
-+  "tasks": {
-     "build": {
-       "dependsOn": ["prebuild", "^build"],
-       "outputs": [".next/**", "!.next/cache/**"]
-@@ -152,5 +152,6 @@
+@@ -161,5 +161,6 @@
      "NEXT_PRIVATE_WEBHOOK_SSRF_BYPASS_HOSTS",
      "NEXT_PUBLIC_TURNSTILE_SITE_KEY",
      "NEXT_PRIVATE_TURNSTILE_SECRET_KEY"
diff --git a/pkgs/by-name/do/documenso/update-from-upstream.sh b/pkgs/by-name/do/documenso/update-from-upstream.sh
index 42f273366ff2..9e8f2e1c6a82 100755
--- a/pkgs/by-name/do/documenso/update-from-upstream.sh
+++ b/pkgs/by-name/do/documenso/update-from-upstream.sh
@@ -1,7 +1,7 @@
 #!/usr/bin/env bash
 set -euo pipefail
 
-version="2.14.0"
+version="2.21.1"
 
 usage() {
   printf "Usage: %s {about|update} [version]\n" "$0"
