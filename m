From: "ppom0" <ppom0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: winboat
Date: Thu, 20 Nov 2025 17:16:44 +0000
Message-ID: <462513.c3559181041@nixpkgs.nixlore.dev>
In-Reply-To: <462513@nixpkgs.nixlore.dev>
References: <462513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/462513#issuecomment-3559181041
X-GitHub-Login: ppom0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wow I didn't expect that much NixOS users to use winboat already!

I tried running `npm i` to update the package-lock.json, but I still get the same error message of package.json and package-lock.json not being in sync.

```diff
diff --git c/pkgs/by-name/wi/winboat/package.nix i/pkgs/by-name/wi/winboat/package.nix
index 68c725210acc..f1b837729141 100644
--- c/pkgs/by-name/wi/winboat/package.nix
+++ i/pkgs/by-name/wi/winboat/package.nix
@@ -40,10 +40,12 @@ buildNpmPackage (final: {
   buildInputs = [ udev ];
 
   env.ELECTRON_SKIP_BINARY_DOWNLOAD = 1;
-  npmDepsHash = "sha256-nW+cGX4Y0Ndn1ubo4U3n8ZrjM5NkxIt4epB0AghPrNQ=";
+  npmDepsHash = "sha256-G/fm/6i8uSFOD7lJWOFicwmgPwPbpXmXh4PoKyMrTcU=";
   nodejs = nodejs_24;
   makeCacheWritable = true;
 
+  patches = [./package-lock.json.diff];
+
   guest-server = pkgsCross.mingwW64.callPackage ./guest-server.nix { };
   passthru = {
     guest-server = final.guest-server;
diff --git c/pkgs/by-name/wi/winboat/package-lock.json.diff i/pkgs/by-name/wi/winboat/package-lock.json.diff
new file mode 100644
index 000000000000..27d6a4cfd3c7
--- /dev/null
+++ i/pkgs/by-name/wi/winboat/package-lock.json.diff
@@ -0,0 +1,299 @@
+diff --git i/package-lock.json w/package-lock.json
+index 78e2f9c..6f25eef 100644
+--- i/package-lock.json
++++ w/package-lock.json
+@@ -1,12 +1,12 @@
+ {
+     "name": "winboat",
+-    "version": "0.8.5",
++    "version": "0.8.7",
+     "lockfileVersion": 3,
+     "requires": true,
+     "packages": {
+         "": {
+             "name": "winboat",
+-            "version": "0.8.5",
++            "version": "0.8.7",
+             "dependencies": {
+                 "@electron/remote": "^2.1.2",
+                 "@iconify/vue": "^4.3.0",
+@@ -599,6 +599,68 @@
+                 "node": ">= 10.0.0"
+             }
+         },
++        "node_modules/@electron/windows-sign": {
++            "version": "1.2.2",
++            "resolved": "https://registry.npmjs.org/@electron/windows-sign/-/windows-sign-1.2.2.tgz",
++            "integrity": "sha512-dfZeox66AvdPtb2lD8OsIIQh12Tp0GNCRUDfBHIKGpbmopZto2/A8nSpYYLoedPIHpqkeblZ/k8OV0Gy7PYuyQ==",
++            "dev": true,
++            "license": "BSD-2-Clause",
++            "optional": true,
++            "dependencies": {
++                "cross-dirname": "^0.1.0",
++                "debug": "^4.3.4",
++                "fs-extra": "^11.1.1",
++                "minimist": "^1.2.8",
++                "postject": "^1.0.0-alpha.6"
++            },
++            "bin": {
++                "electron-windows-sign": "bin/electron-windows-sign.js"
++            },
++            "engines": {
++                "node": ">=14.14"
++            }
++        },
++        "node_modules/@electron/windows-sign/node_modules/fs-extra": {
++            "version": "11.3.2",
++            "resolved": "https://registry.npmjs.org/fs-extra/-/fs-extra-11.3.2.tgz",
++            "integrity": "sha512-Xr9F6z6up6Ws+NjzMCZc6WXg2YFRlrLP9NQDO3VQrWrfiojdhS56TzueT88ze0uBdCTwEIhQ3ptnmKeWGFAe0A==",
++            "dev": true,
++            "license": "MIT",
++            "optional": true,
++            "dependencies": {
++                "graceful-fs": "^4.2.0",
++                "jsonfile": "^6.0.1",
++                "universalify": "^2.0.0"
++            },
++            "engines": {
++                "node": ">=14.14"
++            }
++        },
++        "node_modules/@electron/windows-sign/node_modules/jsonfile": {
++            "version": "6.2.0",
++            "resolved": "https://registry.npmjs.org/jsonfile/-/jsonfile-6.2.0.tgz",
++            "integrity": "sha512-FGuPw30AdOIUTRMC2OMRtQV+jkVj2cfPqSeWXv1NEAJ1qZ5zb1X6z1mFhbfOB/iy3ssJCD+3KuZ8r8C3uVFlAg==",
++            "dev": true,
++            "license": "MIT",
++            "optional": true,
++            "dependencies": {
++                "universalify": "^2.0.0"
++            },
++            "optionalDependencies": {
++                "graceful-fs": "^4.1.6"
++            }
++        },
++        "node_modules/@electron/windows-sign/node_modules/universalify": {
++            "version": "2.0.1",
++            "resolved": "https://registry.npmjs.org/universalify/-/universalify-2.0.1.tgz",
++            "integrity": "sha512-gptHNQghINnc/vTGIk0SOFGFNXw7JVrlRUtConJRlvaw6DuX0wO5Jeko9sWrMBhh+PsYAZ7oXAiOnf/UKogyiw==",
++            "dev": true,
++            "license": "MIT",
++            "optional": true,
++            "engines": {
++                "node": ">= 10.0.0"
++            }
++        },
+         "node_modules/@esbuild/aix-ppc64": {
+             "version": "0.25.10",
+             "resolved": "https://registry.npmjs.org/@esbuild/aix-ppc64/-/aix-ppc64-0.25.10.tgz",
+@@ -2211,6 +2273,7 @@
+             "resolved": "https://registry.npmjs.org/@svgdotjs/svg.js/-/svg.js-3.2.5.tgz",
+             "integrity": "sha512-/VNHWYhNu+BS7ktbYoVGrCmsXDh+chFMaONMwGNdIBcFHrWqk2jY8fNyr3DLdtQUIalvkPfM554ZSFa3dm3nxQ==",
+             "license": "MIT",
++            "peer": true,
+             "funding": {
+                 "type": "github",
+                 "url": "https://github.com/sponsors/Fuzzyma"
+@@ -2234,6 +2297,7 @@
+             "resolved": "https://registry.npmjs.org/@svgdotjs/svg.select.js/-/svg.select.js-4.0.3.tgz",
+             "integrity": "sha512-qkMgso1sd2hXKd1FZ1weO7ANq12sNmQJeGDjs46QwDVsxSRcHmvWKL2NDF7Yimpwf3sl5esOLkPqtV2bQ3v/Jg==",
+             "license": "MIT",
++            "peer": true,
+             "engines": {
+                 "node": ">= 14.18"
+             },
+@@ -2898,6 +2962,7 @@
+             "integrity": "sha512-j3fVLgvTo527anyYyJOGTYJbG+vnnQYvE0m5mmkc1TK+nxAppkCLMIL0aZ4dblVCNoGShhm+kzE4ZUykBoMg4g==",
+             "dev": true,
+             "license": "MIT",
++            "peer": true,
+             "dependencies": {
+                 "fast-deep-equal": "^3.1.1",
+                 "fast-json-stable-stringify": "^2.0.0",
+@@ -3023,6 +3088,7 @@
+             "resolved": "https://registry.npmjs.org/apexcharts/-/apexcharts-4.7.0.tgz",
+             "integrity": "sha512-iZSrrBGvVlL+nt2B1NpqfDuBZ9jX61X9I2+XV0hlYXHtTwhwLTHDKGXjNXAgFBDLuvSYCB/rq2nPWVPRv2DrGA==",
+             "license": "MIT",
++            "peer": true,
+             "dependencies": {
+                 "@svgdotjs/svg.draggable.js": "^3.0.4",
+                 "@svgdotjs/svg.filter.js": "^3.0.8",
+@@ -3384,6 +3450,7 @@
+                 }
+             ],
+             "license": "MIT",
++            "peer": true,
+             "dependencies": {
+                 "baseline-browser-mapping": "^2.8.3",
+                 "caniuse-lite": "^1.0.30001741",
+@@ -4135,6 +4202,14 @@
+                 "buffer": "^5.1.0"
+             }
+         },
++        "node_modules/cross-dirname": {
++            "version": "0.1.0",
++            "resolved": "https://registry.npmjs.org/cross-dirname/-/cross-dirname-0.1.0.tgz",
++            "integrity": "sha512-+R08/oI0nl3vfPcqftZRpytksBXDzOUveBq/NBVx0sUp1axwzPQrKinNx5yd5sxPu8j1wIy8AfnVQ+5eFdha6Q==",
++            "dev": true,
++            "license": "MIT",
++            "optional": true
++        },
+         "node_modules/cross-spawn": {
+             "version": "7.0.6",
+             "resolved": "https://registry.npmjs.org/cross-spawn/-/cross-spawn-7.0.6.tgz",
+@@ -4377,6 +4452,7 @@
+             "integrity": "sha512-59CAAjAhTaIMCN8y9kD573vDkxbs1uhDcrFLHSgutYdPcGOU35Rf95725snvzEOy4BFB7+eLJ8djCNPmGwG67w==",
+             "dev": true,
+             "license": "MIT",
++            "peer": true,
+             "dependencies": {
+                 "app-builder-lib": "26.0.12",
+                 "builder-util": "26.0.11",
+@@ -4554,6 +4630,7 @@
+             "integrity": "sha512-dnL+JvLraKZl7iusXTVTGYs10TKfzUi30uEDTqsmTm0guN9V2tbOjTzyIZbh9n3ygUjgEYyo+igAwMRXIi3IPw==",
+             "hasInstallScript": true,
+             "license": "MIT",
++            "peer": true,
+             "dependencies": {
+                 "@electron/get": "^2.0.0",
+                 "@types/node": "^22.7.7",
+@@ -4728,7 +4805,6 @@
+             "dev": true,
+             "hasInstallScript": true,
+             "license": "MIT",
+-            "peer": true,
+             "dependencies": {
+                 "@electron/asar": "^3.2.1",
+                 "debug": "^4.1.1",
+@@ -4749,7 +4825,6 @@
+             "integrity": "sha512-YJDaCJZEnBmcbw13fvdAM9AwNOJwOzrE4pqMqBq5nFiEqXUqHwlK4B+3pUw6JNvfSPtX05xFHtYy/1ni01eGCw==",
+             "dev": true,
+             "license": "MIT",
+-            "peer": true,
+             "dependencies": {
+                 "graceful-fs": "^4.1.2",
+                 "jsonfile": "^4.0.0",
+@@ -4781,16 +4856,6 @@
+             "dev": true,
+             "license": "MIT"
+         },
+-        "node_modules/encoding": {
+-            "version": "0.1.13",
+-            "resolved": "https://registry.npmjs.org/encoding/-/encoding-0.1.13.tgz",
+-            "integrity": "sha512-ETBauow1T35Y/WZMkio9jiM0Z5xjHHmJ4XmjZOq1l/dXz3lr2sRn87nJy20RupqSh1F2m3HHPSp8ShIPQJrJ3A==",
+-            "license": "MIT",
+-            "optional": true,
+-            "dependencies": {
+-                "iconv-lite": "^0.6.2"
+-            }
+-        },
+         "node_modules/end-of-stream": {
+             "version": "1.4.5",
+             "resolved": "https://registry.npmjs.org/end-of-stream/-/end-of-stream-1.4.5.tgz",
+@@ -7198,6 +7263,7 @@
+                 }
+             ],
+             "license": "MIT",
++            "peer": true,
+             "dependencies": {
+                 "nanoid": "^3.3.11",
+                 "picocolors": "^1.1.1",
+@@ -7334,6 +7400,34 @@
+             "dev": true,
+             "license": "MIT"
+         },
++        "node_modules/postject": {
++            "version": "1.0.0-alpha.6",
++            "resolved": "https://registry.npmjs.org/postject/-/postject-1.0.0-alpha.6.tgz",
++            "integrity": "sha512-b9Eb8h2eVqNE8edvKdwqkrY6O7kAwmI8kcnBv1NScolYJbo59XUF0noFq+lxbC1yN20bmC0WBEbDC5H/7ASb0A==",
++            "dev": true,
++            "license": "MIT",
++            "optional": true,
++            "dependencies": {
++                "commander": "^9.4.0"
++            },
++            "bin": {
++                "postject": "dist/cli.js"
++            },
++            "engines": {
++                "node": ">=14.0.0"
++            }
++        },
++        "node_modules/postject/node_modules/commander": {
++            "version": "9.5.0",
++            "resolved": "https://registry.npmjs.org/commander/-/commander-9.5.0.tgz",
++            "integrity": "sha512-KRs7WVDKg86PWiuAqhDrAQnTXZKraVcCc6vFdL14qrZ/DcWwuRo7VoiYXalXO7S5GKpqYiVEwCbgFDfxNHKJBQ==",
++            "dev": true,
++            "license": "MIT",
++            "optional": true,
++            "engines": {
++                "node": "^12.20.0 || >=14"
++            }
++        },
+         "node_modules/proc-log": {
+             "version": "2.0.1",
+             "resolved": "https://registry.npmjs.org/proc-log/-/proc-log-2.0.1.tgz",
+@@ -8432,7 +8526,6 @@
+             "integrity": "sha512-yYrrsWnrXMcdsnu/7YMYAofM1ktpL5By7vZhf15CrXijWWrEYZks5AXBudalfSWJLlnen/QUJUB5aoB0kqZUGA==",
+             "dev": true,
+             "license": "MIT",
+-            "peer": true,
+             "dependencies": {
+                 "mkdirp": "^0.5.1",
+                 "rimraf": "~2.6.2"
+@@ -8496,7 +8589,6 @@
+             "integrity": "sha512-FP+p8RB8OWpF3YZBCrP5gtADmtXApB5AMLn+vdyA+PyxCjrCs00mjyUozssO33cwDeT3wNGdLxJ5M//YqtHAJw==",
+             "dev": true,
+             "license": "MIT",
+-            "peer": true,
+             "dependencies": {
+                 "minimist": "^1.2.6"
+             },
+@@ -8511,7 +8603,6 @@
+             "deprecated": "Rimraf versions prior to v4 are no longer supported",
+             "dev": true,
+             "license": "ISC",
+-            "peer": true,
+             "dependencies": {
+                 "glob": "^7.1.3"
+             },
+@@ -8616,6 +8707,7 @@
+             "integrity": "sha512-5gTmgEY/sqK6gFXLIsQNH19lWb4ebPDLA4SdLP7dsWkIXHWlG66oPuVvXSGFPppYZz8ZDZq0dYYrbHfBCVUb1Q==",
+             "devOptional": true,
+             "license": "MIT",
++            "peer": true,
+             "engines": {
+                 "node": ">=12"
+             },
+@@ -8732,6 +8824,7 @@
+             "integrity": "sha512-hjcS1mhfuyi4WW8IWtjP7brDrG2cuDZukyrYrSauoXGNgx0S7zceP07adYkJycEr56BOUTNPzbInooiN3fn1qw==",
+             "devOptional": true,
+             "license": "Apache-2.0",
++            "peer": true,
+             "bin": {
+                 "tsc": "bin/tsc",
+                 "tsserver": "bin/tsserver"
+@@ -9051,6 +9144,7 @@
+             "integrity": "sha512-0msEVHJEScQbhkbVTb/4iHZdJ6SXp/AvxL2sjwYQFfBqleHtnCqv1J3sa9zbWz/6kW1m9Tfzn92vW+kZ1WV6QA==",
+             "dev": true,
+             "license": "MIT",
++            "peer": true,
+             "dependencies": {
+                 "esbuild": "^0.25.0",
+                 "fdir": "^6.4.4",
+@@ -9144,6 +9238,7 @@
+             "integrity": "sha512-5gTmgEY/sqK6gFXLIsQNH19lWb4ebPDLA4SdLP7dsWkIXHWlG66oPuVvXSGFPppYZz8ZDZq0dYYrbHfBCVUb1Q==",
+             "dev": true,
+             "license": "MIT",
++            "peer": true,
+             "engines": {
+                 "node": ">=12"
+             },
+@@ -9163,6 +9258,7 @@
+             "resolved": "https://registry.npmjs.org/vue/-/vue-3.5.22.tgz",
+             "integrity": "sha512-toaZjQ3a/G/mYaLSbV+QsQhIdMo9x5rrqIpYRObsJ6T/J+RyCSFwN2LHNVH9v8uIcljDNa3QzPVdv3Y6b9hAJQ==",
+             "license": "MIT",
++            "peer": true,
+             "dependencies": {
+                 "@vue/compiler-dom": "3.5.22",
+                 "@vue/compiler-sfc": "3.5.22",
```

It seems to be an npm upstream issue: https://github.com/npm/cli/issues/6787
