From: "Andrew Fontaine" <andrew@afontaine.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gitlab-duo: 8.57.1 -> 8.67.0
Date: Mon, 23 Feb 2026 18:26:51 +0000
Message-ID: <493402.patch.0ffc03b2d401@nixpkgs.nixlore.dev>
In-Reply-To: <493402@nixpkgs.nixlore.dev>
References: <493402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493402/commits/0ffc03b2d401362a641879c008008280e92e2627
X-GitHub-Login: afontaine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog at
https://gitlab.com/gitlab-org/editor-extensions/gitlab-lsp/-/blob/bec247d4ff97f036c0a311e22dcb3da6914f4245/CHANGELOG.md

Also correct the update script, harden the post patch phase.
---
 .../gi/gitlab-duo/missing-hashes.patch        | 1369 ++++++++---------
 pkgs/by-name/gi/gitlab-duo/package.nix        |   13 +-
 pkgs/by-name/gi/gitlab-duo/update.sh          |    2 +-
 3 files changed, 635 insertions(+), 749 deletions(-)

diff --git a/pkgs/by-name/gi/gitlab-duo/missing-hashes.patch b/pkgs/by-name/gi/gitlab-duo/missing-hashes.patch
index 6839a3c6214f..91e8dfa0cf9a 100644
--- a/pkgs/by-name/gi/gitlab-duo/missing-hashes.patch
+++ b/pkgs/by-name/gi/gitlab-duo/missing-hashes.patch
@@ -1,8 +1,8 @@
-diff --git a/package-lock.json b/package-lock.json
-index 775acd4..3fbc2c9 100644
---- a/package-lock.json
-+++ b/package-lock.json
-@@ -147,6 +147,7 @@
+diff --git c/package-lock.json i/package-lock.json
+index 5607a09..44ec9a4 100644
+--- c/package-lock.json
++++ i/package-lock.json
+@@ -146,6 +146,7 @@
          "eslint-formatter-gitlab": "^6.0.1",
          "eslint-plugin-import": "^2.32.0",
          "execa": "^9.3.1",
@@ -10,7 +10,7 @@ index 775acd4..3fbc2c9 100644
          "fs-extra": "^11.3.2",
          "http-server": "^14.1.1",
          "ink": "^6.5.1",
-@@ -220,7 +221,9 @@
+@@ -219,7 +220,9 @@
        "license": "MIT",
        "engines": {
          "node": ">=0.10.0"
@@ -21,7 +21,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/@adobe/css-tools": {
        "version": "4.4.4",
-@@ -525,18 +528,24 @@
+@@ -524,18 +527,24 @@
        "license": "ISC",
        "dependencies": {
          "yallist": "^3.0.2"
@@ -49,7 +49,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/@babel/helper-create-class-features-plugin": {
        "version": "7.27.1",
-@@ -564,7 +573,9 @@
+@@ -563,7 +572,9 @@
        "license": "ISC",
        "bin": {
          "semver": "bin/semver.js"
@@ -60,7 +60,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/@babel/helper-create-regexp-features-plugin": {
        "version": "7.27.1",
-@@ -588,7 +599,9 @@
+@@ -587,7 +598,9 @@
        "license": "ISC",
        "bin": {
          "semver": "bin/semver.js"
@@ -71,7 +71,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/@babel/helper-define-polyfill-provider": {
        "version": "0.6.3",
-@@ -900,7 +913,9 @@
+@@ -899,7 +912,9 @@
        },
        "peerDependencies": {
          "@babel/core": "^7.0.0-0"
@@ -82,7 +82,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/@babel/plugin-syntax-async-generators": {
        "version": "7.8.4",
-@@ -911,7 +926,9 @@
+@@ -910,7 +925,9 @@
        },
        "peerDependencies": {
          "@babel/core": "^7.0.0-0"
@@ -93,7 +93,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/@babel/plugin-syntax-bigint": {
        "version": "7.8.3",
-@@ -922,7 +939,9 @@
+@@ -921,7 +938,9 @@
        },
        "peerDependencies": {
          "@babel/core": "^7.0.0-0"
@@ -104,7 +104,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/@babel/plugin-syntax-class-properties": {
        "version": "7.12.13",
-@@ -933,7 +952,9 @@
+@@ -932,7 +951,9 @@
        },
        "peerDependencies": {
          "@babel/core": "^7.0.0-0"
@@ -115,7 +115,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/@babel/plugin-syntax-decorators": {
        "version": "7.27.1",
-@@ -990,7 +1011,9 @@
+@@ -989,7 +1010,9 @@
        },
        "peerDependencies": {
          "@babel/core": "^7.0.0-0"
@@ -126,7 +126,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/@babel/plugin-syntax-json-strings": {
        "version": "7.8.3",
-@@ -1001,7 +1024,9 @@
+@@ -1000,7 +1023,9 @@
        },
        "peerDependencies": {
          "@babel/core": "^7.0.0-0"
@@ -137,7 +137,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/@babel/plugin-syntax-jsx": {
        "version": "7.27.1",
-@@ -1028,7 +1053,9 @@
+@@ -1027,7 +1052,9 @@
        },
        "peerDependencies": {
          "@babel/core": "^7.0.0-0"
@@ -148,7 +148,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/@babel/plugin-syntax-nullish-coalescing-operator": {
        "version": "7.8.3",
-@@ -1039,7 +1066,9 @@
+@@ -1038,7 +1065,9 @@
        },
        "peerDependencies": {
          "@babel/core": "^7.0.0-0"
@@ -159,7 +159,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/@babel/plugin-syntax-numeric-separator": {
        "version": "7.10.4",
-@@ -1050,7 +1079,9 @@
+@@ -1049,7 +1078,9 @@
        },
        "peerDependencies": {
          "@babel/core": "^7.0.0-0"
@@ -170,7 +170,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/@babel/plugin-syntax-object-rest-spread": {
        "version": "7.8.3",
-@@ -1061,7 +1092,9 @@
+@@ -1060,7 +1091,9 @@
        },
        "peerDependencies": {
          "@babel/core": "^7.0.0-0"
@@ -181,7 +181,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/@babel/plugin-syntax-optional-catch-binding": {
        "version": "7.8.3",
-@@ -1072,7 +1105,9 @@
+@@ -1071,7 +1104,9 @@
        },
        "peerDependencies": {
          "@babel/core": "^7.0.0-0"
@@ -192,7 +192,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/@babel/plugin-syntax-optional-chaining": {
        "version": "7.8.3",
-@@ -1083,7 +1118,9 @@
+@@ -1082,7 +1117,9 @@
        },
        "peerDependencies": {
          "@babel/core": "^7.0.0-0"
@@ -203,7 +203,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/@babel/plugin-syntax-top-level-await": {
        "version": "7.14.5",
-@@ -1097,7 +1134,9 @@
+@@ -1096,7 +1133,9 @@
        },
        "peerDependencies": {
          "@babel/core": "^7.0.0-0"
@@ -214,7 +214,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/@babel/plugin-syntax-typescript": {
        "version": "7.27.1",
-@@ -1127,7 +1166,9 @@
+@@ -1126,7 +1165,9 @@
        },
        "peerDependencies": {
          "@babel/core": "^7.0.0"
@@ -225,7 +225,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/@babel/plugin-transform-arrow-functions": {
        "version": "7.27.1",
-@@ -1265,7 +1306,9 @@
+@@ -1264,7 +1305,9 @@
        "license": "MIT",
        "engines": {
          "node": ">=4"
@@ -236,7 +236,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/@babel/plugin-transform-computed-properties": {
        "version": "7.27.1",
-@@ -4155,7 +4198,9 @@
+@@ -4152,7 +4195,9 @@
        "funding": {
          "type": "github",
          "url": "https://github.com/sponsors/nzakas"
@@ -247,7 +247,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/@humanwhocodes/object-schema": {
        "version": "2.0.3",
-@@ -4446,7 +4491,9 @@
+@@ -4443,7 +4488,9 @@
        },
        "engines": {
          "node": ">=8"
@@ -258,7 +258,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/@istanbuljs/load-nyc-config/node_modules/argparse": {
        "version": "1.0.10",
-@@ -4454,7 +4501,9 @@
+@@ -4451,7 +4498,9 @@
        "license": "MIT",
        "dependencies": {
          "sprintf-js": "~1.0.2"
@@ -269,7 +269,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/@istanbuljs/load-nyc-config/node_modules/camelcase": {
        "version": "5.3.1",
-@@ -4462,7 +4511,9 @@
+@@ -4459,7 +4508,9 @@
        "license": "MIT",
        "engines": {
          "node": ">=6"
@@ -280,7 +280,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/@istanbuljs/load-nyc-config/node_modules/find-up": {
        "version": "4.1.0",
-@@ -4474,7 +4525,9 @@
+@@ -4471,7 +4522,9 @@
        },
        "engines": {
          "node": ">=8"
@@ -291,7 +291,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/@istanbuljs/load-nyc-config/node_modules/js-yaml": {
        "version": "3.14.1",
-@@ -4486,7 +4539,9 @@
+@@ -4483,7 +4536,9 @@
        },
        "bin": {
          "js-yaml": "bin/js-yaml.js"
@@ -302,7 +302,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/@istanbuljs/load-nyc-config/node_modules/locate-path": {
        "version": "5.0.0",
-@@ -4497,7 +4552,9 @@
+@@ -4494,7 +4549,9 @@
        },
        "engines": {
          "node": ">=8"
@@ -313,7 +313,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/@istanbuljs/load-nyc-config/node_modules/p-limit": {
        "version": "2.3.0",
-@@ -4511,7 +4568,9 @@
+@@ -4508,7 +4565,9 @@
        },
        "funding": {
          "url": "https://github.com/sponsors/sindresorhus"
@@ -324,7 +324,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/@istanbuljs/load-nyc-config/node_modules/p-locate": {
        "version": "4.1.0",
-@@ -4522,7 +4581,9 @@
+@@ -4519,7 +4578,9 @@
        },
        "engines": {
          "node": ">=8"
@@ -335,7 +335,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/@istanbuljs/load-nyc-config/node_modules/resolve-from": {
        "version": "5.0.0",
-@@ -4530,7 +4591,9 @@
+@@ -4527,7 +4588,9 @@
        "license": "MIT",
        "engines": {
          "node": ">=8"
@@ -346,7 +346,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/@istanbuljs/schema": {
        "version": "0.1.3",
-@@ -4538,7 +4601,9 @@
+@@ -4535,7 +4598,9 @@
        "license": "MIT",
        "engines": {
          "node": ">=8"
@@ -357,7 +357,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/@jest/console": {
        "version": "29.7.0",
-@@ -4945,7 +5010,9 @@
+@@ -4942,7 +5007,9 @@
        "license": "MIT",
        "engines": {
          "node": ">=6.0.0"
@@ -368,7 +368,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/@jridgewell/sourcemap-codec": {
        "version": "1.5.5",
-@@ -5255,14 +5322,18 @@
+@@ -5258,14 +5325,18 @@
        },
        "engines": {
          "node": ">= 8"
@@ -389,7 +389,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/@nodelib/fs.walk": {
        "version": "1.2.8",
-@@ -5273,7 +5344,9 @@
+@@ -5276,7 +5347,9 @@
        },
        "engines": {
          "node": ">= 8"
@@ -400,7 +400,72 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/@octokit/auth-token": {
        "version": "5.1.1",
-@@ -8121,7 +8194,9 @@
+@@ -8232,7 +8305,9 @@
+       "dependencies": {
+         "@emnapi/wasi-threads": "1.1.0",
+         "tslib": "^2.4.0"
+-      }
++      },
++      "resolved": "https://registry.npmjs.org/@emnapi/core/-/core-1.7.1.tgz",
++      "integrity": "sha512-o1uhUASyo921r2XtHYOHy7gdkGLge8ghBEQHMWmyJFoXlpU58kIrhhN3w26lpQb6dspetweapMn2CSNwQ8I4wg=="
+     },
+     "node_modules/@tailwindcss/oxide-wasm32-wasi/node_modules/@emnapi/runtime": {
+       "version": "1.7.1",
+@@ -8242,7 +8317,9 @@
+       "optional": true,
+       "dependencies": {
+         "tslib": "^2.4.0"
+-      }
++      },
++      "resolved": "https://registry.npmjs.org/@emnapi/runtime/-/runtime-1.7.1.tgz",
++      "integrity": "sha512-PVtJr5CmLwYAU9PZDMITZoR5iAOShYREoR45EyyLrbntV50mdePTgUn4AmOw90Ifcj+x2kRjdzr1HP3RrNiHGA=="
+     },
+     "node_modules/@tailwindcss/oxide-wasm32-wasi/node_modules/@emnapi/wasi-threads": {
+       "version": "1.1.0",
+@@ -8252,7 +8329,9 @@
+       "optional": true,
+       "dependencies": {
+         "tslib": "^2.4.0"
+-      }
++      },
++      "resolved": "https://registry.npmjs.org/@emnapi/wasi-threads/-/wasi-threads-1.1.0.tgz",
++      "integrity": "sha512-WI0DdZ8xFSbgMjR1sFsKABJ/C5OnRrjT06JXbZKexJGrDuPTzZdDYfFlsgcCXCyf+suG5QU2e/y1Wo2V/OapLQ=="
+     },
+     "node_modules/@tailwindcss/oxide-wasm32-wasi/node_modules/@napi-rs/wasm-runtime": {
+       "version": "1.1.0",
+@@ -8264,7 +8343,9 @@
+         "@emnapi/core": "^1.7.1",
+         "@emnapi/runtime": "^1.7.1",
+         "@tybys/wasm-util": "^0.10.1"
+-      }
++      },
++      "resolved": "https://registry.npmjs.org/@napi-rs/wasm-runtime/-/wasm-runtime-1.1.0.tgz",
++      "integrity": "sha512-Fq6DJW+Bb5jaWE69/qOE0D1TUN9+6uWhCeZpdnSBk14pjLcCWR7Q8n49PTSPHazM37JqrsdpEthXy2xn6jWWiA=="
+     },
+     "node_modules/@tailwindcss/oxide-wasm32-wasi/node_modules/@tybys/wasm-util": {
+       "version": "0.10.1",
+@@ -8274,14 +8355,18 @@
+       "optional": true,
+       "dependencies": {
+         "tslib": "^2.4.0"
+-      }
++      },
++      "resolved": "https://registry.npmjs.org/@tybys/wasm-util/-/wasm-util-0.10.1.tgz",
++      "integrity": "sha512-9tTaPJLSiejZKx+Bmog4uSubteqTvFrVrURwkmHixBo0G4seD0zUxp98E1DzUBJxLQ3NPwXrGKDiVjwx/DpPsg=="
+     },
+     "node_modules/@tailwindcss/oxide-wasm32-wasi/node_modules/tslib": {
+       "version": "2.8.1",
+       "dev": true,
+       "inBundle": true,
+       "license": "0BSD",
+-      "optional": true
++      "optional": true,
++      "resolved": "https://registry.npmjs.org/tslib/-/tslib-2.8.1.tgz",
++      "integrity": "sha512-oJFu94HQb+KVduSUQL7wnpmqnfmLsOA/nAh6b6EH0wCEoK0/mPeXU6c3wKDV83MkOuHPRHtSXKKU99IBazS/2w=="
+     },
+     "node_modules/@tailwindcss/oxide-win32-arm64-msvc": {
+       "version": "4.1.18",
+@@ -8455,7 +8540,9 @@
      },
      "node_modules/@tootallnate/quickjs-emscripten": {
        "version": "0.23.0",
@@ -411,7 +476,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/@ts-stack/markdown": {
        "version": "1.5.0",
-@@ -8340,7 +8415,9 @@
+@@ -8674,7 +8761,9 @@
      "node_modules/@types/istanbul-lib-coverage": {
        "version": "2.0.4",
        "dev": true,
@@ -422,7 +487,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/@types/istanbul-lib-report": {
        "version": "3.0.0",
-@@ -8348,7 +8425,9 @@
+@@ -8682,7 +8771,9 @@
        "license": "MIT",
        "dependencies": {
          "@types/istanbul-lib-coverage": "*"
@@ -433,7 +498,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/@types/istanbul-reports": {
        "version": "3.0.1",
-@@ -8356,7 +8435,9 @@
+@@ -8690,7 +8781,9 @@
        "license": "MIT",
        "dependencies": {
          "@types/istanbul-lib-report": "*"
@@ -444,7 +509,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/@types/jest": {
        "version": "29.5.14",
-@@ -8552,7 +8633,9 @@
+@@ -8893,7 +8986,9 @@
      "node_modules/@types/stack-utils": {
        "version": "2.0.1",
        "dev": true,
@@ -455,7 +520,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/@types/statuses": {
        "version": "2.0.6",
-@@ -8638,7 +8721,9 @@
+@@ -8979,7 +9074,9 @@
      "node_modules/@types/yargs-parser": {
        "version": "21.0.0",
        "dev": true,
@@ -466,7 +531,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/@types/yauzl": {
        "version": "2.10.3",
-@@ -9886,7 +9971,9 @@
+@@ -10071,7 +10168,9 @@
      "node_modules/add-stream": {
        "version": "1.0.0",
        "dev": true,
@@ -477,7 +542,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/agent-base": {
        "version": "6.0.2",
-@@ -9896,7 +9983,9 @@
+@@ -10081,7 +10180,9 @@
        },
        "engines": {
          "node": ">= 6.0.0"
@@ -488,7 +553,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/aggregate-error": {
        "version": "3.1.0",
-@@ -9936,7 +10025,9 @@
+@@ -10121,7 +10222,9 @@
          "ajv": {
            "optional": true
          }
@@ -499,7 +564,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/ajv-formats": {
        "version": "3.0.1",
-@@ -10031,7 +10122,9 @@
+@@ -10216,7 +10319,9 @@
        },
        "funding": {
          "url": "https://github.com/sponsors/sindresorhus"
@@ -510,7 +575,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/ansi-escapes/node_modules/type-fest": {
        "version": "0.21.3",
-@@ -10042,14 +10135,18 @@
+@@ -10227,14 +10332,18 @@
        },
        "funding": {
          "url": "https://github.com/sponsors/sindresorhus"
@@ -531,7 +596,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/ansi-styles": {
        "version": "4.3.0",
-@@ -10062,7 +10159,9 @@
+@@ -10247,7 +10356,9 @@
        },
        "funding": {
          "url": "https://github.com/chalk/ansi-styles?sponsor=1"
@@ -542,7 +607,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/ansis": {
        "version": "4.1.0",
-@@ -10088,7 +10187,9 @@
+@@ -10273,7 +10384,9 @@
        },
        "engines": {
          "node": ">= 8"
@@ -553,7 +618,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/anymatch/node_modules/picomatch": {
        "version": "2.3.1",
-@@ -10845,7 +10946,9 @@
+@@ -11040,7 +11153,9 @@
        },
        "engines": {
          "node": ">=8"
@@ -564,7 +629,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/babel-plugin-jest-hoist": {
        "version": "29.6.3",
-@@ -10936,7 +11039,9 @@
+@@ -11131,7 +11246,9 @@
        },
        "peerDependencies": {
          "@babel/core": "^7.0.0"
@@ -575,7 +640,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/babel-preset-jest": {
        "version": "29.6.3",
-@@ -11129,7 +11234,9 @@
+@@ -11324,7 +11441,9 @@
      },
      "node_modules/balanced-match": {
        "version": "1.0.2",
@@ -586,7 +651,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/bare-events": {
        "version": "2.6.1",
-@@ -11275,7 +11382,9 @@
+@@ -11470,7 +11589,9 @@
        "license": "MIT",
        "engines": {
          "node": ">=10.0.0"
@@ -597,7 +662,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/before-after-hook": {
        "version": "3.0.2",
-@@ -11850,7 +11959,9 @@
+@@ -12045,7 +12166,9 @@
        "license": "MIT",
        "engines": {
          "node": ">=6"
@@ -608,7 +673,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/camelcase": {
        "version": "6.3.0",
-@@ -12080,7 +12191,9 @@
+@@ -12275,7 +12398,9 @@
        "license": "MIT",
        "engines": {
          "node": ">=8"
@@ -619,7 +684,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/cjs-module-lexer": {
        "version": "1.2.3",
-@@ -12342,7 +12455,9 @@
+@@ -12537,7 +12662,9 @@
        },
        "engines": {
          "node": ">=12"
@@ -630,7 +695,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/clone": {
        "version": "2.1.2",
-@@ -12431,7 +12546,9 @@
+@@ -12626,7 +12753,9 @@
        },
        "engines": {
          "node": ">=7.0.0"
@@ -641,7 +706,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/color-interpolate": {
        "version": "2.0.0",
-@@ -12445,7 +12562,9 @@
+@@ -12640,7 +12769,9 @@
      },
      "node_modules/color-name": {
        "version": "1.1.4",
@@ -652,7 +717,24 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/color-parse": {
        "version": "2.0.2",
-@@ -12609,7 +12728,9 @@
+@@ -12681,13 +12812,13 @@
+     },
+     "node_modules/commander": {
+       "version": "14.0.2",
+-      "resolved": "https://registry.npmjs.org/commander/-/commander-14.0.2.tgz",
+-      "integrity": "sha512-TywoWNNRbhoD0BXs1P3ZEScW8W5iKrnbithIl0YH+uCmBd0QpPOA8yc82DS3BIE5Ma6FnBVUsJ7wVUDz4dvOWQ==",
+       "dev": true,
+       "license": "MIT",
+       "engines": {
+         "node": ">=20"
+-      }
++      },
++      "resolved": "https://registry.npmjs.org/commander/-/commander-14.0.2.tgz",
++      "integrity": "sha512-TywoWNNRbhoD0BXs1P3ZEScW8W5iKrnbithIl0YH+uCmBd0QpPOA8yc82DS3BIE5Ma6FnBVUsJ7wVUDz4dvOWQ=="
+     },
+     "node_modules/compare-func": {
+       "version": "2.0.0",
+@@ -12804,7 +12935,9 @@
        "dependencies": {
          "ini": "^1.3.4",
          "proto-list": "~1.2.1"
@@ -663,7 +745,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/config-chain/node_modules/ini": {
        "version": "1.3.8",
-@@ -12973,7 +13094,9 @@
+@@ -13168,7 +13301,9 @@
      },
      "node_modules/convert-source-map": {
        "version": "2.0.0",
@@ -674,7 +756,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/convert-to-spaces": {
        "version": "2.0.1",
-@@ -13041,7 +13164,9 @@
+@@ -13236,7 +13371,9 @@
      "node_modules/core-util-is": {
        "version": "1.0.3",
        "dev": true,
@@ -685,7 +767,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/cors": {
        "version": "2.8.5",
-@@ -13421,7 +13546,9 @@
+@@ -13616,7 +13753,9 @@
        "license": "MIT",
        "engines": {
          "node": ">= 14"
@@ -696,7 +778,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/data-urls": {
        "version": "3.0.2",
-@@ -13633,7 +13760,9 @@
+@@ -13828,7 +13967,9 @@
        },
        "funding": {
          "url": "https://github.com/sponsors/sindresorhus"
@@ -707,7 +789,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/dedent": {
        "version": "1.6.0",
-@@ -13666,12 +13795,16 @@
+@@ -13861,12 +14002,16 @@
        "license": "MIT",
        "engines": {
          "node": ">=4.0.0"
@@ -726,7 +808,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/deepmerge": {
        "version": "4.3.1",
-@@ -13996,7 +14129,9 @@
+@@ -14191,7 +14336,9 @@
        },
        "engines": {
          "node": ">=8"
@@ -737,7 +819,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/dlv": {
        "version": "1.1.3",
-@@ -14342,7 +14477,9 @@
+@@ -14537,7 +14684,9 @@
      },
      "node_modules/emoji-regex": {
        "version": "8.0.0",
@@ -748,7 +830,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/emojilib": {
        "version": "2.4.0",
-@@ -14627,7 +14764,9 @@
+@@ -14822,7 +14971,9 @@
        "license": "MIT",
        "dependencies": {
          "is-arrayish": "^0.2.1"
@@ -759,341 +841,167 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/error-stack-parser-es": {
        "version": "1.0.5",
-@@ -14851,6 +14990,246 @@
-         "@esbuild/win32-x64": "0.25.9"
+@@ -15058,7 +15209,6 @@
+       "os": [
+         "android"
+       ],
+-      "peer": true,
+       "engines": {
+         "node": ">=12"
        }
-     },
-+    "node_modules/esbuild-android-64": {
-+      "version": "0.15.18",
-+      "resolved": "https://registry.npmjs.org/esbuild-android-64/-/esbuild-android-64-0.15.18.tgz",
-+      "integrity": "sha512-wnpt3OXRhcjfIDSZu9bnzT4/TNTDsOUvip0foZOUBG7QbSt//w3QV4FInVJxNhKc/ErhUxc5z4QjHtMi7/TbgA==",
-+      "cpu": [
-+        "x64"
-+      ],
-+      "license": "MIT",
-+      "optional": true,
-+      "os": [
-+        "android"
-+      ],
-+      "engines": {
-+        "node": ">=12"
-+      }
-+    },
-+    "node_modules/esbuild-android-arm64": {
-+      "version": "0.15.18",
-+      "resolved": "https://registry.npmjs.org/esbuild-android-arm64/-/esbuild-android-arm64-0.15.18.tgz",
-+      "integrity": "sha512-G4xu89B8FCzav9XU8EjsXacCKSG2FT7wW9J6hOc18soEHJdtWu03L3TQDGf0geNxfLTtxENKBzMSq9LlbjS8OQ==",
-+      "cpu": [
-+        "arm64"
-+      ],
-+      "license": "MIT",
-+      "optional": true,
-+      "os": [
-+        "android"
-+      ],
-+      "engines": {
-+        "node": ">=12"
-+      }
-+    },
-+    "node_modules/esbuild-darwin-64": {
-+      "version": "0.15.18",
-+      "resolved": "https://registry.npmjs.org/esbuild-darwin-64/-/esbuild-darwin-64-0.15.18.tgz",
-+      "integrity": "sha512-2WAvs95uPnVJPuYKP0Eqx+Dl/jaYseZEUUT1sjg97TJa4oBtbAKnPnl3b5M9l51/nbx7+QAEtuummJZW0sBEmg==",
-+      "cpu": [
-+        "x64"
-+      ],
-+      "license": "MIT",
-+      "optional": true,
-+      "os": [
-+        "darwin"
-+      ],
-+      "engines": {
-+        "node": ">=12"
-+      }
-+    },
-+    "node_modules/esbuild-darwin-arm64": {
-+      "version": "0.15.18",
-+      "resolved": "https://registry.npmjs.org/esbuild-darwin-arm64/-/esbuild-darwin-arm64-0.15.18.tgz",
-+      "integrity": "sha512-tKPSxcTJ5OmNb1btVikATJ8NftlyNlc8BVNtyT/UAr62JFOhwHlnoPrhYWz09akBLHI9nElFVfWSTSRsrZiDUA==",
-+      "cpu": [
-+        "arm64"
-+      ],
-+      "license": "MIT",
-+      "optional": true,
-+      "os": [
-+        "darwin"
-+      ],
-+      "engines": {
-+        "node": ">=12"
-+      }
-+    },
-+    "node_modules/esbuild-freebsd-64": {
-+      "version": "0.15.18",
-+      "resolved": "https://registry.npmjs.org/esbuild-freebsd-64/-/esbuild-freebsd-64-0.15.18.tgz",
-+      "integrity": "sha512-TT3uBUxkteAjR1QbsmvSsjpKjOX6UkCstr8nMr+q7zi3NuZ1oIpa8U41Y8I8dJH2fJgdC3Dj3CXO5biLQpfdZA==",
-+      "cpu": [
-+        "x64"
-+      ],
-+      "license": "MIT",
-+      "optional": true,
-+      "os": [
-+        "freebsd"
-+      ],
-+      "engines": {
-+        "node": ">=12"
-+      }
-+    },
-+    "node_modules/esbuild-freebsd-arm64": {
-+      "version": "0.15.18",
-+      "resolved": "https://registry.npmjs.org/esbuild-freebsd-arm64/-/esbuild-freebsd-arm64-0.15.18.tgz",
-+      "integrity": "sha512-R/oVr+X3Tkh+S0+tL41wRMbdWtpWB8hEAMsOXDumSSa6qJR89U0S/PpLXrGF7Wk/JykfpWNokERUpCeHDl47wA==",
-+      "cpu": [
-+        "arm64"
-+      ],
-+      "license": "MIT",
-+      "optional": true,
-+      "os": [
-+        "freebsd"
-+      ],
-+      "engines": {
-+        "node": ">=12"
-+      }
-+    },
-+    "node_modules/esbuild-linux-32": {
-+      "version": "0.15.18",
-+      "resolved": "https://registry.npmjs.org/esbuild-linux-32/-/esbuild-linux-32-0.15.18.tgz",
-+      "integrity": "sha512-lphF3HiCSYtaa9p1DtXndiQEeQDKPl9eN/XNoBf2amEghugNuqXNZA/ZovthNE2aa4EN43WroO0B85xVSjYkbg==",
-+      "cpu": [
-+        "ia32"
-+      ],
-+      "license": "MIT",
-+      "optional": true,
-+      "os": [
-+        "linux"
-+      ],
-+      "engines": {
-+        "node": ">=12"
-+      }
-+    },
-+    "node_modules/esbuild-linux-64": {
-+      "version": "0.15.18",
-+      "resolved": "https://registry.npmjs.org/esbuild-linux-64/-/esbuild-linux-64-0.15.18.tgz",
-+      "integrity": "sha512-hNSeP97IviD7oxLKFuii5sDPJ+QHeiFTFLoLm7NZQligur8poNOWGIgpQ7Qf8Balb69hptMZzyOBIPtY09GZYw==",
-+      "cpu": [
-+        "x64"
-+      ],
-+      "license": "MIT",
-+      "optional": true,
-+      "os": [
-+        "linux"
-+      ],
-+      "engines": {
-+        "node": ">=12"
-+      }
-+    },
-+    "node_modules/esbuild-linux-arm": {
-+      "version": "0.15.18",
-+      "resolved": "https://registry.npmjs.org/esbuild-linux-arm/-/esbuild-linux-arm-0.15.18.tgz",
-+      "integrity": "sha512-UH779gstRblS4aoS2qpMl3wjg7U0j+ygu3GjIeTonCcN79ZvpPee12Qun3vcdxX+37O5LFxz39XeW2I9bybMVA==",
-+      "cpu": [
-+        "arm"
-+      ],
-+      "license": "MIT",
-+      "optional": true,
-+      "os": [
-+        "linux"
-+      ],
-+      "engines": {
-+        "node": ">=12"
-+      }
-+    },
-+    "node_modules/esbuild-linux-arm64": {
-+      "version": "0.15.18",
-+      "resolved": "https://registry.npmjs.org/esbuild-linux-arm64/-/esbuild-linux-arm64-0.15.18.tgz",
-+      "integrity": "sha512-54qr8kg/6ilcxd+0V3h9rjT4qmjc0CccMVWrjOEM/pEcUzt8X62HfBSeZfT2ECpM7104mk4yfQXkosY8Quptug==",
-+      "cpu": [
-+        "arm64"
-+      ],
-+      "license": "MIT",
-+      "optional": true,
-+      "os": [
-+        "linux"
-+      ],
-+      "engines": {
-+        "node": ">=12"
-+      }
-+    },
-+    "node_modules/esbuild-linux-mips64le": {
-+      "version": "0.15.18",
-+      "resolved": "https://registry.npmjs.org/esbuild-linux-mips64le/-/esbuild-linux-mips64le-0.15.18.tgz",
-+      "integrity": "sha512-Mk6Ppwzzz3YbMl/ZZL2P0q1tnYqh/trYZ1VfNP47C31yT0K8t9s7Z077QrDA/guU60tGNp2GOwCQnp+DYv7bxQ==",
-+      "cpu": [
-+        "mips64el"
-+      ],
-+      "license": "MIT",
-+      "optional": true,
-+      "os": [
-+        "linux"
-+      ],
-+      "engines": {
-+        "node": ">=12"
-+      }
-+    },
-+    "node_modules/esbuild-linux-ppc64le": {
-+      "version": "0.15.18",
-+      "resolved": "https://registry.npmjs.org/esbuild-linux-ppc64le/-/esbuild-linux-ppc64le-0.15.18.tgz",
-+      "integrity": "sha512-b0XkN4pL9WUulPTa/VKHx2wLCgvIAbgwABGnKMY19WhKZPT+8BxhZdqz6EgkqCLld7X5qiCY2F/bfpUUlnFZ9w==",
-+      "cpu": [
-+        "ppc64"
-+      ],
-+      "license": "MIT",
-+      "optional": true,
-+      "os": [
-+        "linux"
-+      ],
-+      "engines": {
-+        "node": ">=12"
-+      }
-+    },
-+    "node_modules/esbuild-linux-riscv64": {
-+      "version": "0.15.18",
-+      "resolved": "https://registry.npmjs.org/esbuild-linux-riscv64/-/esbuild-linux-riscv64-0.15.18.tgz",
-+      "integrity": "sha512-ba2COaoF5wL6VLZWn04k+ACZjZ6NYniMSQStodFKH/Pu6RxzQqzsmjR1t9QC89VYJxBeyVPTaHuBMCejl3O/xg==",
-+      "cpu": [
-+        "riscv64"
-+      ],
-+      "license": "MIT",
-+      "optional": true,
-+      "os": [
-+        "linux"
-+      ],
-+      "engines": {
-+        "node": ">=12"
-+      }
-+    },
-+    "node_modules/esbuild-linux-s390x": {
-+      "version": "0.15.18",
-+      "resolved": "https://registry.npmjs.org/esbuild-linux-s390x/-/esbuild-linux-s390x-0.15.18.tgz",
-+      "integrity": "sha512-VbpGuXEl5FCs1wDVp93O8UIzl3ZrglgnSQ+Hu79g7hZu6te6/YHgVJxCM2SqfIila0J3k0csfnf8VD2W7u2kzQ==",
-+      "cpu": [
-+        "s390x"
-+      ],
-+      "license": "MIT",
-+      "optional": true,
-+      "os": [
-+        "linux"
-+      ],
-+      "engines": {
-+        "node": ">=12"
-+      }
-+    },
-+    "node_modules/esbuild-netbsd-64": {
-+      "version": "0.15.18",
-+      "resolved": "https://registry.npmjs.org/esbuild-netbsd-64/-/esbuild-netbsd-64-0.15.18.tgz",
-+      "integrity": "sha512-98ukeCdvdX7wr1vUYQzKo4kQ0N2p27H7I11maINv73fVEXt2kyh4K4m9f35U1K43Xc2QGXlzAw0K9yoU7JUjOg==",
-+      "cpu": [
-+        "x64"
-+      ],
-+      "license": "MIT",
-+      "optional": true,
-+      "os": [
-+        "netbsd"
-+      ],
-+      "engines": {
-+        "node": ">=12"
-+      }
-+    },
-     "node_modules/esbuild-node-externals": {
-       "version": "1.18.0",
-       "resolved": "https://registry.npmjs.org/esbuild-node-externals/-/esbuild-node-externals-1.18.0.tgz",
-@@ -14867,6 +15246,86 @@
-         "esbuild": "0.12 - 0.25"
+@@ -15075,7 +15225,6 @@
+       "os": [
+         "android"
+       ],
+-      "peer": true,
+       "engines": {
+         "node": ">=12"
        }
-     },
-+    "node_modules/esbuild-openbsd-64": {
-+      "version": "0.15.18",
-+      "resolved": "https://registry.npmjs.org/esbuild-openbsd-64/-/esbuild-openbsd-64-0.15.18.tgz",
-+      "integrity": "sha512-yK5NCcH31Uae076AyQAXeJzt/vxIo9+omZRKj1pauhk3ITuADzuOx5N2fdHrAKPxN+zH3w96uFKlY7yIn490xQ==",
-+      "cpu": [
-+        "x64"
-+      ],
-+      "license": "MIT",
-+      "optional": true,
-+      "os": [
-+        "openbsd"
-+      ],
-+      "engines": {
-+        "node": ">=12"
-+      }
-+    },
-+    "node_modules/esbuild-sunos-64": {
-+      "version": "0.15.18",
-+      "resolved": "https://registry.npmjs.org/esbuild-sunos-64/-/esbuild-sunos-64-0.15.18.tgz",
-+      "integrity": "sha512-On22LLFlBeLNj/YF3FT+cXcyKPEI263nflYlAhz5crxtp3yRG1Ugfr7ITyxmCmjm4vbN/dGrb/B7w7U8yJR9yw==",
-+      "cpu": [
-+        "x64"
-+      ],
-+      "license": "MIT",
-+      "optional": true,
-+      "os": [
-+        "sunos"
-+      ],
-+      "engines": {
-+        "node": ">=12"
-+      }
-+    },
-+    "node_modules/esbuild-windows-32": {
-+      "version": "0.15.18",
-+      "resolved": "https://registry.npmjs.org/esbuild-windows-32/-/esbuild-windows-32-0.15.18.tgz",
-+      "integrity": "sha512-o+eyLu2MjVny/nt+E0uPnBxYuJHBvho8vWsC2lV61A7wwTWC3jkN2w36jtA+yv1UgYkHRihPuQsL23hsCYGcOQ==",
-+      "cpu": [
-+        "ia32"
-+      ],
-+      "license": "MIT",
-+      "optional": true,
-+      "os": [
-+        "win32"
-+      ],
-+      "engines": {
-+        "node": ">=12"
-+      }
-+    },
-+    "node_modules/esbuild-windows-64": {
-+      "version": "0.15.18",
-+      "resolved": "https://registry.npmjs.org/esbuild-windows-64/-/esbuild-windows-64-0.15.18.tgz",
-+      "integrity": "sha512-qinug1iTTaIIrCorAUjR0fcBk24fjzEedFYhhispP8Oc7SFvs+XeW3YpAKiKp8dRpizl4YYAhxMjlftAMJiaUw==",
-+      "cpu": [
-+        "x64"
-+      ],
-+      "license": "MIT",
-+      "optional": true,
-+      "os": [
-+        "win32"
-+      ],
-+      "engines": {
-+        "node": ">=12"
-+      }
-+    },
-+    "node_modules/esbuild-windows-arm64": {
-+      "version": "0.15.18",
-+      "resolved": "https://registry.npmjs.org/esbuild-windows-arm64/-/esbuild-windows-arm64-0.15.18.tgz",
-+      "integrity": "sha512-q9bsYzegpZcLziq0zgUi5KqGVtfhjxGbnksaBFYmWLxeV/S1fK4OLdq2DFYnXcLMjlZw2L0jLsk1eGoB522WXQ==",
-+      "cpu": [
-+        "arm64"
-+      ],
-+      "license": "MIT",
-+      "optional": true,
-+      "os": [
-+        "win32"
-+      ],
-+      "engines": {
-+        "node": ">=12"
-+      }
-+    },
-     "node_modules/escalade": {
-       "version": "3.2.0",
-       "resolved": "https://registry.npmjs.org/escalade/-/escalade-3.2.0.tgz",
-@@ -14890,7 +15349,9 @@
+@@ -15092,7 +15241,6 @@
+       "os": [
+         "darwin"
+       ],
+-      "peer": true,
+       "engines": {
+         "node": ">=12"
+       }
+@@ -15109,7 +15257,6 @@
+       "os": [
+         "darwin"
+       ],
+-      "peer": true,
+       "engines": {
+         "node": ">=12"
+       }
+@@ -15126,7 +15273,6 @@
+       "os": [
+         "freebsd"
+       ],
+-      "peer": true,
+       "engines": {
+         "node": ">=12"
+       }
+@@ -15143,7 +15289,6 @@
+       "os": [
+         "freebsd"
+       ],
+-      "peer": true,
+       "engines": {
+         "node": ">=12"
+       }
+@@ -15160,7 +15305,6 @@
+       "os": [
+         "linux"
+       ],
+-      "peer": true,
+       "engines": {
+         "node": ">=12"
+       }
+@@ -15177,7 +15321,6 @@
+       "os": [
+         "linux"
+       ],
+-      "peer": true,
+       "engines": {
+         "node": ">=12"
+       }
+@@ -15194,7 +15337,6 @@
+       "os": [
+         "linux"
+       ],
+-      "peer": true,
+       "engines": {
+         "node": ">=12"
+       }
+@@ -15211,7 +15353,6 @@
+       "os": [
+         "linux"
+       ],
+-      "peer": true,
+       "engines": {
+         "node": ">=12"
+       }
+@@ -15228,7 +15369,6 @@
+       "os": [
+         "linux"
+       ],
+-      "peer": true,
+       "engines": {
+         "node": ">=12"
+       }
+@@ -15245,7 +15385,6 @@
+       "os": [
+         "linux"
+       ],
+-      "peer": true,
+       "engines": {
+         "node": ">=12"
+       }
+@@ -15262,7 +15401,6 @@
+       "os": [
+         "linux"
+       ],
+-      "peer": true,
+       "engines": {
+         "node": ">=12"
+       }
+@@ -15279,7 +15417,6 @@
+       "os": [
+         "linux"
+       ],
+-      "peer": true,
+       "engines": {
+         "node": ">=12"
+       }
+@@ -15296,7 +15433,6 @@
+       "os": [
+         "netbsd"
+       ],
+-      "peer": true,
+       "engines": {
+         "node": ">=12"
+       }
+@@ -15329,7 +15465,6 @@
+       "os": [
+         "openbsd"
+       ],
+-      "peer": true,
+       "engines": {
+         "node": ">=12"
+       }
+@@ -15346,7 +15481,6 @@
+       "os": [
+         "sunos"
+       ],
+-      "peer": true,
+       "engines": {
+         "node": ">=12"
+       }
+@@ -15363,7 +15497,6 @@
+       "os": [
+         "win32"
+       ],
+-      "peer": true,
+       "engines": {
+         "node": ">=12"
+       }
+@@ -15380,7 +15513,6 @@
+       "os": [
+         "win32"
+       ],
+-      "peer": true,
+       "engines": {
+         "node": ">=12"
+       }
+@@ -15397,7 +15529,6 @@
+       "os": [
+         "win32"
+       ],
+-      "peer": true,
+       "engines": {
+         "node": ">=12"
+       }
+@@ -15867,7 +15998,9 @@
        },
        "funding": {
          "url": "https://github.com/sponsors/sindresorhus"
@@ -1104,7 +1012,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/escodegen": {
        "version": "2.1.0",
-@@ -14909,7 +15370,9 @@
+@@ -15886,7 +16019,9 @@
        },
        "optionalDependencies": {
          "source-map": "~0.6.1"
@@ -1115,7 +1023,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/eslint": {
        "version": "9.32.0",
-@@ -15501,7 +15964,9 @@
+@@ -16478,7 +16613,9 @@
        },
        "engines": {
          "node": ">=4"
@@ -1126,7 +1034,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/esquery": {
        "version": "1.5.0",
-@@ -15512,7 +15977,9 @@
+@@ -16489,7 +16626,9 @@
        },
        "engines": {
          "node": ">=0.10"
@@ -1137,7 +1045,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/esrecurse": {
        "version": "4.3.0",
-@@ -15545,7 +16012,9 @@
+@@ -16522,7 +16661,9 @@
        "license": "BSD-2-Clause",
        "engines": {
          "node": ">=0.10.0"
@@ -1148,7 +1056,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/etag": {
        "version": "1.8.1",
-@@ -15566,7 +16035,9 @@
+@@ -16543,7 +16684,9 @@
        "license": "MIT",
        "engines": {
          "node": ">=0.8.x"
@@ -1159,7 +1067,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/eventsource": {
        "version": "3.0.7",
-@@ -15633,7 +16104,9 @@
+@@ -16610,7 +16753,9 @@
        "dev": true,
        "engines": {
          "node": ">= 0.8.0"
@@ -1170,7 +1078,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/expect": {
        "version": "29.7.0",
-@@ -15816,6 +16289,10 @@
+@@ -16793,6 +16938,10 @@
          "node": ">=0.10.0"
        }
      },
@@ -1181,7 +1089,7 @@ index 775acd4..3fbc2c9 100644
      "node_modules/extract-from-css": {
        "version": "0.4.4",
        "resolved": "https://registry.npmjs.org/extract-from-css/-/extract-from-css-0.4.4.tgz",
-@@ -15874,7 +16351,9 @@
+@@ -16851,7 +17000,9 @@
      },
      "node_modules/fast-deep-equal": {
        "version": "3.1.3",
@@ -1192,7 +1100,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/fast-diff": {
        "version": "1.3.0",
-@@ -15913,11 +16392,15 @@
+@@ -16890,11 +17041,15 @@
        },
        "engines": {
          "node": ">= 6"
@@ -1210,7 +1118,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/fast-json-stringify": {
        "version": "6.0.1",
-@@ -15946,7 +16429,9 @@
+@@ -16923,7 +17078,9 @@
      "node_modules/fast-levenshtein": {
        "version": "2.0.6",
        "dev": true,
@@ -1221,7 +1129,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/fast-querystring": {
        "version": "1.1.2",
-@@ -16265,7 +16750,9 @@
+@@ -17242,7 +17399,9 @@
        },
        "funding": {
          "url": "https://github.com/sponsors/sindresorhus"
@@ -1232,7 +1140,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/find-up-simple": {
        "version": "1.0.0",
-@@ -16461,7 +16948,9 @@
+@@ -17438,7 +17597,9 @@
        "dependencies": {
          "inherits": "^2.0.1",
          "readable-stream": "^2.0.0"
@@ -1243,7 +1151,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/fs-extra": {
        "version": "11.3.2",
-@@ -16480,7 +16969,9 @@
+@@ -17457,7 +17618,9 @@
      },
      "node_modules/fs.realpath": {
        "version": "1.0.0",
@@ -1254,7 +1162,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/fsevents": {
        "version": "2.3.3",
-@@ -16491,7 +16982,9 @@
+@@ -17468,7 +17631,9 @@
        ],
        "engines": {
          "node": "^8.16.0 || ^10.6.0 || >=11.0.0"
@@ -1265,7 +1173,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/function-bind": {
        "version": "1.1.2",
-@@ -16554,14 +17047,18 @@
+@@ -17531,14 +17696,18 @@
        "license": "MIT",
        "engines": {
          "node": ">=6.9.0"
@@ -1286,7 +1194,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/get-east-asian-width": {
        "version": "1.3.1",
-@@ -16605,7 +17102,9 @@
+@@ -17582,7 +17751,9 @@
        "license": "MIT",
        "engines": {
          "node": ">=8.0.0"
@@ -1297,7 +1205,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/get-proto": {
        "version": "1.0.1",
-@@ -16625,7 +17124,9 @@
+@@ -17602,7 +17773,9 @@
        "license": "MIT",
        "dependencies": {
          "npm-conf": "~1.1.3"
@@ -1308,7 +1216,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/get-stream": {
        "version": "9.0.1",
-@@ -16684,7 +17185,9 @@
+@@ -17661,7 +17834,9 @@
        },
        "engines": {
          "node": ">= 14"
@@ -1319,7 +1227,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/get-uri/node_modules/fs-extra": {
        "version": "8.1.0",
-@@ -16696,21 +17199,27 @@
+@@ -17673,21 +17848,27 @@
        },
        "engines": {
          "node": ">=6 <7 || >=8"
@@ -1350,7 +1258,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/git-log-parser": {
        "version": "1.2.1",
-@@ -16784,7 +17293,9 @@
+@@ -17761,7 +17942,9 @@
        },
        "funding": {
          "url": "https://github.com/sponsors/isaacs"
@@ -1361,7 +1269,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/glob-parent": {
        "version": "6.0.2",
-@@ -16794,7 +17305,9 @@
+@@ -17771,7 +17954,9 @@
        },
        "engines": {
          "node": ">=10.13.0"
@@ -1372,7 +1280,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/glob/node_modules/brace-expansion": {
        "version": "1.1.11",
-@@ -17013,12 +17526,16 @@
+@@ -17990,12 +18175,16 @@
      },
      "node_modules/graceful-fs": {
        "version": "4.2.11",
@@ -1391,7 +1299,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/graphql": {
        "version": "16.11.0",
-@@ -17125,7 +17642,9 @@
+@@ -18102,7 +18291,9 @@
        "license": "MIT",
        "engines": {
          "node": ">=8"
@@ -1402,7 +1310,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/has-property-descriptors": {
        "version": "1.0.2",
-@@ -17353,7 +17872,9 @@
+@@ -18330,7 +18521,9 @@
        },
        "engines": {
          "node": ">= 14"
@@ -1413,7 +1321,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/http-proxy/node_modules/eventemitter3": {
        "version": "4.0.7",
-@@ -17442,7 +17963,9 @@
+@@ -18419,7 +18612,9 @@
        },
        "engines": {
          "node": ">= 6"
@@ -1424,7 +1332,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/human-signals": {
        "version": "8.0.0",
-@@ -17580,7 +18103,9 @@
+@@ -18557,7 +18752,9 @@
        },
        "funding": {
          "url": "https://github.com/sponsors/sindresorhus"
@@ -1435,7 +1343,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/import-meta-resolve": {
        "version": "4.1.0",
-@@ -17598,7 +18123,9 @@
+@@ -18575,7 +18772,9 @@
        "license": "MIT",
        "engines": {
          "node": ">=0.8.19"
@@ -1446,7 +1354,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/indent-string": {
        "version": "4.0.0",
-@@ -17628,11 +18155,15 @@
+@@ -18605,11 +18804,15 @@
        "dependencies": {
          "once": "^1.3.0",
          "wrappy": "1"
@@ -1464,7 +1372,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/ini": {
        "version": "4.1.3",
-@@ -17897,7 +18428,9 @@
+@@ -18874,7 +19077,9 @@
        "license": "MIT",
        "engines": {
          "node": ">=8"
@@ -1475,7 +1383,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/ipaddr.js": {
        "version": "1.9.1",
-@@ -17954,7 +18487,9 @@
+@@ -18931,7 +19136,9 @@
      "node_modules/is-arrayish": {
        "version": "0.2.1",
        "dev": true,
@@ -1486,7 +1394,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/is-async-function": {
        "version": "2.1.1",
-@@ -18203,7 +18738,9 @@
+@@ -19180,7 +19387,9 @@
        "license": "MIT",
        "engines": {
          "node": ">=0.10.0"
@@ -1497,7 +1405,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/is-finalizationregistry": {
        "version": "1.1.1",
-@@ -18239,7 +18776,9 @@
+@@ -19216,7 +19425,9 @@
        "license": "MIT",
        "engines": {
          "node": ">=8"
@@ -1508,7 +1416,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/is-generator-fn": {
        "version": "2.1.0",
-@@ -18277,7 +18816,9 @@
+@@ -19254,7 +19465,9 @@
        },
        "engines": {
          "node": ">=0.10.0"
@@ -1519,7 +1427,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/is-hexadecimal": {
        "version": "1.0.4",
-@@ -18623,7 +19164,9 @@
+@@ -19600,7 +19813,9 @@
      "node_modules/is-url": {
        "version": "1.2.4",
        "dev": true,
@@ -1530,7 +1438,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/is-weakmap": {
        "version": "2.0.2",
-@@ -18720,16 +19263,22 @@
+@@ -19697,16 +19912,22 @@
        },
        "engines": {
          "node": ">=v0.10.0"
@@ -1556,7 +1464,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/isomorphic-git": {
        "version": "1.32.3",
-@@ -18836,7 +19385,9 @@
+@@ -19813,7 +20034,9 @@
        },
        "engines": {
          "node": ">=8"
@@ -1567,7 +1475,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/istanbul-lib-instrument/node_modules/semver": {
        "version": "6.3.1",
-@@ -18844,7 +19395,9 @@
+@@ -19821,7 +20044,9 @@
        "license": "ISC",
        "bin": {
          "semver": "bin/semver.js"
@@ -1578,7 +1486,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/istanbul-lib-report": {
        "version": "3.0.1",
-@@ -19417,7 +19970,9 @@
+@@ -20394,7 +20619,9 @@
        },
        "engines": {
          "node": ">=10.12.0"
@@ -1589,7 +1497,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/jest-junit/node_modules/uuid": {
        "version": "8.3.2",
-@@ -19425,7 +19980,9 @@
+@@ -20402,7 +20629,9 @@
        "license": "MIT",
        "bin": {
          "uuid": "dist/bin/uuid"
@@ -1600,7 +1508,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/jest-leak-detector": {
        "version": "29.7.0",
-@@ -20186,7 +20743,9 @@
+@@ -21163,7 +21392,9 @@
      },
      "node_modules/json-schema-traverse": {
        "version": "1.0.0",
@@ -1611,7 +1519,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/json-stable-stringify": {
        "version": "1.3.0",
-@@ -20210,7 +20769,9 @@
+@@ -21187,7 +21418,9 @@
      "node_modules/json-stable-stringify-without-jsonify": {
        "version": "1.0.1",
        "dev": true,
@@ -1622,7 +1530,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/json-stable-stringify/node_modules/isarray": {
        "version": "2.0.5",
-@@ -20233,7 +20794,9 @@
+@@ -21210,7 +21443,9 @@
        },
        "engines": {
          "node": ">=6"
@@ -1633,7 +1541,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/jsonfile": {
        "version": "6.1.0",
-@@ -20243,7 +20806,9 @@
+@@ -21220,7 +21455,9 @@
        },
        "optionalDependencies": {
          "graceful-fs": "^4.1.6"
@@ -1644,7 +1552,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/jsonify": {
        "version": "0.0.1",
-@@ -20514,7 +21079,9 @@
+@@ -21491,7 +21728,9 @@
        },
        "engines": {
          "node": ">= 0.8.0"
@@ -1655,7 +1563,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/light-my-request": {
        "version": "6.6.0",
-@@ -20872,7 +21439,9 @@
+@@ -21872,7 +22111,9 @@
        },
        "funding": {
          "url": "https://github.com/sponsors/sindresorhus"
@@ -1665,8 +1573,8 @@ index 775acd4..3fbc2c9 100644
 +      "integrity": "sha512-iPZK6eYjbxRu3uB4/WZ3EsEIMJFMqAoopl3R+zuq0UjcAm/MO6KCweDgPfP3elTztoKP3KtnVHxTn2NHBSDVUw=="
      },
      "node_modules/lodash": {
-       "version": "4.17.21",
-@@ -20931,7 +21500,9 @@
+       "version": "4.17.23",
+@@ -21931,7 +22172,9 @@
      "node_modules/lodash.merge": {
        "version": "4.6.2",
        "dev": true,
@@ -1677,7 +1585,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/lodash.uniqby": {
        "version": "4.7.0",
-@@ -21408,14 +21979,18 @@
+@@ -22408,14 +22651,18 @@
      "node_modules/merge-stream": {
        "version": "2.0.0",
        "dev": true,
@@ -1698,7 +1606,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/micromark": {
        "version": "2.11.4",
-@@ -21595,7 +22170,9 @@
+@@ -22595,7 +22842,9 @@
        },
        "funding": {
          "url": "https://github.com/sponsors/sindresorhus"
@@ -1709,7 +1617,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/min-indent": {
        "version": "1.0.1",
-@@ -21626,7 +22203,9 @@
+@@ -22626,7 +22875,9 @@
        "license": "MIT",
        "funding": {
          "url": "https://github.com/sponsors/ljharb"
@@ -1720,7 +1628,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/minimisted": {
        "version": "2.0.1",
-@@ -21718,7 +22297,9 @@
+@@ -22718,7 +22969,9 @@
        },
        "engines": {
          "node": ">=10"
@@ -1731,7 +1639,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/mocha": {
        "version": "11.7.2",
-@@ -21910,7 +22491,9 @@
+@@ -22910,7 +23163,9 @@
      },
      "node_modules/ms": {
        "version": "2.1.2",
@@ -1742,7 +1650,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/msw": {
        "version": "2.11.2",
-@@ -22041,7 +22624,9 @@
+@@ -23041,7 +23296,9 @@
      "node_modules/natural-compare": {
        "version": "1.4.0",
        "dev": true,
@@ -1753,7 +1661,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/negotiator": {
        "version": "0.6.3",
-@@ -22159,7 +22744,9 @@
+@@ -23159,7 +23416,9 @@
          "encoding": {
            "optional": true
          }
@@ -1764,7 +1672,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/node-html-parser": {
        "version": "6.1.13",
-@@ -22217,7 +22804,9 @@
+@@ -23217,7 +23476,9 @@
        "license": "MIT",
        "engines": {
          "node": ">=0.10.0"
@@ -1775,7 +1683,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/normalize-url": {
        "version": "8.0.1",
-@@ -22401,7 +22990,9 @@
+@@ -23401,7 +23662,9 @@
        },
        "engines": {
          "node": ">=4"
@@ -1786,7 +1694,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm-run-path": {
        "version": "5.3.0",
-@@ -22445,7 +23036,9 @@
+@@ -23445,7 +23708,9 @@
        },
        "engines": {
          "node": ">=12"
@@ -1797,7 +1705,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/@isaacs/cliui/node_modules/ansi-regex": {
        "version": "6.1.0",
-@@ -22457,13 +23050,17 @@
+@@ -23457,13 +23722,17 @@
        },
        "funding": {
          "url": "https://github.com/chalk/ansi-regex?sponsor=1"
@@ -1817,7 +1725,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/@isaacs/cliui/node_modules/string-width": {
        "version": "5.1.2",
-@@ -22480,7 +23077,9 @@
+@@ -23480,7 +23749,9 @@
        },
        "funding": {
          "url": "https://github.com/sponsors/sindresorhus"
@@ -1828,7 +1736,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/@isaacs/cliui/node_modules/strip-ansi": {
        "version": "7.1.0",
-@@ -22495,7 +23094,9 @@
+@@ -23495,7 +23766,9 @@
        },
        "funding": {
          "url": "https://github.com/chalk/strip-ansi?sponsor=1"
@@ -1839,7 +1747,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/@isaacs/fs-minipass": {
        "version": "4.0.1",
-@@ -22507,13 +23108,17 @@
+@@ -23507,13 +23780,17 @@
        },
        "engines": {
          "node": ">=18.0.0"
@@ -1859,7 +1767,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/@npmcli/agent": {
        "version": "3.0.0",
-@@ -22529,7 +23134,9 @@
+@@ -23529,7 +23806,9 @@
        },
        "engines": {
          "node": "^18.17.0 || >=20.5.0"
@@ -1870,7 +1778,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/@npmcli/arborist": {
        "version": "8.0.1",
-@@ -22578,7 +23185,9 @@
+@@ -23578,7 +23857,9 @@
        },
        "engines": {
          "node": "^18.17.0 || >=20.5.0"
@@ -1881,7 +1789,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/@npmcli/config": {
        "version": "9.0.0",
-@@ -22597,7 +23206,9 @@
+@@ -23597,7 +23878,9 @@
        },
        "engines": {
          "node": "^18.17.0 || >=20.5.0"
@@ -1892,7 +1800,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/@npmcli/fs": {
        "version": "4.0.0",
-@@ -22609,7 +23220,9 @@
+@@ -23609,7 +23892,9 @@
        },
        "engines": {
          "node": "^18.17.0 || >=20.5.0"
@@ -1903,7 +1811,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/@npmcli/git": {
        "version": "6.0.3",
-@@ -22628,7 +23241,9 @@
+@@ -23628,7 +23913,9 @@
        },
        "engines": {
          "node": "^18.17.0 || >=20.5.0"
@@ -1914,7 +1822,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/@npmcli/installed-package-contents": {
        "version": "3.0.0",
-@@ -22644,7 +23259,9 @@
+@@ -23644,7 +23931,9 @@
        },
        "engines": {
          "node": "^18.17.0 || >=20.5.0"
@@ -1925,7 +1833,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/@npmcli/map-workspaces": {
        "version": "4.0.2",
-@@ -22659,7 +23276,9 @@
+@@ -23659,7 +23948,9 @@
        },
        "engines": {
          "node": "^18.17.0 || >=20.5.0"
@@ -1936,7 +1844,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/@npmcli/metavuln-calculator": {
        "version": "8.0.1",
-@@ -22675,7 +23294,9 @@
+@@ -23675,7 +23966,9 @@
        },
        "engines": {
          "node": "^18.17.0 || >=20.5.0"
@@ -1947,7 +1855,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/@npmcli/metavuln-calculator/node_modules/pacote": {
        "version": "20.0.0",
-@@ -22706,7 +23327,9 @@
+@@ -23706,7 +23999,9 @@
        },
        "engines": {
          "node": "^18.17.0 || >=20.5.0"
@@ -1958,7 +1866,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/@npmcli/name-from-folder": {
        "version": "3.0.0",
-@@ -22715,7 +23338,9 @@
+@@ -23715,7 +24010,9 @@
        "license": "ISC",
        "engines": {
          "node": "^18.17.0 || >=20.5.0"
@@ -1969,7 +1877,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/@npmcli/node-gyp": {
        "version": "4.0.0",
-@@ -22724,7 +23349,9 @@
+@@ -23724,7 +24021,9 @@
        "license": "ISC",
        "engines": {
          "node": "^18.17.0 || >=20.5.0"
@@ -1980,7 +1888,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/@npmcli/package-json": {
        "version": "6.2.0",
-@@ -22742,7 +23369,9 @@
+@@ -23742,7 +24041,9 @@
        },
        "engines": {
          "node": "^18.17.0 || >=20.5.0"
@@ -1991,7 +1899,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/@npmcli/promise-spawn": {
        "version": "8.0.2",
-@@ -22754,7 +23383,9 @@
+@@ -23754,7 +24055,9 @@
        },
        "engines": {
          "node": "^18.17.0 || >=20.5.0"
@@ -2002,7 +1910,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/@npmcli/query": {
        "version": "4.0.1",
-@@ -22766,7 +23397,9 @@
+@@ -23766,7 +24069,9 @@
        },
        "engines": {
          "node": "^18.17.0 || >=20.5.0"
@@ -2013,7 +1921,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/@npmcli/redact": {
        "version": "3.2.2",
-@@ -22775,7 +23408,9 @@
+@@ -23775,7 +24080,9 @@
        "license": "ISC",
        "engines": {
          "node": "^18.17.0 || >=20.5.0"
@@ -2024,7 +1932,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/@npmcli/run-script": {
        "version": "9.1.0",
-@@ -22792,7 +23427,9 @@
+@@ -23792,7 +24099,9 @@
        },
        "engines": {
          "node": "^18.17.0 || >=20.5.0"
@@ -2035,7 +1943,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/@pkgjs/parseargs": {
        "version": "0.11.0",
-@@ -22802,7 +23439,9 @@
+@@ -23802,7 +24111,9 @@
        "optional": true,
        "engines": {
          "node": ">=14"
@@ -2046,7 +1954,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/@sigstore/protobuf-specs": {
        "version": "0.4.3",
-@@ -22811,7 +23450,9 @@
+@@ -23811,7 +24122,9 @@
        "license": "Apache-2.0",
        "engines": {
          "node": "^18.17.0 || >=20.5.0"
@@ -2057,7 +1965,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/@sigstore/tuf": {
        "version": "3.1.1",
-@@ -22824,7 +23465,9 @@
+@@ -23824,7 +24137,9 @@
        },
        "engines": {
          "node": "^18.17.0 || >=20.5.0"
@@ -2068,7 +1976,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/@tufjs/canonical-json": {
        "version": "2.0.0",
-@@ -22833,7 +23476,9 @@
+@@ -23833,7 +24148,9 @@
        "license": "MIT",
        "engines": {
          "node": "^16.14.0 || >=18.0.0"
@@ -2079,7 +1987,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/abbrev": {
        "version": "3.0.1",
-@@ -22842,7 +23487,9 @@
+@@ -23842,7 +24159,9 @@
        "license": "ISC",
        "engines": {
          "node": "^18.17.0 || >=20.5.0"
@@ -2090,7 +1998,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/agent-base": {
        "version": "7.1.3",
-@@ -22851,7 +23498,9 @@
+@@ -23851,7 +24170,9 @@
        "license": "MIT",
        "engines": {
          "node": ">= 14"
@@ -2101,7 +2009,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/ansi-regex": {
        "version": "5.0.1",
-@@ -22860,7 +23509,9 @@
+@@ -23860,7 +24181,9 @@
        "license": "MIT",
        "engines": {
          "node": ">=8"
@@ -2112,7 +2020,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/ansi-styles": {
        "version": "6.2.1",
-@@ -22872,25 +23523,33 @@
+@@ -23872,25 +24195,33 @@
        },
        "funding": {
          "url": "https://github.com/chalk/ansi-styles?sponsor=1"
@@ -2150,7 +2058,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/bin-links": {
        "version": "5.0.0",
-@@ -22906,7 +23565,9 @@
+@@ -23906,7 +24237,9 @@
        },
        "engines": {
          "node": "^18.17.0 || >=20.5.0"
@@ -2161,7 +2069,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/binary-extensions": {
        "version": "2.3.0",
-@@ -22918,7 +23579,9 @@
+@@ -23918,7 +24251,9 @@
        },
        "funding": {
          "url": "https://github.com/sponsors/sindresorhus"
@@ -2172,7 +2080,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/brace-expansion": {
        "version": "2.0.2",
-@@ -22927,7 +23590,9 @@
+@@ -23927,7 +24262,9 @@
        "license": "MIT",
        "dependencies": {
          "balanced-match": "^1.0.0"
@@ -2183,7 +2091,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/cacache": {
        "version": "19.0.1",
-@@ -22950,7 +23615,9 @@
+@@ -23950,7 +24287,9 @@
        },
        "engines": {
          "node": "^18.17.0 || >=20.5.0"
@@ -2194,7 +2102,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/cacache/node_modules/chownr": {
        "version": "3.0.0",
-@@ -22959,7 +23626,9 @@
+@@ -23959,7 +24298,9 @@
        "license": "BlueOak-1.0.0",
        "engines": {
          "node": ">=18"
@@ -2205,7 +2113,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/cacache/node_modules/mkdirp": {
        "version": "3.0.1",
-@@ -22974,7 +23643,9 @@
+@@ -23974,7 +24315,9 @@
        },
        "funding": {
          "url": "https://github.com/sponsors/isaacs"
@@ -2216,7 +2124,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/cacache/node_modules/tar": {
        "version": "7.4.3",
-@@ -22991,7 +23662,9 @@
+@@ -23991,7 +24334,9 @@
        },
        "engines": {
          "node": ">=18"
@@ -2227,7 +2135,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/cacache/node_modules/yallist": {
        "version": "5.0.0",
-@@ -23000,7 +23673,9 @@
+@@ -24000,7 +24345,9 @@
        "license": "BlueOak-1.0.0",
        "engines": {
          "node": ">=18"
@@ -2238,7 +2146,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/chalk": {
        "version": "5.4.1",
-@@ -23012,7 +23687,9 @@
+@@ -24012,7 +24359,9 @@
        },
        "funding": {
          "url": "https://github.com/chalk/chalk?sponsor=1"
@@ -2249,7 +2157,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/chownr": {
        "version": "2.0.0",
-@@ -23021,7 +23698,9 @@
+@@ -24021,7 +24370,9 @@
        "license": "ISC",
        "engines": {
          "node": ">=10"
@@ -2260,7 +2168,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/ci-info": {
        "version": "4.2.0",
-@@ -23036,7 +23715,9 @@
+@@ -24036,7 +24387,9 @@
        "license": "MIT",
        "engines": {
          "node": ">=8"
@@ -2271,7 +2179,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/cidr-regex": {
        "version": "4.1.3",
-@@ -23048,7 +23729,9 @@
+@@ -24048,7 +24401,9 @@
        },
        "engines": {
          "node": ">=14"
@@ -2282,7 +2190,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/cli-columns": {
        "version": "4.0.0",
-@@ -23061,7 +23744,9 @@
+@@ -24061,7 +24416,9 @@
        },
        "engines": {
          "node": ">= 10"
@@ -2293,7 +2201,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/cmd-shim": {
        "version": "7.0.0",
-@@ -23070,7 +23755,9 @@
+@@ -24070,7 +24427,9 @@
        "license": "ISC",
        "engines": {
          "node": "^18.17.0 || >=20.5.0"
@@ -2304,7 +2212,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/color-convert": {
        "version": "2.0.1",
-@@ -23082,19 +23769,25 @@
+@@ -24082,19 +24441,25 @@
        },
        "engines": {
          "node": ">=7.0.0"
@@ -2333,7 +2241,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/cross-spawn": {
        "version": "7.0.6",
-@@ -23108,7 +23801,9 @@
+@@ -24108,7 +24473,9 @@
        },
        "engines": {
          "node": ">= 8"
@@ -2344,7 +2252,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/cross-spawn/node_modules/which": {
        "version": "2.0.2",
-@@ -23123,7 +23818,9 @@
+@@ -24123,7 +24490,9 @@
        },
        "engines": {
          "node": ">= 8"
@@ -2355,7 +2263,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/cssesc": {
        "version": "3.0.0",
-@@ -23135,7 +23832,9 @@
+@@ -24135,7 +24504,9 @@
        },
        "engines": {
          "node": ">=4"
@@ -2366,7 +2274,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/debug": {
        "version": "4.4.1",
-@@ -23152,7 +23851,9 @@
+@@ -24152,7 +24523,9 @@
          "supports-color": {
            "optional": true
          }
@@ -2377,7 +2285,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/diff": {
        "version": "5.2.0",
-@@ -23161,19 +23862,25 @@
+@@ -24161,19 +24534,25 @@
        "license": "BSD-3-Clause",
        "engines": {
          "node": ">=0.3.1"
@@ -2406,7 +2314,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/encoding": {
        "version": "0.1.13",
-@@ -23183,7 +23890,9 @@
+@@ -24183,7 +24562,9 @@
        "optional": true,
        "dependencies": {
          "iconv-lite": "^0.6.2"
@@ -2417,7 +2325,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/env-paths": {
        "version": "2.2.1",
-@@ -23192,19 +23901,25 @@
+@@ -24192,19 +24573,25 @@
        "license": "MIT",
        "engines": {
          "node": ">=6"
@@ -2446,7 +2354,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/fastest-levenshtein": {
        "version": "1.0.16",
-@@ -23213,7 +23928,9 @@
+@@ -24213,7 +24600,9 @@
        "license": "MIT",
        "engines": {
          "node": ">= 4.9.1"
@@ -2457,7 +2365,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/foreground-child": {
        "version": "3.3.1",
-@@ -23229,7 +23946,9 @@
+@@ -24229,7 +24618,9 @@
        },
        "funding": {
          "url": "https://github.com/sponsors/isaacs"
@@ -2468,7 +2376,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/fs-minipass": {
        "version": "3.0.3",
-@@ -23241,7 +23960,9 @@
+@@ -24241,7 +24632,9 @@
        },
        "engines": {
          "node": "^14.17.0 || ^16.13.0 || >=18.0.0"
@@ -2479,7 +2387,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/glob": {
        "version": "10.4.5",
-@@ -23261,13 +23982,17 @@
+@@ -24261,13 +24654,17 @@
        },
        "funding": {
          "url": "https://github.com/sponsors/isaacs"
@@ -2499,7 +2407,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/hosted-git-info": {
        "version": "8.1.0",
-@@ -23279,13 +24004,17 @@
+@@ -24279,13 +24676,17 @@
        },
        "engines": {
          "node": "^18.17.0 || >=20.5.0"
@@ -2519,7 +2427,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/http-proxy-agent": {
        "version": "7.0.2",
-@@ -23298,7 +24027,9 @@
+@@ -24298,7 +24699,9 @@
        },
        "engines": {
          "node": ">= 14"
@@ -2530,7 +2438,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/https-proxy-agent": {
        "version": "7.0.6",
-@@ -23311,7 +24042,9 @@
+@@ -24311,7 +24714,9 @@
        },
        "engines": {
          "node": ">= 14"
@@ -2541,7 +2449,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/iconv-lite": {
        "version": "0.6.3",
-@@ -23324,7 +24057,9 @@
+@@ -24324,7 +24729,9 @@
        },
        "engines": {
          "node": ">=0.10.0"
@@ -2552,7 +2460,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/ignore-walk": {
        "version": "7.0.0",
-@@ -23336,7 +24071,9 @@
+@@ -24336,7 +24743,9 @@
        },
        "engines": {
          "node": "^18.17.0 || >=20.5.0"
@@ -2563,7 +2471,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/imurmurhash": {
        "version": "0.1.4",
-@@ -23345,7 +24082,9 @@
+@@ -24345,7 +24754,9 @@
        "license": "MIT",
        "engines": {
          "node": ">=0.8.19"
@@ -2574,7 +2482,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/ini": {
        "version": "5.0.0",
-@@ -23354,7 +24093,9 @@
+@@ -24354,7 +24765,9 @@
        "license": "ISC",
        "engines": {
          "node": "^18.17.0 || >=20.5.0"
@@ -2585,7 +2493,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/init-package-json": {
        "version": "7.0.2",
-@@ -23372,7 +24113,9 @@
+@@ -24372,7 +24785,9 @@
        },
        "engines": {
          "node": "^18.17.0 || >=20.5.0"
@@ -2596,7 +2504,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/ip-address": {
        "version": "9.0.5",
-@@ -23385,7 +24128,9 @@
+@@ -24385,7 +24800,9 @@
        },
        "engines": {
          "node": ">= 12"
@@ -2607,7 +2515,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/ip-regex": {
        "version": "5.0.0",
-@@ -23397,7 +24142,9 @@
+@@ -24397,7 +24814,9 @@
        },
        "funding": {
          "url": "https://github.com/sponsors/sindresorhus"
@@ -2618,7 +2526,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/is-cidr": {
        "version": "5.1.1",
-@@ -23409,7 +24156,9 @@
+@@ -24409,7 +24828,9 @@
        },
        "engines": {
          "node": ">=14"
@@ -2629,7 +2537,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/is-fullwidth-code-point": {
        "version": "3.0.0",
-@@ -23418,13 +24167,17 @@
+@@ -24418,13 +24839,17 @@
        "license": "MIT",
        "engines": {
          "node": ">=8"
@@ -2649,7 +2557,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/jackspeak": {
        "version": "3.4.3",
-@@ -23439,13 +24192,17 @@
+@@ -24439,13 +24864,17 @@
        },
        "optionalDependencies": {
          "@pkgjs/parseargs": "^0.11.0"
@@ -2669,7 +2577,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/json-parse-even-better-errors": {
        "version": "4.0.0",
-@@ -23454,7 +24211,9 @@
+@@ -24454,7 +24883,9 @@
        "license": "MIT",
        "engines": {
          "node": "^18.17.0 || >=20.5.0"
@@ -2680,7 +2588,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/json-stringify-nice": {
        "version": "1.1.4",
-@@ -23463,7 +24222,9 @@
+@@ -24463,7 +24894,9 @@
        "license": "ISC",
        "funding": {
          "url": "https://github.com/sponsors/isaacs"
@@ -2691,7 +2599,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/jsonparse": {
        "version": "1.3.1",
-@@ -23472,19 +24233,25 @@
+@@ -24472,19 +24905,25 @@
          "node >= 0.2.0"
        ],
        "inBundle": true,
@@ -2720,7 +2628,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/libnpmaccess": {
        "version": "9.0.0",
-@@ -23497,7 +24264,9 @@
+@@ -24497,7 +24936,9 @@
        },
        "engines": {
          "node": "^18.17.0 || >=20.5.0"
@@ -2731,7 +2639,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/libnpmdiff": {
        "version": "7.0.1",
-@@ -23516,7 +24285,9 @@
+@@ -24516,7 +24957,9 @@
        },
        "engines": {
          "node": "^18.17.0 || >=20.5.0"
@@ -2742,7 +2650,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/libnpmexec": {
        "version": "9.0.1",
-@@ -23537,7 +24308,9 @@
+@@ -24537,7 +24980,9 @@
        },
        "engines": {
          "node": "^18.17.0 || >=20.5.0"
@@ -2753,7 +2661,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/libnpmfund": {
        "version": "6.0.1",
-@@ -23549,7 +24322,9 @@
+@@ -24549,7 +24994,9 @@
        },
        "engines": {
          "node": "^18.17.0 || >=20.5.0"
@@ -2764,7 +2672,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/libnpmhook": {
        "version": "11.0.0",
-@@ -23562,7 +24337,9 @@
+@@ -24562,7 +25009,9 @@
        },
        "engines": {
          "node": "^18.17.0 || >=20.5.0"
@@ -2775,7 +2683,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/libnpmorg": {
        "version": "7.0.0",
-@@ -23575,7 +24352,9 @@
+@@ -24575,7 +25024,9 @@
        },
        "engines": {
          "node": "^18.17.0 || >=20.5.0"
@@ -2786,7 +2694,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/libnpmpack": {
        "version": "8.0.1",
-@@ -23590,7 +24369,9 @@
+@@ -24590,7 +25041,9 @@
        },
        "engines": {
          "node": "^18.17.0 || >=20.5.0"
@@ -2797,7 +2705,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/libnpmpublish": {
        "version": "10.0.1",
-@@ -23609,7 +24390,9 @@
+@@ -24609,7 +25062,9 @@
        },
        "engines": {
          "node": "^18.17.0 || >=20.5.0"
@@ -2808,7 +2716,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/libnpmsearch": {
        "version": "8.0.0",
-@@ -23621,7 +24404,9 @@
+@@ -24621,7 +25076,9 @@
        },
        "engines": {
          "node": "^18.17.0 || >=20.5.0"
@@ -2819,7 +2727,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/libnpmteam": {
        "version": "7.0.0",
-@@ -23634,7 +24419,9 @@
+@@ -24634,7 +25091,9 @@
        },
        "engines": {
          "node": "^18.17.0 || >=20.5.0"
@@ -2830,7 +2738,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/libnpmversion": {
        "version": "7.0.0",
-@@ -23650,13 +24437,17 @@
+@@ -24650,13 +25109,17 @@
        },
        "engines": {
          "node": "^18.17.0 || >=20.5.0"
@@ -2850,7 +2758,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/make-fetch-happen": {
        "version": "14.0.3",
-@@ -23678,7 +24469,9 @@
+@@ -24678,7 +25141,9 @@
        },
        "engines": {
          "node": "^18.17.0 || >=20.5.0"
@@ -2861,7 +2769,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/make-fetch-happen/node_modules/negotiator": {
        "version": "1.0.0",
-@@ -23687,7 +24480,9 @@
+@@ -24687,7 +25152,9 @@
        "license": "MIT",
        "engines": {
          "node": ">= 0.6"
@@ -2872,7 +2780,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/minimatch": {
        "version": "9.0.5",
-@@ -23702,7 +24497,9 @@
+@@ -24702,7 +25169,9 @@
        },
        "funding": {
          "url": "https://github.com/sponsors/isaacs"
@@ -2883,7 +2791,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/minipass": {
        "version": "7.1.2",
-@@ -23711,7 +24508,9 @@
+@@ -24711,7 +25180,9 @@
        "license": "ISC",
        "engines": {
          "node": ">=16 || 14 >=14.17"
@@ -2894,7 +2802,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/minipass-collect": {
        "version": "2.0.1",
-@@ -23723,7 +24522,9 @@
+@@ -24723,7 +25194,9 @@
        },
        "engines": {
          "node": ">=16 || 14 >=14.17"
@@ -2905,7 +2813,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/minipass-fetch": {
        "version": "4.0.1",
-@@ -23740,7 +24541,9 @@
+@@ -24740,7 +25213,9 @@
        },
        "optionalDependencies": {
          "encoding": "^0.1.13"
@@ -2916,7 +2824,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/minipass-flush": {
        "version": "1.0.5",
-@@ -23752,7 +24555,9 @@
+@@ -24752,7 +25227,9 @@
        },
        "engines": {
          "node": ">= 8"
@@ -2927,7 +2835,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/minipass-flush/node_modules/minipass": {
        "version": "3.3.6",
-@@ -23764,7 +24569,9 @@
+@@ -24764,7 +25241,9 @@
        },
        "engines": {
          "node": ">=8"
@@ -2938,7 +2846,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/minipass-pipeline": {
        "version": "1.2.4",
-@@ -23776,7 +24583,9 @@
+@@ -24776,7 +25255,9 @@
        },
        "engines": {
          "node": ">=8"
@@ -2949,7 +2857,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/minipass-pipeline/node_modules/minipass": {
        "version": "3.3.6",
-@@ -23788,7 +24597,9 @@
+@@ -24788,7 +25269,9 @@
        },
        "engines": {
          "node": ">=8"
@@ -2960,7 +2868,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/minipass-sized": {
        "version": "1.0.3",
-@@ -23800,7 +24611,9 @@
+@@ -24800,7 +25283,9 @@
        },
        "engines": {
          "node": ">=8"
@@ -2971,7 +2879,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/minipass-sized/node_modules/minipass": {
        "version": "3.3.6",
-@@ -23812,7 +24625,9 @@
+@@ -24812,7 +25297,9 @@
        },
        "engines": {
          "node": ">=8"
@@ -2982,7 +2890,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/minizlib": {
        "version": "3.0.2",
-@@ -23824,7 +24639,9 @@
+@@ -24824,7 +25311,9 @@
        },
        "engines": {
          "node": ">= 18"
@@ -2993,7 +2901,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/mkdirp": {
        "version": "1.0.4",
-@@ -23836,13 +24653,17 @@
+@@ -24836,13 +25325,17 @@
        },
        "engines": {
          "node": ">=10"
@@ -3013,7 +2921,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/mute-stream": {
        "version": "2.0.0",
-@@ -23851,7 +24672,9 @@
+@@ -24851,7 +25344,9 @@
        "license": "ISC",
        "engines": {
          "node": "^18.17.0 || >=20.5.0"
@@ -3024,7 +2932,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/node-gyp": {
        "version": "11.2.0",
-@@ -23875,7 +24698,9 @@
+@@ -24875,7 +25370,9 @@
        },
        "engines": {
          "node": "^18.17.0 || >=20.5.0"
@@ -3035,7 +2943,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/node-gyp/node_modules/chownr": {
        "version": "3.0.0",
-@@ -23884,7 +24709,9 @@
+@@ -24884,7 +25381,9 @@
        "license": "BlueOak-1.0.0",
        "engines": {
          "node": ">=18"
@@ -3046,7 +2954,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/node-gyp/node_modules/mkdirp": {
        "version": "3.0.1",
-@@ -23899,7 +24726,9 @@
+@@ -24899,7 +25398,9 @@
        },
        "funding": {
          "url": "https://github.com/sponsors/isaacs"
@@ -3057,7 +2965,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/node-gyp/node_modules/tar": {
        "version": "7.4.3",
-@@ -23916,7 +24745,9 @@
+@@ -24916,7 +25417,9 @@
        },
        "engines": {
          "node": ">=18"
@@ -3068,7 +2976,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/node-gyp/node_modules/yallist": {
        "version": "5.0.0",
-@@ -23925,7 +24756,9 @@
+@@ -24925,7 +25428,9 @@
        "license": "BlueOak-1.0.0",
        "engines": {
          "node": ">=18"
@@ -3079,7 +2987,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/nopt": {
        "version": "8.1.0",
-@@ -23940,7 +24773,9 @@
+@@ -24940,7 +25445,9 @@
        },
        "engines": {
          "node": "^18.17.0 || >=20.5.0"
@@ -3090,7 +2998,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/normalize-package-data": {
        "version": "7.0.0",
-@@ -23954,7 +24789,9 @@
+@@ -24954,7 +25461,9 @@
        },
        "engines": {
          "node": "^18.17.0 || >=20.5.0"
@@ -3101,7 +3009,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/npm-audit-report": {
        "version": "6.0.0",
-@@ -23963,7 +24800,9 @@
+@@ -24963,7 +25472,9 @@
        "license": "ISC",
        "engines": {
          "node": "^18.17.0 || >=20.5.0"
@@ -3112,7 +3020,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/npm-bundled": {
        "version": "4.0.0",
-@@ -23975,7 +24814,9 @@
+@@ -24975,7 +25486,9 @@
        },
        "engines": {
          "node": "^18.17.0 || >=20.5.0"
@@ -3123,7 +3031,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/npm-install-checks": {
        "version": "7.1.1",
-@@ -23987,7 +24828,9 @@
+@@ -24987,7 +25500,9 @@
        },
        "engines": {
          "node": "^18.17.0 || >=20.5.0"
@@ -3134,7 +3042,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/npm-normalize-package-bin": {
        "version": "4.0.0",
-@@ -23996,7 +24839,9 @@
+@@ -24996,7 +25511,9 @@
        "license": "ISC",
        "engines": {
          "node": "^18.17.0 || >=20.5.0"
@@ -3145,7 +3053,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/npm-package-arg": {
        "version": "12.0.2",
-@@ -24011,7 +24856,9 @@
+@@ -25011,7 +25528,9 @@
        },
        "engines": {
          "node": "^18.17.0 || >=20.5.0"
@@ -3156,7 +3064,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/npm-packlist": {
        "version": "9.0.0",
-@@ -24023,7 +24870,9 @@
+@@ -25023,7 +25542,9 @@
        },
        "engines": {
          "node": "^18.17.0 || >=20.5.0"
@@ -3167,7 +3075,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/npm-pick-manifest": {
        "version": "10.0.0",
-@@ -24038,7 +24887,9 @@
+@@ -25038,7 +25559,9 @@
        },
        "engines": {
          "node": "^18.17.0 || >=20.5.0"
@@ -3178,7 +3086,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/npm-profile": {
        "version": "11.0.1",
-@@ -24051,7 +24902,9 @@
+@@ -25051,7 +25574,9 @@
        },
        "engines": {
          "node": "^18.17.0 || >=20.5.0"
@@ -3189,7 +3097,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/npm-registry-fetch": {
        "version": "18.0.2",
-@@ -24070,7 +24923,9 @@
+@@ -25070,7 +25595,9 @@
        },
        "engines": {
          "node": "^18.17.0 || >=20.5.0"
@@ -3200,7 +3108,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/npm-user-validate": {
        "version": "3.0.0",
-@@ -24079,7 +24934,9 @@
+@@ -25079,7 +25606,9 @@
        "license": "BSD-2-Clause",
        "engines": {
          "node": "^18.17.0 || >=20.5.0"
@@ -3211,7 +3119,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/p-map": {
        "version": "7.0.3",
-@@ -24091,13 +24948,17 @@
+@@ -25091,13 +25620,17 @@
        },
        "funding": {
          "url": "https://github.com/sponsors/sindresorhus"
@@ -3231,7 +3139,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/pacote": {
        "version": "19.0.1",
-@@ -24128,7 +24989,9 @@
+@@ -25128,7 +25661,9 @@
        },
        "engines": {
          "node": "^18.17.0 || >=20.5.0"
@@ -3242,7 +3150,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/parse-conflict-json": {
        "version": "4.0.0",
-@@ -24142,7 +25005,9 @@
+@@ -25142,7 +25677,9 @@
        },
        "engines": {
          "node": "^18.17.0 || >=20.5.0"
@@ -3253,7 +3161,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/path-key": {
        "version": "3.1.1",
-@@ -24151,7 +25016,9 @@
+@@ -25151,7 +25688,9 @@
        "license": "MIT",
        "engines": {
          "node": ">=8"
@@ -3264,7 +3172,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/path-scurry": {
        "version": "1.11.1",
-@@ -24167,7 +25034,9 @@
+@@ -25167,7 +25706,9 @@
        },
        "funding": {
          "url": "https://github.com/sponsors/isaacs"
@@ -3275,7 +3183,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/postcss-selector-parser": {
        "version": "7.1.0",
-@@ -24180,7 +25049,9 @@
+@@ -25180,7 +25721,9 @@
        },
        "engines": {
          "node": ">=4"
@@ -3286,7 +3194,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/proc-log": {
        "version": "5.0.0",
-@@ -24189,7 +25060,9 @@
+@@ -25189,7 +25732,9 @@
        "license": "ISC",
        "engines": {
          "node": "^18.17.0 || >=20.5.0"
@@ -3297,7 +3205,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/proggy": {
        "version": "3.0.0",
-@@ -24198,7 +25071,9 @@
+@@ -25198,7 +25743,9 @@
        "license": "ISC",
        "engines": {
          "node": "^18.17.0 || >=20.5.0"
@@ -3308,7 +3216,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/promise-all-reject-late": {
        "version": "1.0.1",
-@@ -24207,7 +25082,9 @@
+@@ -25207,7 +25754,9 @@
        "license": "ISC",
        "funding": {
          "url": "https://github.com/sponsors/isaacs"
@@ -3319,7 +3227,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/promise-call-limit": {
        "version": "3.0.2",
-@@ -24216,7 +25093,9 @@
+@@ -25216,7 +25765,9 @@
        "license": "ISC",
        "funding": {
          "url": "https://github.com/sponsors/isaacs"
@@ -3330,7 +3238,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/promise-retry": {
        "version": "2.0.1",
-@@ -24229,7 +25108,9 @@
+@@ -25229,7 +25780,9 @@
        },
        "engines": {
          "node": ">=10"
@@ -3341,7 +3249,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/promzard": {
        "version": "2.0.0",
-@@ -24241,7 +25122,9 @@
+@@ -25241,7 +25794,9 @@
        },
        "engines": {
          "node": "^18.17.0 || >=20.5.0"
@@ -3352,7 +3260,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/qrcode-terminal": {
        "version": "0.12.0",
-@@ -24249,7 +25132,9 @@
+@@ -25249,7 +25804,9 @@
        "inBundle": true,
        "bin": {
          "qrcode-terminal": "bin/qrcode-terminal.js"
@@ -3363,7 +3271,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/read": {
        "version": "4.1.0",
-@@ -24261,7 +25146,9 @@
+@@ -25261,7 +25818,9 @@
        },
        "engines": {
          "node": "^18.17.0 || >=20.5.0"
@@ -3374,7 +3282,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/read-cmd-shim": {
        "version": "5.0.0",
-@@ -24270,7 +25157,9 @@
+@@ -25270,7 +25829,9 @@
        "license": "ISC",
        "engines": {
          "node": "^18.17.0 || >=20.5.0"
@@ -3385,7 +3293,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/read-package-json-fast": {
        "version": "4.0.0",
-@@ -24283,7 +25172,9 @@
+@@ -25283,7 +25844,9 @@
        },
        "engines": {
          "node": "^18.17.0 || >=20.5.0"
@@ -3396,7 +3304,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/retry": {
        "version": "0.12.0",
-@@ -24292,14 +25183,18 @@
+@@ -25292,14 +25855,18 @@
        "license": "MIT",
        "engines": {
          "node": ">= 4"
@@ -3417,7 +3325,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/semver": {
        "version": "7.7.2",
-@@ -24311,7 +25206,9 @@
+@@ -25311,7 +25878,9 @@
        },
        "engines": {
          "node": ">=10"
@@ -3428,7 +3336,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/shebang-command": {
        "version": "2.0.0",
-@@ -24323,7 +25220,9 @@
+@@ -25323,7 +25892,9 @@
        },
        "engines": {
          "node": ">=8"
@@ -3439,7 +3347,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/shebang-regex": {
        "version": "3.0.0",
-@@ -24332,7 +25231,9 @@
+@@ -25332,7 +25903,9 @@
        "license": "MIT",
        "engines": {
          "node": ">=8"
@@ -3450,7 +3358,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/signal-exit": {
        "version": "4.1.0",
-@@ -24344,7 +25245,9 @@
+@@ -25344,7 +25917,9 @@
        },
        "funding": {
          "url": "https://github.com/sponsors/isaacs"
@@ -3461,7 +3369,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/sigstore": {
        "version": "3.1.0",
-@@ -24361,7 +25264,9 @@
+@@ -25361,7 +25936,9 @@
        },
        "engines": {
          "node": "^18.17.0 || >=20.5.0"
@@ -3472,7 +3380,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/sigstore/node_modules/@sigstore/bundle": {
        "version": "3.1.0",
-@@ -24373,7 +25278,9 @@
+@@ -25373,7 +25950,9 @@
        },
        "engines": {
          "node": "^18.17.0 || >=20.5.0"
@@ -3483,7 +3391,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/sigstore/node_modules/@sigstore/core": {
        "version": "2.0.0",
-@@ -24382,7 +25289,9 @@
+@@ -25382,7 +25961,9 @@
        "license": "Apache-2.0",
        "engines": {
          "node": "^18.17.0 || >=20.5.0"
@@ -3494,7 +3402,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/sigstore/node_modules/@sigstore/sign": {
        "version": "3.1.0",
-@@ -24399,7 +25308,9 @@
+@@ -25399,7 +25980,9 @@
        },
        "engines": {
          "node": "^18.17.0 || >=20.5.0"
@@ -3505,7 +3413,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/sigstore/node_modules/@sigstore/verify": {
        "version": "2.1.1",
-@@ -24413,7 +25324,9 @@
+@@ -25413,7 +25996,9 @@
        },
        "engines": {
          "node": "^18.17.0 || >=20.5.0"
@@ -3516,7 +3424,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/smart-buffer": {
        "version": "4.2.0",
-@@ -24423,7 +25336,9 @@
+@@ -25423,7 +26008,9 @@
        "engines": {
          "node": ">= 6.0.0",
          "npm": ">= 3.0.0"
@@ -3527,7 +3435,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/socks": {
        "version": "2.8.5",
-@@ -24437,7 +25352,9 @@
+@@ -25437,7 +26024,9 @@
        "engines": {
          "node": ">= 10.0.0",
          "npm": ">= 3.0.0"
@@ -3538,7 +3446,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/socks-proxy-agent": {
        "version": "8.0.5",
-@@ -24451,7 +25368,9 @@
+@@ -25451,7 +26040,9 @@
        },
        "engines": {
          "node": ">= 14"
@@ -3549,7 +3457,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/spdx-correct": {
        "version": "3.2.0",
-@@ -24461,7 +25380,9 @@
+@@ -25461,7 +26052,9 @@
        "dependencies": {
          "spdx-expression-parse": "^3.0.0",
          "spdx-license-ids": "^3.0.0"
@@ -3560,7 +3468,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/spdx-correct/node_modules/spdx-expression-parse": {
        "version": "3.0.1",
-@@ -24471,13 +25392,17 @@
+@@ -25471,13 +26064,17 @@
        "dependencies": {
          "spdx-exceptions": "^2.1.0",
          "spdx-license-ids": "^3.0.0"
@@ -3580,7 +3488,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/spdx-expression-parse": {
        "version": "4.0.0",
-@@ -24487,19 +25412,25 @@
+@@ -25487,19 +26084,25 @@
        "dependencies": {
          "spdx-exceptions": "^2.1.0",
          "spdx-license-ids": "^3.0.0"
@@ -3609,7 +3517,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/ssri": {
        "version": "12.0.0",
-@@ -24511,7 +25442,9 @@
+@@ -25511,7 +26114,9 @@
        },
        "engines": {
          "node": "^18.17.0 || >=20.5.0"
@@ -3620,7 +3528,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/string-width": {
        "version": "4.2.3",
-@@ -24525,7 +25458,9 @@
+@@ -25525,7 +26130,9 @@
        },
        "engines": {
          "node": ">=8"
@@ -3631,7 +3539,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/string-width-cjs": {
        "name": "string-width",
-@@ -24540,7 +25475,9 @@
+@@ -25540,7 +26147,9 @@
        },
        "engines": {
          "node": ">=8"
@@ -3642,7 +3550,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/strip-ansi": {
        "version": "6.0.1",
-@@ -24552,7 +25489,9 @@
+@@ -25552,7 +26161,9 @@
        },
        "engines": {
          "node": ">=8"
@@ -3653,7 +3561,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/strip-ansi-cjs": {
        "name": "strip-ansi",
-@@ -24565,7 +25504,9 @@
+@@ -25565,7 +26176,9 @@
        },
        "engines": {
          "node": ">=8"
@@ -3664,7 +3572,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/supports-color": {
        "version": "9.4.0",
-@@ -24577,7 +25518,9 @@
+@@ -25577,7 +26190,9 @@
        },
        "funding": {
          "url": "https://github.com/chalk/supports-color?sponsor=1"
@@ -3675,7 +3583,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/tar": {
        "version": "6.2.1",
-@@ -24594,7 +25537,9 @@
+@@ -25594,7 +26209,9 @@
        },
        "engines": {
          "node": ">=10"
@@ -3686,7 +3594,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/tar/node_modules/fs-minipass": {
        "version": "2.1.0",
-@@ -24606,7 +25551,9 @@
+@@ -25606,7 +26223,9 @@
        },
        "engines": {
          "node": ">= 8"
@@ -3697,7 +3605,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/tar/node_modules/fs-minipass/node_modules/minipass": {
        "version": "3.3.6",
-@@ -24618,7 +25565,9 @@
+@@ -25618,7 +26237,9 @@
        },
        "engines": {
          "node": ">=8"
@@ -3708,7 +3616,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/tar/node_modules/minipass": {
        "version": "5.0.0",
-@@ -24627,7 +25576,9 @@
+@@ -25627,7 +26248,9 @@
        "license": "ISC",
        "engines": {
          "node": ">=8"
@@ -3719,7 +3627,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/tar/node_modules/minizlib": {
        "version": "2.1.2",
-@@ -24640,7 +25591,9 @@
+@@ -25640,7 +26263,9 @@
        },
        "engines": {
          "node": ">= 8"
@@ -3730,7 +3638,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/tar/node_modules/minizlib/node_modules/minipass": {
        "version": "3.3.6",
-@@ -24652,19 +25605,25 @@
+@@ -25652,19 +26277,25 @@
        },
        "engines": {
          "node": ">=8"
@@ -3759,7 +3667,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/tinyglobby": {
        "version": "0.2.14",
-@@ -24680,7 +25639,9 @@
+@@ -25680,7 +26311,9 @@
        },
        "funding": {
          "url": "https://github.com/sponsors/SuperchupuDev"
@@ -3770,7 +3678,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/tinyglobby/node_modules/fdir": {
        "version": "6.4.6",
-@@ -24694,7 +25655,9 @@
+@@ -25694,7 +26327,9 @@
          "picomatch": {
            "optional": true
          }
@@ -3781,7 +3689,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/tinyglobby/node_modules/picomatch": {
        "version": "4.0.2",
-@@ -24706,7 +25669,9 @@
+@@ -25706,7 +26341,9 @@
        },
        "funding": {
          "url": "https://github.com/sponsors/jonschlinkert"
@@ -3792,7 +3700,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/treeverse": {
        "version": "3.0.0",
-@@ -24715,7 +25680,9 @@
+@@ -25715,7 +26352,9 @@
        "license": "ISC",
        "engines": {
          "node": "^14.17.0 || ^16.13.0 || >=18.0.0"
@@ -3803,7 +3711,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/tuf-js": {
        "version": "3.0.1",
-@@ -24729,7 +25696,9 @@
+@@ -25729,7 +26368,9 @@
        },
        "engines": {
          "node": "^18.17.0 || >=20.5.0"
@@ -3814,7 +3722,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/tuf-js/node_modules/@tufjs/models": {
        "version": "3.0.1",
-@@ -24742,7 +25711,9 @@
+@@ -25742,7 +26383,9 @@
        },
        "engines": {
          "node": "^18.17.0 || >=20.5.0"
@@ -3825,7 +3733,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/unique-filename": {
        "version": "4.0.0",
-@@ -24754,7 +25725,9 @@
+@@ -25754,7 +26397,9 @@
        },
        "engines": {
          "node": "^18.17.0 || >=20.5.0"
@@ -3836,7 +3744,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/unique-slug": {
        "version": "5.0.0",
-@@ -24766,13 +25739,17 @@
+@@ -25766,13 +26411,17 @@
        },
        "engines": {
          "node": "^18.17.0 || >=20.5.0"
@@ -3856,7 +3764,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/validate-npm-package-license": {
        "version": "3.0.4",
-@@ -24782,7 +25759,9 @@
+@@ -25782,7 +26431,9 @@
        "dependencies": {
          "spdx-correct": "^3.0.0",
          "spdx-expression-parse": "^3.0.0"
@@ -3867,7 +3775,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/validate-npm-package-license/node_modules/spdx-expression-parse": {
        "version": "3.0.1",
-@@ -24792,7 +25771,9 @@
+@@ -25792,7 +26443,9 @@
        "dependencies": {
          "spdx-exceptions": "^2.1.0",
          "spdx-license-ids": "^3.0.0"
@@ -3878,7 +3786,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/validate-npm-package-name": {
        "version": "6.0.1",
-@@ -24801,13 +25782,17 @@
+@@ -25801,13 +26454,17 @@
        "license": "ISC",
        "engines": {
          "node": "^18.17.0 || >=20.5.0"
@@ -3898,7 +3806,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/which": {
        "version": "5.0.0",
-@@ -24822,7 +25807,9 @@
+@@ -25822,7 +26479,9 @@
        },
        "engines": {
          "node": "^18.17.0 || >=20.5.0"
@@ -3909,7 +3817,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/which/node_modules/isexe": {
        "version": "3.1.1",
-@@ -24831,7 +25818,9 @@
+@@ -25831,7 +26490,9 @@
        "license": "ISC",
        "engines": {
          "node": ">=16"
@@ -3920,7 +3828,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/wrap-ansi": {
        "version": "8.1.0",
-@@ -24848,7 +25837,9 @@
+@@ -25848,7 +26509,9 @@
        },
        "funding": {
          "url": "https://github.com/chalk/wrap-ansi?sponsor=1"
@@ -3931,7 +3839,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/wrap-ansi-cjs": {
        "name": "wrap-ansi",
-@@ -24866,7 +25857,9 @@
+@@ -25866,7 +26529,9 @@
        },
        "funding": {
          "url": "https://github.com/chalk/wrap-ansi?sponsor=1"
@@ -3942,7 +3850,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/wrap-ansi-cjs/node_modules/ansi-styles": {
        "version": "4.3.0",
-@@ -24881,7 +25874,9 @@
+@@ -25881,7 +26546,9 @@
        },
        "funding": {
          "url": "https://github.com/chalk/ansi-styles?sponsor=1"
@@ -3953,7 +3861,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/wrap-ansi/node_modules/ansi-regex": {
        "version": "6.1.0",
-@@ -24893,13 +25888,17 @@
+@@ -25893,13 +26560,17 @@
        },
        "funding": {
          "url": "https://github.com/chalk/ansi-regex?sponsor=1"
@@ -3973,7 +3881,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/wrap-ansi/node_modules/string-width": {
        "version": "5.1.2",
-@@ -24916,7 +25915,9 @@
+@@ -25916,7 +26587,9 @@
        },
        "funding": {
          "url": "https://github.com/sponsors/sindresorhus"
@@ -3984,7 +3892,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/wrap-ansi/node_modules/strip-ansi": {
        "version": "7.1.0",
-@@ -24931,7 +25932,9 @@
+@@ -25931,7 +26604,9 @@
        },
        "funding": {
          "url": "https://github.com/chalk/strip-ansi?sponsor=1"
@@ -3995,7 +3903,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/npm/node_modules/write-file-atomic": {
        "version": "6.0.0",
-@@ -24944,13 +25947,17 @@
+@@ -25944,13 +26619,17 @@
        },
        "engines": {
          "node": "^18.17.0 || >=20.5.0"
@@ -4015,7 +3923,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/nth-check": {
        "version": "2.1.1",
-@@ -25122,7 +26129,9 @@
+@@ -26122,7 +26801,9 @@
        "license": "ISC",
        "dependencies": {
          "wrappy": "1"
@@ -4026,7 +3934,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/onetime": {
        "version": "5.1.2",
-@@ -25138,6 +26147,19 @@
+@@ -26138,6 +26819,19 @@
          "url": "https://github.com/sponsors/sindresorhus"
        }
      },
@@ -4046,7 +3954,7 @@ index 775acd4..3fbc2c9 100644
      "node_modules/open": {
        "version": "10.2.0",
        "resolved": "https://registry.npmjs.org/open/-/open-10.2.0.tgz",
-@@ -25194,7 +26216,9 @@
+@@ -26194,7 +26888,9 @@
        },
        "engines": {
          "node": ">= 0.8.0"
@@ -4057,7 +3965,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/os-homedir": {
        "version": "1.0.2",
-@@ -25322,7 +26346,9 @@
+@@ -26322,7 +27018,9 @@
        "license": "MIT",
        "engines": {
          "node": ">=8"
@@ -4068,7 +3976,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/p-limit": {
        "version": "3.1.0",
-@@ -25335,7 +26361,9 @@
+@@ -26335,7 +27033,9 @@
        },
        "funding": {
          "url": "https://github.com/sponsors/sindresorhus"
@@ -4079,7 +3987,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/p-locate": {
        "version": "5.0.0",
-@@ -25348,7 +26376,9 @@
+@@ -26348,7 +27048,9 @@
        },
        "funding": {
          "url": "https://github.com/sponsors/sindresorhus"
@@ -4090,7 +3998,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/p-map": {
        "version": "7.0.3",
-@@ -25404,7 +26434,9 @@
+@@ -26404,7 +27106,9 @@
        "license": "MIT",
        "engines": {
          "node": ">=6"
@@ -4101,7 +4009,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/pac-proxy-agent": {
        "version": "7.1.0",
-@@ -25812,7 +26844,9 @@
+@@ -26812,7 +27516,9 @@
        "license": "MIT",
        "engines": {
          "node": ">=8"
@@ -4112,7 +4020,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/path-is-absolute": {
        "version": "1.0.1",
-@@ -25820,7 +26854,9 @@
+@@ -26820,7 +27526,9 @@
        "license": "MIT",
        "engines": {
          "node": ">=0.10.0"
@@ -4123,7 +4031,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/path-is-inside": {
        "version": "1.0.2",
-@@ -25834,11 +26870,15 @@
+@@ -26834,11 +27542,15 @@
        "license": "MIT",
        "engines": {
          "node": ">=8"
@@ -4141,7 +4049,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/path-scurry": {
        "version": "1.11.1",
-@@ -25870,7 +26910,9 @@
+@@ -26870,7 +27582,9 @@
        "license": "MIT",
        "engines": {
          "node": ">=8"
@@ -4152,7 +4060,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/pathe": {
        "version": "2.0.3",
-@@ -25955,7 +26997,9 @@
+@@ -26955,7 +27669,9 @@
        "license": "MIT",
        "engines": {
          "node": ">=4"
@@ -4163,7 +4071,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/pikaday": {
        "version": "1.8.2",
-@@ -26029,7 +27073,9 @@
+@@ -27029,7 +27745,9 @@
        "license": "MIT",
        "engines": {
          "node": ">= 6"
@@ -4174,7 +4082,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/pixelmatch": {
        "version": "7.1.0",
-@@ -26142,7 +27188,9 @@
+@@ -27142,7 +27860,9 @@
        },
        "engines": {
          "node": ">=8"
@@ -4185,7 +4093,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/pkg-dir/node_modules/find-up": {
        "version": "4.1.0",
-@@ -26154,7 +27202,9 @@
+@@ -27154,7 +27874,9 @@
        },
        "engines": {
          "node": ">=8"
@@ -4196,7 +4104,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/pkg-dir/node_modules/locate-path": {
        "version": "5.0.0",
-@@ -26165,7 +27215,9 @@
+@@ -27165,7 +27887,9 @@
        },
        "engines": {
          "node": ">=8"
@@ -4207,7 +4115,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/pkg-dir/node_modules/p-limit": {
        "version": "2.3.0",
-@@ -26179,7 +27231,9 @@
+@@ -27179,7 +27903,9 @@
        },
        "funding": {
          "url": "https://github.com/sponsors/sindresorhus"
@@ -4218,7 +4126,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/pkg-dir/node_modules/p-locate": {
        "version": "4.1.0",
-@@ -26190,7 +27244,9 @@
+@@ -27190,7 +27916,9 @@
        },
        "engines": {
          "node": ">=8"
@@ -4229,7 +4137,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/playwright": {
        "version": "1.56.1",
-@@ -26489,7 +27545,9 @@
+@@ -27489,7 +28217,9 @@
        "license": "MIT",
        "engines": {
          "node": ">= 0.8.0"
@@ -4240,7 +4148,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/prepend-http": {
        "version": "1.0.4",
-@@ -26567,7 +27625,9 @@
+@@ -27567,7 +28297,9 @@
        },
        "funding": {
          "url": "https://github.com/chalk/ansi-styles?sponsor=1"
@@ -4251,7 +4159,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/pretty-ms": {
        "version": "9.0.0",
-@@ -26597,7 +27657,9 @@
+@@ -27597,7 +28329,9 @@
      "node_modules/process-nextick-args": {
        "version": "2.0.1",
        "dev": true,
@@ -4262,7 +4170,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/process-warning": {
        "version": "5.0.0",
-@@ -26670,7 +27732,9 @@
+@@ -27670,7 +28404,9 @@
      },
      "node_modules/proto-list": {
        "version": "1.2.4",
@@ -4273,7 +4181,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/protobufjs": {
        "version": "7.5.0",
-@@ -26770,7 +27834,9 @@
+@@ -27770,7 +28506,9 @@
      },
      "node_modules/proxy-from-env": {
        "version": "1.1.0",
@@ -4284,7 +4192,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/pseudomap": {
        "version": "1.0.2",
-@@ -26938,7 +28004,9 @@
+@@ -27938,7 +28676,9 @@
        "license": "MIT",
        "engines": {
          "node": ">=6"
@@ -4295,7 +4203,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/puppeteer": {
        "version": "24.20.0",
-@@ -27060,7 +28128,9 @@
+@@ -28060,7 +28800,9 @@
            "url": "https://feross.org/support"
          }
        ],
@@ -4306,7 +4214,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/quick-format-unescaped": {
        "version": "4.0.4",
-@@ -27125,7 +28195,9 @@
+@@ -28125,7 +28867,9 @@
        },
        "bin": {
          "rc": "cli.js"
@@ -4317,7 +4225,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/rc/node_modules/ini": {
        "version": "1.3.8",
-@@ -27139,7 +28211,9 @@
+@@ -28139,7 +28883,9 @@
        "license": "MIT",
        "engines": {
          "node": ">=0.10.0"
@@ -4328,7 +4236,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/react": {
        "version": "19.2.0",
-@@ -27277,7 +28351,9 @@
+@@ -28277,7 +29023,9 @@
      "node_modules/react-is": {
        "version": "18.2.0",
        "dev": true,
@@ -4339,7 +4247,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/react-reconciler": {
        "version": "0.33.0",
-@@ -27504,12 +28580,16 @@
+@@ -28504,12 +29252,16 @@
          "safe-buffer": "~5.1.1",
          "string_decoder": "~1.1.1",
          "util-deprecate": "~1.0.1"
@@ -4358,7 +4266,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/readdirp": {
        "version": "3.6.0",
-@@ -27801,14 +28881,18 @@
+@@ -28801,14 +29553,18 @@
        "license": "MIT",
        "engines": {
          "node": ">=0.10.0"
@@ -4379,7 +4287,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/require-in-the-middle": {
        "version": "7.5.1",
-@@ -27861,7 +28945,9 @@
+@@ -28861,7 +29617,9 @@
        },
        "engines": {
          "node": ">=8"
@@ -4390,7 +4298,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/resolve-cwd/node_modules/resolve-from": {
        "version": "5.0.0",
-@@ -27869,7 +28955,9 @@
+@@ -28869,7 +29627,9 @@
        "license": "MIT",
        "engines": {
          "node": ">=8"
@@ -4401,7 +4309,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/resolve-from": {
        "version": "4.0.0",
-@@ -27886,7 +28974,9 @@
+@@ -28886,7 +29646,9 @@
        "license": "MIT",
        "funding": {
          "url": "https://github.com/privatenumber/resolve-pkg-maps?sponsor=1"
@@ -4412,7 +4320,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/resolve-url": {
        "version": "0.2.1",
-@@ -27966,7 +29056,9 @@
+@@ -28966,7 +29728,9 @@
        "engines": {
          "iojs": ">=1.0.0",
          "node": ">=0.10.0"
@@ -4423,7 +4331,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/rfdc": {
        "version": "1.4.1",
-@@ -28260,7 +29352,9 @@
+@@ -29260,7 +30024,9 @@
        "license": "MIT",
        "dependencies": {
          "queue-microtask": "^1.2.2"
@@ -4434,7 +4342,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/rxjs": {
        "version": "7.8.1",
-@@ -28314,7 +29408,9 @@
+@@ -29314,7 +30080,9 @@
            "url": "https://feross.org/support"
          }
        ],
@@ -4445,7 +4353,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/safe-push-apply": {
        "version": "1.0.0",
-@@ -28909,14 +30005,18 @@
+@@ -29909,14 +30677,18 @@
        },
        "engines": {
          "node": ">=8"
@@ -4466,7 +4374,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/shell-quote": {
        "version": "1.8.1",
-@@ -29013,7 +30113,9 @@
+@@ -30013,7 +30785,9 @@
      },
      "node_modules/signal-exit": {
        "version": "3.0.7",
@@ -4477,7 +4385,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/signale": {
        "version": "1.4.0",
-@@ -29128,7 +30230,9 @@
+@@ -30128,7 +30902,9 @@
            "url": "https://feross.org/support"
          }
        ],
@@ -4488,7 +4396,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/simple-get": {
        "version": "4.0.1",
-@@ -29151,7 +30255,9 @@
+@@ -30151,7 +30927,9 @@
          "decompress-response": "^6.0.0",
          "once": "^1.3.1",
          "simple-concat": "^1.0.0"
@@ -4499,7 +4407,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/simple-git": {
        "version": "3.28.0",
-@@ -29245,7 +30351,9 @@
+@@ -30245,7 +31023,9 @@
        "license": "MIT",
        "engines": {
          "node": ">=8"
@@ -4510,7 +4418,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/slice-ansi": {
        "version": "7.1.0",
-@@ -29426,7 +30534,9 @@
+@@ -30426,7 +31206,9 @@
        "license": "BSD-3-Clause",
        "engines": {
          "node": ">=0.10.0"
@@ -4521,7 +4429,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/source-map-js": {
        "version": "1.2.1",
-@@ -29525,12 +30635,16 @@
+@@ -30525,12 +31307,16 @@
        "license": "ISC",
        "engines": {
          "node": ">= 10.x"
@@ -4540,7 +4448,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/ssh-config": {
        "version": "5.0.4",
-@@ -29546,14 +30660,18 @@
+@@ -30546,14 +31332,18 @@
        },
        "engines": {
          "node": ">=10"
@@ -4561,7 +4469,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/stackback": {
        "version": "0.0.2",
-@@ -29786,11 +30904,15 @@
+@@ -30682,11 +31472,15 @@
        "license": "MIT",
        "dependencies": {
          "safe-buffer": "~5.1.0"
@@ -4579,7 +4487,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/string-argv": {
        "version": "0.3.2",
-@@ -29824,7 +30946,9 @@
+@@ -30720,7 +31514,9 @@
        },
        "engines": {
          "node": ">=8"
@@ -4590,7 +4498,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/string-width-cjs": {
        "name": "string-width",
-@@ -29907,7 +31031,9 @@
+@@ -30803,7 +31599,9 @@
        },
        "engines": {
          "node": ">=8"
@@ -4601,7 +4509,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/strip-ansi-cjs": {
        "name": "strip-ansi",
-@@ -29973,7 +31099,9 @@
+@@ -30869,7 +31667,9 @@
        },
        "funding": {
          "url": "https://github.com/sponsors/sindresorhus"
@@ -4611,8 +4519,8 @@ index 775acd4..3fbc2c9 100644
 +      "integrity": "sha512-6fPc+R4ihwqP6N/aIv2f1gMH8lOVtWQHoqC4yK6oSDVVocumAsfCqjkXnqiYMhmMwS/mEHLp7Vehlt3ql6lEig=="
      },
      "node_modules/strip-literal": {
-       "version": "3.0.0",
-@@ -30123,7 +31251,9 @@
+       "version": "3.1.0",
+@@ -31019,7 +31819,9 @@
        },
        "engines": {
          "node": ">=8"
@@ -4623,7 +4531,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/supports-hyperlinks": {
        "version": "3.1.0",
-@@ -30148,7 +31278,9 @@
+@@ -31044,7 +31846,9 @@
        },
        "funding": {
          "url": "https://github.com/sponsors/ljharb"
@@ -4634,7 +4542,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/symbol-tree": {
        "version": "3.2.4",
-@@ -30304,7 +31436,9 @@
+@@ -31200,7 +32004,9 @@
        "dependencies": {
          "debug": "4.3.1",
          "is2": "^2.0.6"
@@ -4645,7 +4553,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/tcp-port-used/node_modules/debug": {
        "version": "4.3.1",
-@@ -30320,7 +31454,9 @@
+@@ -31216,7 +32022,9 @@
          "supports-color": {
            "optional": true
          }
@@ -4656,7 +4564,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/temp-dir": {
        "version": "3.0.0",
-@@ -30328,7 +31464,9 @@
+@@ -31224,7 +32032,9 @@
        "license": "MIT",
        "engines": {
          "node": ">=14.16"
@@ -4667,7 +4575,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/tempfile": {
        "version": "5.0.0",
-@@ -30342,7 +31480,9 @@
+@@ -31238,7 +32048,9 @@
        },
        "funding": {
          "url": "https://github.com/sponsors/sindresorhus"
@@ -4678,7 +4586,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/tempy": {
        "version": "3.1.0",
-@@ -30531,7 +31671,9 @@
+@@ -31427,7 +32239,9 @@
        },
        "engines": {
          "node": ">=8"
@@ -4689,7 +4597,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/test-exclude/node_modules/brace-expansion": {
        "version": "1.1.11",
-@@ -30812,7 +31954,9 @@
+@@ -31708,7 +32522,9 @@
      },
      "node_modules/tr46": {
        "version": "0.0.3",
@@ -4700,7 +4608,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/traverse": {
        "version": "0.6.8",
-@@ -31143,7 +32287,9 @@
+@@ -32081,7 +32897,9 @@
        },
        "engines": {
          "node": ">= 0.8.0"
@@ -4711,7 +4619,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/type-detect": {
        "version": "4.0.8",
-@@ -31596,7 +32742,9 @@
+@@ -32534,7 +33352,9 @@
        "license": "MIT",
        "engines": {
          "node": ">= 10.0.0"
@@ -4722,7 +4630,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/unpipe": {
        "version": "1.0.0",
-@@ -31814,7 +32962,9 @@
+@@ -32752,7 +33572,9 @@
        "license": "BSD-2-Clause",
        "dependencies": {
          "punycode": "^2.1.0"
@@ -4733,7 +4641,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/urix": {
        "version": "0.1.0",
-@@ -31855,7 +33005,9 @@
+@@ -32803,7 +33625,9 @@
      },
      "node_modules/util-deprecate": {
        "version": "1.0.2",
@@ -4744,7 +4652,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/uuid": {
        "version": "10.0.0",
-@@ -32533,7 +33685,9 @@
+@@ -33515,7 +34339,9 @@
        },
        "bin": {
          "installServerIntoExtension": "bin/installServerIntoExtension"
@@ -4755,7 +4663,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/vscode-languageserver-protocol": {
        "version": "3.17.5",
-@@ -32541,7 +33695,9 @@
+@@ -33523,7 +34349,9 @@
        "dependencies": {
          "vscode-jsonrpc": "8.2.0",
          "vscode-languageserver-types": "3.17.5"
@@ -4766,7 +4674,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/vscode-languageserver-protocol/node_modules/vscode-jsonrpc": {
        "version": "8.2.0",
-@@ -32559,7 +33715,9 @@
+@@ -33541,7 +34369,9 @@
      },
      "node_modules/vscode-languageserver-types": {
        "version": "3.17.5",
@@ -4777,7 +4685,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/vscode-uri": {
        "version": "3.1.0",
-@@ -33072,7 +34230,9 @@
+@@ -34054,7 +34884,9 @@
      },
      "node_modules/webidl-conversions": {
        "version": "3.0.1",
@@ -4788,7 +4696,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/webpack-sources": {
        "version": "3.3.3",
-@@ -33118,7 +34278,9 @@
+@@ -34100,7 +34932,9 @@
        "dependencies": {
          "tr46": "~0.0.3",
          "webidl-conversions": "^3.0.0"
@@ -4799,7 +4707,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/which": {
        "version": "2.0.2",
-@@ -33131,7 +34293,9 @@
+@@ -34113,7 +34947,9 @@
        },
        "engines": {
          "node": ">= 8"
@@ -4810,7 +4718,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/which-boxed-primitive": {
        "version": "1.1.1",
-@@ -33207,6 +34371,16 @@
+@@ -34189,6 +35025,16 @@
          "url": "https://github.com/sponsors/ljharb"
        }
      },
@@ -4827,7 +4735,7 @@ index 775acd4..3fbc2c9 100644
      "node_modules/which-typed-array": {
        "version": "1.1.19",
        "resolved": "https://registry.npmjs.org/which-typed-array/-/which-typed-array-1.1.19.tgz",
-@@ -33353,7 +34527,9 @@
+@@ -34335,7 +35181,9 @@
        },
        "funding": {
          "url": "https://github.com/chalk/wrap-ansi?sponsor=1"
@@ -4838,7 +4746,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/wrap-ansi-cjs": {
        "name": "wrap-ansi",
-@@ -33374,7 +34550,9 @@
+@@ -34356,7 +35204,9 @@
      },
      "node_modules/wrappy": {
        "version": "1.0.2",
@@ -4849,7 +4757,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/write-file-atomic": {
        "version": "4.0.2",
-@@ -33386,7 +34564,9 @@
+@@ -34368,7 +35218,9 @@
        },
        "engines": {
          "node": "^12.13.0 || ^14.15.0 || >=16.0.0"
@@ -4860,7 +4768,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/ws": {
        "version": "8.18.3",
-@@ -33438,7 +34618,9 @@
+@@ -34420,7 +35272,9 @@
      "node_modules/xml": {
        "version": "1.0.1",
        "dev": true,
@@ -4871,7 +4779,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/xml-name-validator": {
        "version": "4.0.0",
-@@ -33478,7 +34660,9 @@
+@@ -34460,7 +35314,9 @@
        "license": "ISC",
        "engines": {
          "node": ">=10"
@@ -4882,7 +4790,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/yallist": {
        "version": "2.1.2",
-@@ -33512,14 +34696,18 @@
+@@ -34494,14 +35350,18 @@
        },
        "engines": {
          "node": ">=12"
@@ -4903,7 +4811,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/yargs-unparser": {
        "version": "2.0.0",
-@@ -33552,7 +34740,9 @@
+@@ -34534,7 +35394,9 @@
        "license": "ISC",
        "engines": {
          "node": ">=12"
@@ -4914,7 +4822,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/yauzl": {
        "version": "2.10.0",
-@@ -33582,7 +34772,9 @@
+@@ -34564,7 +35426,9 @@
        },
        "funding": {
          "url": "https://github.com/sponsors/sindresorhus"
@@ -4925,26 +4833,7 @@ index 775acd4..3fbc2c9 100644
      },
      "node_modules/yoctocolors": {
        "version": "2.0.0",
-@@ -33714,14 +34906,14 @@
-       }
-     },
-     "packages/cli/node_modules/commander": {
--      "version": "14.0.1",
--      "resolved": "https://registry.npmjs.org/commander/-/commander-14.0.1.tgz",
--      "integrity": "sha512-2JkV3gUZUVrbNA+1sjBOYLsMZ5cEEl8GTFP2a4AVz5hvasAMCQ1D2l2le/cX+pV4N6ZU17zjUahLpIXRrnWL8A==",
-+      "version": "14.0.2",
-       "dev": true,
-       "license": "MIT",
-       "engines": {
-         "node": ">=20"
--      }
-+      },
-+      "resolved": "https://registry.npmjs.org/commander/-/commander-14.0.2.tgz",
-+      "integrity": "sha512-TywoWNNRbhoD0BXs1P3ZEScW8W5iKrnbithIl0YH+uCmBd0QpPOA8yc82DS3BIE5Ma6FnBVUsJ7wVUDz4dvOWQ=="
-     },
-     "packages/cli/node_modules/p-queue": {
-       "version": "9.0.0",
-@@ -33821,6 +35013,84 @@
+@@ -34828,6 +35692,84 @@
        "version": "0.0.0",
        "devDependencies": {}
      },
@@ -5029,18 +4918,18 @@ index 775acd4..3fbc2c9 100644
      "packages/lib_ai_configuration": {
        "name": "@gitlab-org/ai-configuration",
        "version": "0.0.0",
-@@ -39663,4 +40933,4 @@
+@@ -40060,4 +41002,4 @@
        }
      }
    }
 -}
 +}
 \ No newline at end of file
-diff --git a/package.json b/package.json
-index 23fcb1c..320272d 100644
---- a/package.json
-+++ b/package.json
-@@ -180,7 +180,8 @@
+diff --git c/package.json i/package.json
+index 97a2104..6002fb9 100644
+--- c/package.json
++++ i/package.json
+@@ -179,7 +179,8 @@
      "ts-node": "^10.9.2",
      "tsx": "^4.20.4",
      "type-fest": "^4.41.0",
@@ -5050,11 +4939,11 @@ index 23fcb1c..320272d 100644
    },
    "scripts": {
      "prepare": "node scripts/git_blame_ignore.mjs && lefthook install",
-diff --git a/packages/extra-deps/package.json b/packages/extra-deps/package.json
+diff --git c/packages/extra-deps/package.json i/packages/extra-deps/package.json
 new file mode 100644
 index 0000000..6099867
 --- /dev/null
-+++ b/packages/extra-deps/package.json
++++ i/packages/extra-deps/package.json
 @@ -0,0 +1,8 @@
 +{
 +  "devDependencies": {
diff --git a/pkgs/by-name/gi/gitlab-duo/package.nix b/pkgs/by-name/gi/gitlab-duo/package.nix
index b684fc7cca56..e20b66d39fa9 100644
--- a/pkgs/by-name/gi/gitlab-duo/package.nix
+++ b/pkgs/by-name/gi/gitlab-duo/package.nix
@@ -11,7 +11,7 @@
 }:
 buildNpmPackage (finalAttrs: {
   pname = "gitlab-duo";
-  version = "8.57.1";
+  version = "8.67.0";
 
   # DOCS https://gitlab.com/gitlab-org/editor-extensions/gitlab-lsp#node-version
   nodejs = nodejs_22;
@@ -21,7 +21,7 @@ buildNpmPackage (finalAttrs: {
     owner = "editor-extensions";
     repo = "gitlab-lsp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-IofCSh9ja3C8WEiksp0pFJ6LZOu86o4VHnwiIUHHgLI=";
+    hash = "sha256-GnL3720MwiWtC7lHA4CrfiZUTeOV+ytWFii16OKGbAM=";
   };
 
   patches = [
@@ -32,14 +32,11 @@ buildNpmPackage (finalAttrs: {
 
   # PATCH: Only build for the current platform, not all targets
   postPatch = ''
-    substituteInPlace packages/cli/scripts/compile_executables.sh \
-      --replace-fail \
-        'SUPPORTED_TARGETS="bun-linux-x64 bun-linux-arm64 bun-windows-x64 bun-darwin-arm64 bun-darwin-x64"' \
-        "SUPPORTED_TARGETS=bun-$TARGET"
+    sed -i 's/SUPPORTED_TARGETS=".\+"/SUPPORTED_TARGETS="bun-$TARGET"/' packages/cli/scripts/compile_executables.sh
   '';
 
   npmFlags = [ "--install-links" ];
-  npmDepsHash = "sha256-dj4TrKMdXgUZr7/0NLT7h8jT3VjobB9KFO8tl/+47rk=";
+  npmDepsHash = "sha256-9b73NGu3GO5Sgus7BZ7WvOaXBvQ3UrW9BUTk6NwH+uY=";
   npmBuildScript = "build:binary";
   npmWorkspace = "@gitlab/duo-cli";
   nativeBuildInputs = [
@@ -79,6 +76,6 @@ buildNpmPackage (finalAttrs: {
     homepage = "https://about.gitlab.com/gitlab-duo/";
     license = lib.licenses.mit;
     mainProgram = "duo";
-    maintainers = with lib.maintainers; [ yajo ];
+    maintainers = with lib.maintainers; [ afontaine ];
   };
 })
diff --git a/pkgs/by-name/gi/gitlab-duo/update.sh b/pkgs/by-name/gi/gitlab-duo/update.sh
index 33aff62cfadc..5d1148543a0e 100755
--- a/pkgs/by-name/gi/gitlab-duo/update.sh
+++ b/pkgs/by-name/gi/gitlab-duo/update.sh
@@ -38,7 +38,7 @@ commander_version=$(jaq -r '.packages["packages/cli"].devDependencies.commander'
 commander_version="${commander_version/^}"
 # Sync locked version and remove URL and hash, so they are fixed later
 jaq -i --arg ver "$commander_version" \
-  '.packages["packages/cli/node_modules/commander"].version = $ver | del(.packages["packages/cli/node_modules/commander"].integrity, .packages["packages/cli/node_modules/commander"].resolved)' \
+  '.packages["node_modules/commander"].version = $ver | del(.packages["node_modules/commander"].integrity, .packages["node_modules/commander"].resolved)' \
   ./package-lock.json
 
 npm install --package-lock-only --ignore-scripts
