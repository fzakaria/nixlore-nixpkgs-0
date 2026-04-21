From: "Andrew Fontaine" <andrew@afontaine.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gitlab-duo: 8.67.0 -> 8.89.0
Date: Tue, 21 Apr 2026 01:16:50 +0000
Message-ID: <511943.patch.c48488e0d011@nixpkgs.nixlore.dev>
In-Reply-To: <511943@nixpkgs.nixlore.dev>
References: <511943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511943/commits/c48488e0d011fca8d8061199aae314d6dba94199
X-GitHub-Login: afontaine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Add ripgrep to the PATH for code search tool path
- Add SUPPORTED_TARGETS env to only build required package
- Add nodejs to upgrade script for npm
- Add --no-ext-diff to upgrade script to ensure well-formed patches
---
 .../gi/gitlab-duo/missing-hashes.patch        | 1556 +++++++----------
 pkgs/by-name/gi/gitlab-duo/package.nix        |   18 +-
 pkgs/by-name/gi/gitlab-duo/update.sh          |    4 +-
 3 files changed, 628 insertions(+), 950 deletions(-)

diff --git a/pkgs/by-name/gi/gitlab-duo/missing-hashes.patch b/pkgs/by-name/gi/gitlab-duo/missing-hashes.patch
index 91e8dfa0cf9a..b6718bdca087 100644
--- a/pkgs/by-name/gi/gitlab-duo/missing-hashes.patch
+++ b/pkgs/by-name/gi/gitlab-duo/missing-hashes.patch
@@ -1,16 +1,16 @@
 diff --git c/package-lock.json i/package-lock.json
-index 5607a09..44ec9a4 100644
+index 342d56e..b6d464b 100644
 --- c/package-lock.json
 +++ i/package-lock.json
-@@ -146,6 +146,7 @@
-         "eslint-formatter-gitlab": "^6.0.1",
+@@ -152,6 +152,7 @@
+         "eslint-import-resolver-typescript": "^4.4.4",
          "eslint-plugin-import": "^2.32.0",
          "execa": "^9.3.1",
 +        "extra-deps": "workspace:*",
          "fs-extra": "^11.3.2",
          "http-server": "^14.1.1",
          "ink": "^6.5.1",
-@@ -219,7 +220,9 @@
+@@ -225,7 +226,9 @@
        "license": "MIT",
        "engines": {
          "node": ">=0.10.0"
@@ -21,7 +21,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/@adobe/css-tools": {
        "version": "4.4.4",
-@@ -524,18 +527,24 @@
+@@ -557,18 +560,24 @@
        "license": "ISC",
        "dependencies": {
          "yallist": "^3.0.2"
@@ -49,7 +49,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/@babel/helper-create-class-features-plugin": {
        "version": "7.27.1",
-@@ -563,7 +572,9 @@
+@@ -596,7 +605,9 @@
        "license": "ISC",
        "bin": {
          "semver": "bin/semver.js"
@@ -60,7 +60,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/@babel/helper-create-regexp-features-plugin": {
        "version": "7.27.1",
-@@ -587,7 +598,9 @@
+@@ -620,7 +631,9 @@
        "license": "ISC",
        "bin": {
          "semver": "bin/semver.js"
@@ -71,7 +71,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/@babel/helper-define-polyfill-provider": {
        "version": "0.6.3",
-@@ -899,7 +912,9 @@
+@@ -932,7 +945,9 @@
        },
        "peerDependencies": {
          "@babel/core": "^7.0.0-0"
@@ -82,7 +82,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/@babel/plugin-syntax-async-generators": {
        "version": "7.8.4",
-@@ -910,7 +925,9 @@
+@@ -943,7 +958,9 @@
        },
        "peerDependencies": {
          "@babel/core": "^7.0.0-0"
@@ -93,7 +93,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/@babel/plugin-syntax-bigint": {
        "version": "7.8.3",
-@@ -921,7 +938,9 @@
+@@ -954,7 +971,9 @@
        },
        "peerDependencies": {
          "@babel/core": "^7.0.0-0"
@@ -104,7 +104,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/@babel/plugin-syntax-class-properties": {
        "version": "7.12.13",
-@@ -932,7 +951,9 @@
+@@ -965,7 +984,9 @@
        },
        "peerDependencies": {
          "@babel/core": "^7.0.0-0"
@@ -115,7 +115,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/@babel/plugin-syntax-decorators": {
        "version": "7.27.1",
-@@ -989,7 +1010,9 @@
+@@ -1022,7 +1043,9 @@
        },
        "peerDependencies": {
          "@babel/core": "^7.0.0-0"
@@ -126,7 +126,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/@babel/plugin-syntax-json-strings": {
        "version": "7.8.3",
-@@ -1000,7 +1023,9 @@
+@@ -1033,7 +1056,9 @@
        },
        "peerDependencies": {
          "@babel/core": "^7.0.0-0"
@@ -137,7 +137,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/@babel/plugin-syntax-jsx": {
        "version": "7.27.1",
-@@ -1027,7 +1052,9 @@
+@@ -1060,7 +1085,9 @@
        },
        "peerDependencies": {
          "@babel/core": "^7.0.0-0"
@@ -148,7 +148,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/@babel/plugin-syntax-nullish-coalescing-operator": {
        "version": "7.8.3",
-@@ -1038,7 +1065,9 @@
+@@ -1071,7 +1098,9 @@
        },
        "peerDependencies": {
          "@babel/core": "^7.0.0-0"
@@ -159,7 +159,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/@babel/plugin-syntax-numeric-separator": {
        "version": "7.10.4",
-@@ -1049,7 +1078,9 @@
+@@ -1082,7 +1111,9 @@
        },
        "peerDependencies": {
          "@babel/core": "^7.0.0-0"
@@ -170,7 +170,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/@babel/plugin-syntax-object-rest-spread": {
        "version": "7.8.3",
-@@ -1060,7 +1091,9 @@
+@@ -1093,7 +1124,9 @@
        },
        "peerDependencies": {
          "@babel/core": "^7.0.0-0"
@@ -181,7 +181,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/@babel/plugin-syntax-optional-catch-binding": {
        "version": "7.8.3",
-@@ -1071,7 +1104,9 @@
+@@ -1104,7 +1137,9 @@
        },
        "peerDependencies": {
          "@babel/core": "^7.0.0-0"
@@ -192,7 +192,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/@babel/plugin-syntax-optional-chaining": {
        "version": "7.8.3",
-@@ -1082,7 +1117,9 @@
+@@ -1115,7 +1150,9 @@
        },
        "peerDependencies": {
          "@babel/core": "^7.0.0-0"
@@ -203,7 +203,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/@babel/plugin-syntax-top-level-await": {
        "version": "7.14.5",
-@@ -1096,7 +1133,9 @@
+@@ -1129,7 +1166,9 @@
        },
        "peerDependencies": {
          "@babel/core": "^7.0.0-0"
@@ -214,7 +214,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/@babel/plugin-syntax-typescript": {
        "version": "7.27.1",
-@@ -1126,7 +1165,9 @@
+@@ -1159,7 +1198,9 @@
        },
        "peerDependencies": {
          "@babel/core": "^7.0.0"
@@ -225,7 +225,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/@babel/plugin-transform-arrow-functions": {
        "version": "7.27.1",
-@@ -1264,7 +1305,9 @@
+@@ -1297,7 +1338,9 @@
        "license": "MIT",
        "engines": {
          "node": ">=4"
@@ -236,7 +236,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/@babel/plugin-transform-computed-properties": {
        "version": "7.27.1",
-@@ -4152,7 +4195,9 @@
+@@ -4269,7 +4312,9 @@
        "funding": {
          "type": "github",
          "url": "https://github.com/sponsors/nzakas"
@@ -247,7 +247,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/@humanwhocodes/object-schema": {
        "version": "2.0.3",
-@@ -4443,7 +4488,9 @@
+@@ -4539,7 +4584,9 @@
        },
        "engines": {
          "node": ">=8"
@@ -258,7 +258,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/@istanbuljs/load-nyc-config/node_modules/argparse": {
        "version": "1.0.10",
-@@ -4451,7 +4498,9 @@
+@@ -4547,7 +4594,9 @@
        "license": "MIT",
        "dependencies": {
          "sprintf-js": "~1.0.2"
@@ -269,7 +269,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/@istanbuljs/load-nyc-config/node_modules/camelcase": {
        "version": "5.3.1",
-@@ -4459,7 +4508,9 @@
+@@ -4555,7 +4604,9 @@
        "license": "MIT",
        "engines": {
          "node": ">=6"
@@ -280,7 +280,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/@istanbuljs/load-nyc-config/node_modules/find-up": {
        "version": "4.1.0",
-@@ -4471,7 +4522,9 @@
+@@ -4567,7 +4618,9 @@
        },
        "engines": {
          "node": ">=8"
@@ -290,19 +290,8 @@ index 5607a09..44ec9a4 100644
 +      "integrity": "sha512-PpOwAdQ/YlXQ2vj8a3h8IipDuYRi3wceVQQGYWxNINccq40Anw7BlsEXCMbt1Zt+OLA6Fq9suIpIWD0OsnISlw=="
      },
      "node_modules/@istanbuljs/load-nyc-config/node_modules/js-yaml": {
-       "version": "3.14.1",
-@@ -4483,7 +4536,9 @@
-       },
-       "bin": {
-         "js-yaml": "bin/js-yaml.js"
--      }
-+      },
-+      "resolved": "https://registry.npmjs.org/js-yaml/-/js-yaml-3.14.1.tgz",
-+      "integrity": "sha512-okMH7OXXJ7YrN9Ok3/SXrnu4iX9yOk+25nqX4imS2npuvTYDmo/QEZoqwZkYaIDk3jVvBOTOIEgEhaLOynBS9g=="
-     },
-     "node_modules/@istanbuljs/load-nyc-config/node_modules/locate-path": {
-       "version": "5.0.0",
-@@ -4494,7 +4549,9 @@
+       "version": "3.14.2",
+@@ -4592,7 +4645,9 @@
        },
        "engines": {
          "node": ">=8"
@@ -313,7 +302,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/@istanbuljs/load-nyc-config/node_modules/p-limit": {
        "version": "2.3.0",
-@@ -4508,7 +4565,9 @@
+@@ -4606,7 +4661,9 @@
        },
        "funding": {
          "url": "https://github.com/sponsors/sindresorhus"
@@ -324,7 +313,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/@istanbuljs/load-nyc-config/node_modules/p-locate": {
        "version": "4.1.0",
-@@ -4519,7 +4578,9 @@
+@@ -4617,7 +4674,9 @@
        },
        "engines": {
          "node": ">=8"
@@ -335,7 +324,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/@istanbuljs/load-nyc-config/node_modules/resolve-from": {
        "version": "5.0.0",
-@@ -4527,7 +4588,9 @@
+@@ -4625,7 +4684,9 @@
        "license": "MIT",
        "engines": {
          "node": ">=8"
@@ -346,7 +335,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/@istanbuljs/schema": {
        "version": "0.1.3",
-@@ -4535,7 +4598,9 @@
+@@ -4633,7 +4694,9 @@
        "license": "MIT",
        "engines": {
          "node": ">=8"
@@ -357,7 +346,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/@jest/console": {
        "version": "29.7.0",
-@@ -4942,7 +5007,9 @@
+@@ -5040,7 +5103,9 @@
        "license": "MIT",
        "engines": {
          "node": ">=6.0.0"
@@ -368,7 +357,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/@jridgewell/sourcemap-codec": {
        "version": "1.5.5",
-@@ -5258,14 +5325,18 @@
+@@ -5323,14 +5388,18 @@
        },
        "engines": {
          "node": ">= 8"
@@ -389,7 +378,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/@nodelib/fs.walk": {
        "version": "1.2.8",
-@@ -5276,7 +5347,9 @@
+@@ -5341,7 +5410,9 @@
        },
        "engines": {
          "node": ">= 8"
@@ -400,7 +389,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/@octokit/auth-token": {
        "version": "5.1.1",
-@@ -8232,7 +8305,9 @@
+@@ -8561,7 +8632,9 @@
        "dependencies": {
          "@emnapi/wasi-threads": "1.1.0",
          "tslib": "^2.4.0"
@@ -411,7 +400,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/@tailwindcss/oxide-wasm32-wasi/node_modules/@emnapi/runtime": {
        "version": "1.7.1",
-@@ -8242,7 +8317,9 @@
+@@ -8571,7 +8644,9 @@
        "optional": true,
        "dependencies": {
          "tslib": "^2.4.0"
@@ -422,7 +411,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/@tailwindcss/oxide-wasm32-wasi/node_modules/@emnapi/wasi-threads": {
        "version": "1.1.0",
-@@ -8252,7 +8329,9 @@
+@@ -8581,7 +8656,9 @@
        "optional": true,
        "dependencies": {
          "tslib": "^2.4.0"
@@ -433,7 +422,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/@tailwindcss/oxide-wasm32-wasi/node_modules/@napi-rs/wasm-runtime": {
        "version": "1.1.0",
-@@ -8264,7 +8343,9 @@
+@@ -8593,7 +8670,9 @@
          "@emnapi/core": "^1.7.1",
          "@emnapi/runtime": "^1.7.1",
          "@tybys/wasm-util": "^0.10.1"
@@ -444,7 +433,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/@tailwindcss/oxide-wasm32-wasi/node_modules/@tybys/wasm-util": {
        "version": "0.10.1",
-@@ -8274,14 +8355,18 @@
+@@ -8603,14 +8682,18 @@
        "optional": true,
        "dependencies": {
          "tslib": "^2.4.0"
@@ -465,7 +454,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/@tailwindcss/oxide-win32-arm64-msvc": {
        "version": "4.1.18",
-@@ -8455,7 +8540,9 @@
+@@ -9087,7 +9170,9 @@
      },
      "node_modules/@tootallnate/quickjs-emscripten": {
        "version": "0.23.0",
@@ -476,7 +465,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/@ts-stack/markdown": {
        "version": "1.5.0",
-@@ -8674,7 +8761,9 @@
+@@ -9306,7 +9391,9 @@
      "node_modules/@types/istanbul-lib-coverage": {
        "version": "2.0.4",
        "dev": true,
@@ -487,7 +476,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/@types/istanbul-lib-report": {
        "version": "3.0.0",
-@@ -8682,7 +8771,9 @@
+@@ -9314,7 +9401,9 @@
        "license": "MIT",
        "dependencies": {
          "@types/istanbul-lib-coverage": "*"
@@ -498,7 +487,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/@types/istanbul-reports": {
        "version": "3.0.1",
-@@ -8690,7 +8781,9 @@
+@@ -9322,7 +9411,9 @@
        "license": "MIT",
        "dependencies": {
          "@types/istanbul-lib-report": "*"
@@ -509,7 +498,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/@types/jest": {
        "version": "29.5.14",
-@@ -8893,7 +8986,9 @@
+@@ -9557,7 +9648,9 @@
      "node_modules/@types/stack-utils": {
        "version": "2.0.1",
        "dev": true,
@@ -520,7 +509,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/@types/statuses": {
        "version": "2.0.6",
-@@ -8979,7 +9074,9 @@
+@@ -9642,7 +9735,9 @@
      "node_modules/@types/yargs-parser": {
        "version": "21.0.0",
        "dev": true,
@@ -531,7 +520,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/@types/yauzl": {
        "version": "2.10.3",
-@@ -10071,7 +10168,9 @@
+@@ -11038,7 +11133,9 @@
      "node_modules/add-stream": {
        "version": "1.0.0",
        "dev": true,
@@ -542,7 +531,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/agent-base": {
        "version": "6.0.2",
-@@ -10081,7 +10180,9 @@
+@@ -11048,7 +11145,9 @@
        },
        "engines": {
          "node": ">= 6.0.0"
@@ -553,7 +542,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/aggregate-error": {
        "version": "3.1.0",
-@@ -10121,7 +10222,9 @@
+@@ -11089,7 +11188,9 @@
          "ajv": {
            "optional": true
          }
@@ -564,7 +553,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/ajv-formats": {
        "version": "3.0.1",
-@@ -10216,7 +10319,9 @@
+@@ -11184,7 +11285,9 @@
        },
        "funding": {
          "url": "https://github.com/sponsors/sindresorhus"
@@ -575,7 +564,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/ansi-escapes/node_modules/type-fest": {
        "version": "0.21.3",
-@@ -10227,14 +10332,18 @@
+@@ -11195,14 +11298,18 @@
        },
        "funding": {
          "url": "https://github.com/sponsors/sindresorhus"
@@ -596,7 +585,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/ansi-styles": {
        "version": "4.3.0",
-@@ -10247,7 +10356,9 @@
+@@ -11215,7 +11322,9 @@
        },
        "funding": {
          "url": "https://github.com/chalk/ansi-styles?sponsor=1"
@@ -607,7 +596,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/ansis": {
        "version": "4.1.0",
-@@ -10273,7 +10384,9 @@
+@@ -11241,7 +11350,9 @@
        },
        "engines": {
          "node": ">= 8"
@@ -617,8 +606,8 @@ index 5607a09..44ec9a4 100644
 +      "integrity": "sha512-KMReFUr0B4t+D+OBkjR3KYqvocp2XaSzO55UcB6mgQMd3KbcE+mWTyvVV7D/zsdEbNnV6acZUutkiHQXvTr1Rw=="
      },
      "node_modules/anymatch/node_modules/picomatch": {
-       "version": "2.3.1",
-@@ -11040,7 +11153,9 @@
+       "version": "2.3.2",
+@@ -11864,7 +11975,9 @@
        },
        "engines": {
          "node": ">=8"
@@ -629,7 +618,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/babel-plugin-jest-hoist": {
        "version": "29.6.3",
-@@ -11131,7 +11246,9 @@
+@@ -11955,7 +12068,9 @@
        },
        "peerDependencies": {
          "@babel/core": "^7.0.0"
@@ -640,7 +629,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/babel-preset-jest": {
        "version": "29.6.3",
-@@ -11324,7 +11441,9 @@
+@@ -12099,7 +12214,9 @@
      },
      "node_modules/balanced-match": {
        "version": "1.0.2",
@@ -651,18 +640,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/bare-events": {
        "version": "2.6.1",
-@@ -11470,7 +11589,9 @@
-       "license": "MIT",
-       "engines": {
-         "node": ">=10.0.0"
--      }
-+      },
-+      "resolved": "https://registry.npmjs.org/basic-ftp/-/basic-ftp-5.0.3.tgz",
-+      "integrity": "sha512-QHX8HLlncOLpy54mh+k/sWIFd0ThmRqwe9ZjELybGZK+tZ8rUb9VO0saKJUROTbE+KhzDUT7xziGpGrW8Kmd+g=="
-     },
-     "node_modules/before-after-hook": {
-       "version": "3.0.2",
-@@ -12045,7 +12166,9 @@
+@@ -12845,7 +12962,9 @@
        "license": "MIT",
        "engines": {
          "node": ">=6"
@@ -673,7 +651,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/camelcase": {
        "version": "6.3.0",
-@@ -12275,7 +12398,9 @@
+@@ -13076,7 +13195,9 @@
        "license": "MIT",
        "engines": {
          "node": ">=8"
@@ -684,7 +662,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/cjs-module-lexer": {
        "version": "1.2.3",
-@@ -12537,7 +12662,9 @@
+@@ -13338,7 +13459,9 @@
        },
        "engines": {
          "node": ">=12"
@@ -695,7 +673,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/clone": {
        "version": "2.1.2",
-@@ -12626,7 +12753,9 @@
+@@ -13427,7 +13550,9 @@
        },
        "engines": {
          "node": ">=7.0.0"
@@ -706,7 +684,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/color-interpolate": {
        "version": "2.0.0",
-@@ -12640,7 +12769,9 @@
+@@ -13441,7 +13566,9 @@
      },
      "node_modules/color-name": {
        "version": "1.1.4",
@@ -717,7 +695,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/color-parse": {
        "version": "2.0.2",
-@@ -12681,13 +12812,13 @@
+@@ -13482,13 +13609,13 @@
      },
      "node_modules/commander": {
        "version": "14.0.2",
@@ -734,7 +712,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/compare-func": {
        "version": "2.0.0",
-@@ -12804,7 +12935,9 @@
+@@ -13605,7 +13732,9 @@
        "dependencies": {
          "ini": "^1.3.4",
          "proto-list": "~1.2.1"
@@ -745,7 +723,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/config-chain/node_modules/ini": {
        "version": "1.3.8",
-@@ -13168,7 +13301,9 @@
+@@ -13971,7 +14100,9 @@
      },
      "node_modules/convert-source-map": {
        "version": "2.0.0",
@@ -756,7 +734,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/convert-to-spaces": {
        "version": "2.0.1",
-@@ -13236,7 +13371,9 @@
+@@ -14039,7 +14170,9 @@
      "node_modules/core-util-is": {
        "version": "1.0.3",
        "dev": true,
@@ -767,7 +745,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/cors": {
        "version": "2.8.5",
-@@ -13616,7 +13753,9 @@
+@@ -14425,7 +14558,9 @@
        "license": "MIT",
        "engines": {
          "node": ">= 14"
@@ -778,7 +756,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/data-urls": {
        "version": "3.0.2",
-@@ -13828,7 +13967,9 @@
+@@ -14637,7 +14772,9 @@
        },
        "funding": {
          "url": "https://github.com/sponsors/sindresorhus"
@@ -789,7 +767,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/dedent": {
        "version": "1.6.0",
-@@ -13861,12 +14002,16 @@
+@@ -14669,12 +14806,16 @@
        "license": "MIT",
        "engines": {
          "node": ">=4.0.0"
@@ -808,7 +786,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/deepmerge": {
        "version": "4.3.1",
-@@ -14191,7 +14336,9 @@
+@@ -14986,7 +15127,9 @@
        },
        "engines": {
          "node": ">=8"
@@ -819,7 +797,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/dlv": {
        "version": "1.1.3",
-@@ -14537,7 +14684,9 @@
+@@ -15331,7 +15474,9 @@
      },
      "node_modules/emoji-regex": {
        "version": "8.0.0",
@@ -830,7 +808,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/emojilib": {
        "version": "2.4.0",
-@@ -14822,7 +14971,9 @@
+@@ -15611,7 +15756,9 @@
        "license": "MIT",
        "dependencies": {
          "is-arrayish": "^0.2.1"
@@ -841,167 +819,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/error-stack-parser-es": {
        "version": "1.0.5",
-@@ -15058,7 +15209,6 @@
-       "os": [
-         "android"
-       ],
--      "peer": true,
-       "engines": {
-         "node": ">=12"
-       }
-@@ -15075,7 +15225,6 @@
-       "os": [
-         "android"
-       ],
--      "peer": true,
-       "engines": {
-         "node": ">=12"
-       }
-@@ -15092,7 +15241,6 @@
-       "os": [
-         "darwin"
-       ],
--      "peer": true,
-       "engines": {
-         "node": ">=12"
-       }
-@@ -15109,7 +15257,6 @@
-       "os": [
-         "darwin"
-       ],
--      "peer": true,
-       "engines": {
-         "node": ">=12"
-       }
-@@ -15126,7 +15273,6 @@
-       "os": [
-         "freebsd"
-       ],
--      "peer": true,
-       "engines": {
-         "node": ">=12"
-       }
-@@ -15143,7 +15289,6 @@
-       "os": [
-         "freebsd"
-       ],
--      "peer": true,
-       "engines": {
-         "node": ">=12"
-       }
-@@ -15160,7 +15305,6 @@
-       "os": [
-         "linux"
-       ],
--      "peer": true,
-       "engines": {
-         "node": ">=12"
-       }
-@@ -15177,7 +15321,6 @@
-       "os": [
-         "linux"
-       ],
--      "peer": true,
-       "engines": {
-         "node": ">=12"
-       }
-@@ -15194,7 +15337,6 @@
-       "os": [
-         "linux"
-       ],
--      "peer": true,
-       "engines": {
-         "node": ">=12"
-       }
-@@ -15211,7 +15353,6 @@
-       "os": [
-         "linux"
-       ],
--      "peer": true,
-       "engines": {
-         "node": ">=12"
-       }
-@@ -15228,7 +15369,6 @@
-       "os": [
-         "linux"
-       ],
--      "peer": true,
-       "engines": {
-         "node": ">=12"
-       }
-@@ -15245,7 +15385,6 @@
-       "os": [
-         "linux"
-       ],
--      "peer": true,
-       "engines": {
-         "node": ">=12"
-       }
-@@ -15262,7 +15401,6 @@
-       "os": [
-         "linux"
-       ],
--      "peer": true,
-       "engines": {
-         "node": ">=12"
-       }
-@@ -15279,7 +15417,6 @@
-       "os": [
-         "linux"
-       ],
--      "peer": true,
-       "engines": {
-         "node": ">=12"
-       }
-@@ -15296,7 +15433,6 @@
-       "os": [
-         "netbsd"
-       ],
--      "peer": true,
-       "engines": {
-         "node": ">=12"
-       }
-@@ -15329,7 +15465,6 @@
-       "os": [
-         "openbsd"
-       ],
--      "peer": true,
-       "engines": {
-         "node": ">=12"
-       }
-@@ -15346,7 +15481,6 @@
-       "os": [
-         "sunos"
-       ],
--      "peer": true,
-       "engines": {
-         "node": ">=12"
-       }
-@@ -15363,7 +15497,6 @@
-       "os": [
-         "win32"
-       ],
--      "peer": true,
-       "engines": {
-         "node": ">=12"
-       }
-@@ -15380,7 +15513,6 @@
-       "os": [
-         "win32"
-       ],
--      "peer": true,
-       "engines": {
-         "node": ">=12"
-       }
-@@ -15397,7 +15529,6 @@
-       "os": [
-         "win32"
-       ],
--      "peer": true,
-       "engines": {
-         "node": ">=12"
-       }
-@@ -15867,7 +15998,9 @@
+@@ -16635,7 +16782,9 @@
        },
        "funding": {
          "url": "https://github.com/sponsors/sindresorhus"
@@ -1012,7 +830,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/escodegen": {
        "version": "2.1.0",
-@@ -15886,7 +16019,9 @@
+@@ -16654,7 +16803,9 @@
        },
        "optionalDependencies": {
          "source-map": "~0.6.1"
@@ -1023,7 +841,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/eslint": {
        "version": "9.32.0",
-@@ -16478,7 +16613,9 @@
+@@ -17333,7 +17484,9 @@
        },
        "engines": {
          "node": ">=4"
@@ -1034,7 +852,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/esquery": {
        "version": "1.5.0",
-@@ -16489,7 +16626,9 @@
+@@ -17344,7 +17497,9 @@
        },
        "engines": {
          "node": ">=0.10"
@@ -1045,7 +863,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/esrecurse": {
        "version": "4.3.0",
-@@ -16522,7 +16661,9 @@
+@@ -17377,7 +17532,9 @@
        "license": "BSD-2-Clause",
        "engines": {
          "node": ">=0.10.0"
@@ -1056,7 +874,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/etag": {
        "version": "1.8.1",
-@@ -16543,7 +16684,9 @@
+@@ -17398,7 +17555,9 @@
        "license": "MIT",
        "engines": {
          "node": ">=0.8.x"
@@ -1067,7 +885,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/eventsource": {
        "version": "3.0.7",
-@@ -16610,7 +16753,9 @@
+@@ -17465,7 +17624,9 @@
        "dev": true,
        "engines": {
          "node": ">= 0.8.0"
@@ -1078,7 +896,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/expect": {
        "version": "29.7.0",
-@@ -16793,6 +16938,10 @@
+@@ -17513,6 +17674,10 @@
          "node": ">=0.10.0"
        }
      },
@@ -1089,7 +907,7 @@ index 5607a09..44ec9a4 100644
      "node_modules/extract-from-css": {
        "version": "0.4.4",
        "resolved": "https://registry.npmjs.org/extract-from-css/-/extract-from-css-0.4.4.tgz",
-@@ -16851,7 +17000,9 @@
+@@ -17571,7 +17736,9 @@
      },
      "node_modules/fast-deep-equal": {
        "version": "3.1.3",
@@ -1100,7 +918,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/fast-diff": {
        "version": "1.3.0",
-@@ -16890,11 +17041,15 @@
+@@ -17610,12 +17777,16 @@
        },
        "engines": {
          "node": ">= 6"
@@ -1111,6 +929,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/fast-json-stable-stringify": {
        "version": "2.1.0",
+       "dev": true,
 -      "license": "MIT"
 +      "license": "MIT",
 +      "resolved": "https://registry.npmjs.org/fast-json-stable-stringify/-/fast-json-stable-stringify-2.1.0.tgz",
@@ -1118,7 +937,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/fast-json-stringify": {
        "version": "6.0.1",
-@@ -16923,7 +17078,9 @@
+@@ -17644,7 +17815,9 @@
      "node_modules/fast-levenshtein": {
        "version": "2.0.6",
        "dev": true,
@@ -1129,7 +948,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/fast-querystring": {
        "version": "1.1.2",
-@@ -17242,7 +17399,9 @@
+@@ -18005,7 +18178,9 @@
        },
        "funding": {
          "url": "https://github.com/sponsors/sindresorhus"
@@ -1140,7 +959,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/find-up-simple": {
        "version": "1.0.0",
-@@ -17438,7 +17597,9 @@
+@@ -18202,7 +18377,9 @@
        "dependencies": {
          "inherits": "^2.0.1",
          "readable-stream": "^2.0.0"
@@ -1151,7 +970,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/fs-extra": {
        "version": "11.3.2",
-@@ -17457,7 +17618,9 @@
+@@ -18221,7 +18398,9 @@
      },
      "node_modules/fs.realpath": {
        "version": "1.0.0",
@@ -1162,7 +981,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/fsevents": {
        "version": "2.3.3",
-@@ -17468,7 +17631,9 @@
+@@ -18232,7 +18411,9 @@
        ],
        "engines": {
          "node": "^8.16.0 || ^10.6.0 || >=11.0.0"
@@ -1173,7 +992,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/function-bind": {
        "version": "1.1.2",
-@@ -17531,14 +17696,18 @@
+@@ -18295,14 +18476,18 @@
        "license": "MIT",
        "engines": {
          "node": ">=6.9.0"
@@ -1194,7 +1013,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/get-east-asian-width": {
        "version": "1.3.1",
-@@ -17582,7 +17751,9 @@
+@@ -18346,7 +18531,9 @@
        "license": "MIT",
        "engines": {
          "node": ">=8.0.0"
@@ -1205,7 +1024,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/get-proto": {
        "version": "1.0.1",
-@@ -17602,7 +17773,9 @@
+@@ -18366,7 +18553,9 @@
        "license": "MIT",
        "dependencies": {
          "npm-conf": "~1.1.3"
@@ -1216,7 +1035,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/get-stream": {
        "version": "9.0.1",
-@@ -17661,7 +17834,9 @@
+@@ -18426,7 +18615,9 @@
        },
        "engines": {
          "node": ">= 14"
@@ -1227,7 +1046,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/get-uri/node_modules/fs-extra": {
        "version": "8.1.0",
-@@ -17673,21 +17848,27 @@
+@@ -18438,21 +18629,27 @@
        },
        "engines": {
          "node": ">=6 <7 || >=8"
@@ -1258,7 +1077,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/git-log-parser": {
        "version": "1.2.1",
-@@ -17761,7 +17942,9 @@
+@@ -18528,7 +18725,9 @@
        },
        "funding": {
          "url": "https://github.com/sponsors/isaacs"
@@ -1269,7 +1088,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/glob-parent": {
        "version": "6.0.2",
-@@ -17771,7 +17954,9 @@
+@@ -18538,7 +18737,9 @@
        },
        "engines": {
          "node": ">=10.13.0"
@@ -1279,8 +1098,8 @@ index 5607a09..44ec9a4 100644
 +      "integrity": "sha512-XxwI8EOhVQgWp6iDL+3b0r86f4d6AX6zSU55HfB4ydCEuXLXc5FcYeOu+nnGftS4TEju/11rt4KJPTMgbfmv4A=="
      },
      "node_modules/glob/node_modules/brace-expansion": {
-       "version": "1.1.11",
-@@ -17990,12 +18175,16 @@
+       "version": "1.1.14",
+@@ -18759,12 +18960,16 @@
      },
      "node_modules/graceful-fs": {
        "version": "4.2.11",
@@ -1299,7 +1118,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/graphql": {
        "version": "16.11.0",
-@@ -18102,7 +18291,9 @@
+@@ -18872,7 +19077,9 @@
        "license": "MIT",
        "engines": {
          "node": ">=8"
@@ -1310,7 +1129,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/has-property-descriptors": {
        "version": "1.0.2",
-@@ -18330,7 +18521,9 @@
+@@ -19099,7 +19306,9 @@
        },
        "engines": {
          "node": ">= 14"
@@ -1321,7 +1140,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/http-proxy/node_modules/eventemitter3": {
        "version": "4.0.7",
-@@ -18419,7 +18612,9 @@
+@@ -19188,7 +19397,9 @@
        },
        "engines": {
          "node": ">= 6"
@@ -1332,7 +1151,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/human-signals": {
        "version": "8.0.0",
-@@ -18557,7 +18752,9 @@
+@@ -19329,7 +19540,9 @@
        },
        "funding": {
          "url": "https://github.com/sponsors/sindresorhus"
@@ -1343,7 +1162,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/import-meta-resolve": {
        "version": "4.1.0",
-@@ -18575,7 +18772,9 @@
+@@ -19347,7 +19560,9 @@
        "license": "MIT",
        "engines": {
          "node": ">=0.8.19"
@@ -1354,7 +1173,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/indent-string": {
        "version": "4.0.0",
-@@ -18605,11 +18804,15 @@
+@@ -19377,11 +19592,15 @@
        "dependencies": {
          "once": "^1.3.0",
          "wrappy": "1"
@@ -1372,7 +1191,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/ini": {
        "version": "4.1.3",
-@@ -18874,7 +19077,9 @@
+@@ -19646,7 +19865,9 @@
        "license": "MIT",
        "engines": {
          "node": ">=8"
@@ -1383,7 +1202,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/ipaddr.js": {
        "version": "1.9.1",
-@@ -18931,7 +19136,9 @@
+@@ -19703,7 +19924,9 @@
      "node_modules/is-arrayish": {
        "version": "0.2.1",
        "dev": true,
@@ -1394,7 +1213,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/is-async-function": {
        "version": "2.1.1",
-@@ -19180,7 +19387,9 @@
+@@ -19961,7 +20184,9 @@
        "license": "MIT",
        "engines": {
          "node": ">=0.10.0"
@@ -1405,7 +1224,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/is-finalizationregistry": {
        "version": "1.1.1",
-@@ -19216,7 +19425,9 @@
+@@ -19984,7 +20209,9 @@
        "license": "MIT",
        "engines": {
          "node": ">=8"
@@ -1416,7 +1235,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/is-generator-fn": {
        "version": "2.1.0",
-@@ -19254,7 +19465,9 @@
+@@ -20022,7 +20249,9 @@
        },
        "engines": {
          "node": ">=0.10.0"
@@ -1427,7 +1246,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/is-hexadecimal": {
        "version": "1.0.4",
-@@ -19600,7 +19813,9 @@
+@@ -20367,7 +20596,9 @@
      "node_modules/is-url": {
        "version": "1.2.4",
        "dev": true,
@@ -1438,7 +1257,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/is-weakmap": {
        "version": "2.0.2",
-@@ -19697,16 +19912,22 @@
+@@ -20464,16 +20695,22 @@
        },
        "engines": {
          "node": ">=v0.10.0"
@@ -1464,7 +1283,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/isomorphic-git": {
        "version": "1.32.3",
-@@ -19813,7 +20034,9 @@
+@@ -20580,7 +20817,9 @@
        },
        "engines": {
          "node": ">=8"
@@ -1475,7 +1294,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/istanbul-lib-instrument/node_modules/semver": {
        "version": "6.3.1",
-@@ -19821,7 +20044,9 @@
+@@ -20588,7 +20827,9 @@
        "license": "ISC",
        "bin": {
          "semver": "bin/semver.js"
@@ -1486,7 +1305,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/istanbul-lib-report": {
        "version": "3.0.1",
-@@ -20394,7 +20619,9 @@
+@@ -21163,7 +21404,9 @@
        },
        "engines": {
          "node": ">=10.12.0"
@@ -1497,7 +1316,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/jest-junit/node_modules/uuid": {
        "version": "8.3.2",
-@@ -20402,7 +20629,9 @@
+@@ -21171,7 +21414,9 @@
        "license": "MIT",
        "bin": {
          "uuid": "dist/bin/uuid"
@@ -1508,7 +1327,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/jest-leak-detector": {
        "version": "29.7.0",
-@@ -21163,7 +21392,9 @@
+@@ -21946,7 +22191,9 @@
      },
      "node_modules/json-schema-traverse": {
        "version": "1.0.0",
@@ -1517,9 +1336,9 @@ index 5607a09..44ec9a4 100644
 +      "resolved": "https://registry.npmjs.org/json-schema-traverse/-/json-schema-traverse-1.0.0.tgz",
 +      "integrity": "sha512-NM8/P9n3XjXhIZn1lLhkFaACTOURQXjWhV4BA/RnOv8xvgqtqpAX9IO4mRQxSx1Rlo4tqzeqb0sOlruaOy3dug=="
      },
-     "node_modules/json-stable-stringify": {
-       "version": "1.3.0",
-@@ -21187,7 +21418,9 @@
+     "node_modules/json-schema-typed": {
+       "version": "8.0.2",
+@@ -21976,7 +22223,9 @@
      "node_modules/json-stable-stringify-without-jsonify": {
        "version": "1.0.1",
        "dev": true,
@@ -1530,7 +1349,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/json-stable-stringify/node_modules/isarray": {
        "version": "2.0.5",
-@@ -21210,7 +21443,9 @@
+@@ -21999,7 +22248,9 @@
        },
        "engines": {
          "node": ">=6"
@@ -1541,7 +1360,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/jsonfile": {
        "version": "6.1.0",
-@@ -21220,7 +21455,9 @@
+@@ -22009,7 +22260,9 @@
        },
        "optionalDependencies": {
          "graceful-fs": "^4.1.6"
@@ -1552,7 +1371,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/jsonify": {
        "version": "0.0.1",
-@@ -21491,7 +21728,9 @@
+@@ -22280,7 +22533,9 @@
        },
        "engines": {
          "node": ">= 0.8.0"
@@ -1563,7 +1382,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/light-my-request": {
        "version": "6.6.0",
-@@ -21872,7 +22111,9 @@
+@@ -22670,7 +22925,9 @@
        },
        "funding": {
          "url": "https://github.com/sponsors/sindresorhus"
@@ -1573,8 +1392,8 @@ index 5607a09..44ec9a4 100644
 +      "integrity": "sha512-iPZK6eYjbxRu3uB4/WZ3EsEIMJFMqAoopl3R+zuq0UjcAm/MO6KCweDgPfP3elTztoKP3KtnVHxTn2NHBSDVUw=="
      },
      "node_modules/lodash": {
-       "version": "4.17.23",
-@@ -21931,7 +22172,9 @@
+       "version": "4.18.1",
+@@ -22729,7 +22986,9 @@
      "node_modules/lodash.merge": {
        "version": "4.6.2",
        "dev": true,
@@ -1585,7 +1404,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/lodash.uniqby": {
        "version": "4.7.0",
-@@ -22408,14 +22651,18 @@
+@@ -23218,14 +23477,18 @@
      "node_modules/merge-stream": {
        "version": "2.0.0",
        "dev": true,
@@ -1606,7 +1425,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/micromark": {
        "version": "2.11.4",
-@@ -22595,7 +22842,9 @@
+@@ -23405,7 +23668,9 @@
        },
        "funding": {
          "url": "https://github.com/sponsors/sindresorhus"
@@ -1617,7 +1436,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/min-indent": {
        "version": "1.0.1",
-@@ -22626,7 +22875,9 @@
+@@ -23457,7 +23722,9 @@
        "license": "MIT",
        "funding": {
          "url": "https://github.com/sponsors/ljharb"
@@ -1628,7 +1447,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/minimisted": {
        "version": "2.0.1",
-@@ -22718,7 +22969,9 @@
+@@ -23502,7 +23769,9 @@
        },
        "engines": {
          "node": ">=10"
@@ -1638,8 +1457,8 @@ index 5607a09..44ec9a4 100644
 +      "integrity": "sha512-vVqVZQyf3WLx2Shd0qJ9xuvqgAyKPLAiqITEtqW0oIUjzo3PePDd6fW9iFz30ef7Ysp/oiWqbhszeGWW2T6Gzw=="
      },
      "node_modules/mocha": {
-       "version": "11.7.2",
-@@ -22910,7 +23163,9 @@
+       "version": "11.7.5",
+@@ -23696,7 +23965,9 @@
      },
      "node_modules/ms": {
        "version": "2.1.2",
@@ -1650,7 +1469,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/msw": {
        "version": "2.11.2",
-@@ -23041,7 +23296,9 @@
+@@ -23843,7 +24114,9 @@
      "node_modules/natural-compare": {
        "version": "1.4.0",
        "dev": true,
@@ -1661,7 +1480,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/negotiator": {
        "version": "0.6.3",
-@@ -23159,7 +23416,9 @@
+@@ -23962,7 +24235,9 @@
          "encoding": {
            "optional": true
          }
@@ -1672,7 +1491,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/node-html-parser": {
        "version": "6.1.13",
-@@ -23217,7 +23476,9 @@
+@@ -24020,7 +24295,9 @@
        "license": "MIT",
        "engines": {
          "node": ">=0.10.0"
@@ -1683,7 +1502,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/normalize-url": {
        "version": "8.0.1",
-@@ -23401,7 +23662,9 @@
+@@ -24204,7 +24481,9 @@
        },
        "engines": {
          "node": ">=4"
@@ -1694,7 +1513,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/npm-run-path": {
        "version": "5.3.0",
-@@ -23445,7 +23708,9 @@
+@@ -24248,7 +24527,9 @@
        },
        "engines": {
          "node": ">=12"
@@ -1704,15 +1523,15 @@ index 5607a09..44ec9a4 100644
 +      "integrity": "sha512-O8jcjabXaleOG9DQ0+ARXWZBTfnP4WNAqzuiJK7ll44AmxGKv/J2M4TPjxjY3znBCfvBXFzucm1twdyFybFqEA=="
      },
      "node_modules/npm/node_modules/@isaacs/cliui/node_modules/ansi-regex": {
-       "version": "6.1.0",
-@@ -23457,13 +23722,17 @@
+       "version": "6.2.2",
+@@ -24260,13 +24541,17 @@
        },
        "funding": {
          "url": "https://github.com/chalk/ansi-regex?sponsor=1"
 -      }
 +      },
-+      "resolved": "https://registry.npmjs.org/ansi-regex/-/ansi-regex-6.1.0.tgz",
-+      "integrity": "sha512-7HSX4QQb4CspciLpVFwyRe79O3xsIZDDLER21kERQ71oaPodF8jL725AgJMFAYbooIqolJoRLuM81SpeUkpkvA=="
++      "resolved": "https://registry.npmjs.org/ansi-regex/-/ansi-regex-6.2.2.tgz",
++      "integrity": "sha512-Bq3SmSpyFHaWjPk8If9yc6svM8c56dB5BAtW4Qbw5jHTwwXXcTLoRMkpDJp6VL0XzlWaCHTXrkFURMYmD0sLqg=="
      },
      "node_modules/npm/node_modules/@isaacs/cliui/node_modules/emoji-regex": {
        "version": "9.2.2",
@@ -1725,7 +1544,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/npm/node_modules/@isaacs/cliui/node_modules/string-width": {
        "version": "5.1.2",
-@@ -23480,7 +23749,9 @@
+@@ -24283,7 +24568,9 @@
        },
        "funding": {
          "url": "https://github.com/sponsors/sindresorhus"
@@ -1735,19 +1554,19 @@ index 5607a09..44ec9a4 100644
 +      "integrity": "sha512-HnLOCR3vjcY8beoNLtcjZ5/nxn2afmME6lhrDrebokqMap+XbeW8n9TXpPDOqdGK5qcI3oT0GKTW6wC7EMiVqA=="
      },
      "node_modules/npm/node_modules/@isaacs/cliui/node_modules/strip-ansi": {
-       "version": "7.1.0",
-@@ -23495,7 +23766,9 @@
+       "version": "7.2.0",
+@@ -24298,7 +24585,9 @@
        },
        "funding": {
          "url": "https://github.com/chalk/strip-ansi?sponsor=1"
 -      }
 +      },
-+      "resolved": "https://registry.npmjs.org/strip-ansi/-/strip-ansi-7.1.0.tgz",
-+      "integrity": "sha512-iq6eVVI64nQQTRYq2KtEg2d2uU7LElhTJwsH4YzIHZshxlgZms/wIc4VoDQTlG/IvVIrBKG06CrZnp0qv7hkcQ=="
++      "resolved": "https://registry.npmjs.org/strip-ansi/-/strip-ansi-7.2.0.tgz",
++      "integrity": "sha512-yDPMNjp4WyfYBkHnjIRLfca1i6KMyGCtsVgoKe/z1+6vukgaENdgGBZt+ZmKPc4gavvEZ5OgHfHdrazhgNyG7w=="
      },
      "node_modules/npm/node_modules/@isaacs/fs-minipass": {
        "version": "4.0.1",
-@@ -23507,13 +23780,17 @@
+@@ -24310,13 +24599,17 @@
        },
        "engines": {
          "node": ">=18.0.0"
@@ -1767,7 +1586,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/npm/node_modules/@npmcli/agent": {
        "version": "3.0.0",
-@@ -23529,7 +23806,9 @@
+@@ -24332,7 +24625,9 @@
        },
        "engines": {
          "node": "^18.17.0 || >=20.5.0"
@@ -1777,19 +1596,19 @@ index 5607a09..44ec9a4 100644
 +      "integrity": "sha512-S79NdEgDQd/NGCay6TCoVzXSj74skRZIKJcpJjC5lOq34SZzyI6MqtiiWoiVWoVrTcGjNeC4ipbh1VIHlpfF5Q=="
      },
      "node_modules/npm/node_modules/@npmcli/arborist": {
-       "version": "8.0.1",
-@@ -23578,7 +23857,9 @@
+       "version": "8.0.5",
+@@ -24382,7 +24677,9 @@
        },
        "engines": {
          "node": "^18.17.0 || >=20.5.0"
 -      }
 +      },
-+      "resolved": "https://registry.npmjs.org/@npmcli/arborist/-/arborist-8.0.1.tgz",
-+      "integrity": "sha512-ZyJWuvP+SdT7JmHkmtGyElm/MkQZP/i4boJXut6HDgx1tmJc/JZ9OwahRuKD+IyowJcLyB/bbaXtYh+RoTCUuw=="
++      "resolved": "https://registry.npmjs.org/@npmcli/arborist/-/arborist-8.0.5.tgz",
++      "integrity": "sha512-dFby80JSC3e8825FRGRuhOMWFeKFHokz8j8osLOujmjOSKm6smGu/b1/gbgW0lP8d84iMZO+RxpqBbC5KgL6DQ=="
      },
      "node_modules/npm/node_modules/@npmcli/config": {
        "version": "9.0.0",
-@@ -23597,7 +23878,9 @@
+@@ -24401,7 +24698,9 @@
        },
        "engines": {
          "node": "^18.17.0 || >=20.5.0"
@@ -1800,7 +1619,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/npm/node_modules/@npmcli/fs": {
        "version": "4.0.0",
-@@ -23609,7 +23892,9 @@
+@@ -24413,7 +24712,9 @@
        },
        "engines": {
          "node": "^18.17.0 || >=20.5.0"
@@ -1811,7 +1630,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/npm/node_modules/@npmcli/git": {
        "version": "6.0.3",
-@@ -23628,7 +23913,9 @@
+@@ -24432,7 +24733,9 @@
        },
        "engines": {
          "node": "^18.17.0 || >=20.5.0"
@@ -1822,7 +1641,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/npm/node_modules/@npmcli/installed-package-contents": {
        "version": "3.0.0",
-@@ -23644,7 +23931,9 @@
+@@ -24448,7 +24751,9 @@
        },
        "engines": {
          "node": "^18.17.0 || >=20.5.0"
@@ -1833,7 +1652,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/npm/node_modules/@npmcli/map-workspaces": {
        "version": "4.0.2",
-@@ -23659,7 +23948,9 @@
+@@ -24463,7 +24768,9 @@
        },
        "engines": {
          "node": "^18.17.0 || >=20.5.0"
@@ -1844,7 +1663,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/npm/node_modules/@npmcli/metavuln-calculator": {
        "version": "8.0.1",
-@@ -23675,7 +23966,9 @@
+@@ -24479,7 +24786,9 @@
        },
        "engines": {
          "node": "^18.17.0 || >=20.5.0"
@@ -1854,19 +1673,19 @@ index 5607a09..44ec9a4 100644
 +      "integrity": "sha512-WXlJx9cz3CfHSt9W9Opi1PTFc4WZLFomm5O8wekxQZmkyljrBRwATwDxfC9iOXJwYVmfiW1C1dUe0W2aN0UrSg=="
      },
      "node_modules/npm/node_modules/@npmcli/metavuln-calculator/node_modules/pacote": {
-       "version": "20.0.0",
-@@ -23706,7 +23999,9 @@
+       "version": "20.0.1",
+@@ -24510,7 +24819,9 @@
        },
        "engines": {
          "node": "^18.17.0 || >=20.5.0"
 -      }
 +      },
-+      "resolved": "https://registry.npmjs.org/pacote/-/pacote-20.0.0.tgz",
-+      "integrity": "sha512-pRjC5UFwZCgx9kUFDVM9YEahv4guZ1nSLqwmWiLUnDbGsjs+U5w7z6Uc8HNR1a6x8qnu5y9xtGE6D1uAuYz+0A=="
++      "resolved": "https://registry.npmjs.org/pacote/-/pacote-20.0.1.tgz",
++      "integrity": "sha512-jTMLD/QK7JMUKg3g7K3M/DEqIbGm7sxclj12eQYIkL3viutSiefTs26IrqIqgGlFsviF/9dlDUZxnpGvkRXtjw=="
      },
      "node_modules/npm/node_modules/@npmcli/name-from-folder": {
        "version": "3.0.0",
-@@ -23715,7 +24010,9 @@
+@@ -24519,7 +24830,9 @@
        "license": "ISC",
        "engines": {
          "node": "^18.17.0 || >=20.5.0"
@@ -1877,7 +1696,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/npm/node_modules/@npmcli/node-gyp": {
        "version": "4.0.0",
-@@ -23724,7 +24021,9 @@
+@@ -24528,7 +24841,9 @@
        "license": "ISC",
        "engines": {
          "node": "^18.17.0 || >=20.5.0"
@@ -1888,7 +1707,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/npm/node_modules/@npmcli/package-json": {
        "version": "6.2.0",
-@@ -23742,7 +24041,9 @@
+@@ -24546,7 +24861,9 @@
        },
        "engines": {
          "node": "^18.17.0 || >=20.5.0"
@@ -1898,19 +1717,19 @@ index 5607a09..44ec9a4 100644
 +      "integrity": "sha512-rCNLSB/JzNvot0SEyXqWZ7tX2B5dD2a1br2Dp0vSYVo5jh8Z0EZ7lS9TsZ1UtziddB1UfNUaMCc538/HztnJGA=="
      },
      "node_modules/npm/node_modules/@npmcli/promise-spawn": {
-       "version": "8.0.2",
-@@ -23754,7 +24055,9 @@
+       "version": "8.0.3",
+@@ -24558,7 +24875,9 @@
        },
        "engines": {
          "node": "^18.17.0 || >=20.5.0"
 -      }
 +      },
-+      "resolved": "https://registry.npmjs.org/@npmcli/promise-spawn/-/promise-spawn-8.0.2.tgz",
-+      "integrity": "sha512-/bNJhjc+o6qL+Dwz/bqfTQClkEO5nTQ1ZEcdCkAQjhkZMHIh22LPG7fNh1enJP1NKWDqYiiABnjFCY7E0zHYtQ=="
++      "resolved": "https://registry.npmjs.org/@npmcli/promise-spawn/-/promise-spawn-8.0.3.tgz",
++      "integrity": "sha512-Yb00SWaL4F8w+K8YGhQ55+xE4RUNdMHV43WZGsiTM92gS+lC0mGsn7I4hLug7pbao035S6bj3Y3w0cUNGLfmkg=="
      },
      "node_modules/npm/node_modules/@npmcli/query": {
        "version": "4.0.1",
-@@ -23766,7 +24069,9 @@
+@@ -24570,7 +24889,9 @@
        },
        "engines": {
          "node": "^18.17.0 || >=20.5.0"
@@ -1921,7 +1740,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/npm/node_modules/@npmcli/redact": {
        "version": "3.2.2",
-@@ -23775,7 +24080,9 @@
+@@ -24579,7 +24900,9 @@
        "license": "ISC",
        "engines": {
          "node": "^18.17.0 || >=20.5.0"
@@ -1932,7 +1751,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/npm/node_modules/@npmcli/run-script": {
        "version": "9.1.0",
-@@ -23792,7 +24099,9 @@
+@@ -24596,7 +24919,9 @@
        },
        "engines": {
          "node": "^18.17.0 || >=20.5.0"
@@ -1943,7 +1762,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/npm/node_modules/@pkgjs/parseargs": {
        "version": "0.11.0",
-@@ -23802,7 +24111,9 @@
+@@ -24606,7 +24931,9 @@
        "optional": true,
        "engines": {
          "node": ">=14"
@@ -1951,10 +1770,32 @@ index 5607a09..44ec9a4 100644
 +      },
 +      "resolved": "https://registry.npmjs.org/@pkgjs/parseargs/-/parseargs-0.11.0.tgz",
 +      "integrity": "sha512-+1VkjdD0QBLPodGrJUeqarH8VAIvQODIbwh9XpP5Syisf7YoQgsJKPNFoqqLQlu+VQ/tVSshMR6loPMn8U+dPg=="
+     },
+     "node_modules/npm/node_modules/@sigstore/bundle": {
+       "version": "3.1.0",
+@@ -24618,7 +24945,9 @@
+       },
+       "engines": {
+         "node": "^18.17.0 || >=20.5.0"
+-      }
++      },
++      "resolved": "https://registry.npmjs.org/@sigstore/bundle/-/bundle-3.1.0.tgz",
++      "integrity": "sha512-Mm1E3/CmDDCz3nDhFKTuYdB47EdRFRQMOE/EAbiG1MJW77/w1b3P7Qx7JSrVJs8PfwOLOVcKQCHErIwCTyPbag=="
+     },
+     "node_modules/npm/node_modules/@sigstore/core": {
+       "version": "2.0.0",
+@@ -24627,7 +24956,9 @@
+       "license": "Apache-2.0",
+       "engines": {
+         "node": "^18.17.0 || >=20.5.0"
+-      }
++      },
++      "resolved": "https://registry.npmjs.org/@sigstore/core/-/core-2.0.0.tgz",
++      "integrity": "sha512-nYxaSb/MtlSI+JWcwTHQxyNmWeWrUXJJ/G4liLrGG7+tS4vAz6LF3xRXqLH6wPIVUoZQel2Fs4ddLx4NCpiIYg=="
      },
      "node_modules/npm/node_modules/@sigstore/protobuf-specs": {
        "version": "0.4.3",
-@@ -23811,7 +24122,9 @@
+@@ -24636,7 +24967,9 @@
        "license": "Apache-2.0",
        "engines": {
          "node": "^18.17.0 || >=20.5.0"
@@ -1962,10 +1803,21 @@ index 5607a09..44ec9a4 100644
 +      },
 +      "resolved": "https://registry.npmjs.org/@sigstore/protobuf-specs/-/protobuf-specs-0.4.3.tgz",
 +      "integrity": "sha512-fk2zjD9117RL9BjqEwF7fwv7Q/P9yGsMV4MUJZ/DocaQJ6+3pKr+syBq1owU5Q5qGw5CUbXzm+4yJ2JVRDQeSA=="
+     },
+     "node_modules/npm/node_modules/@sigstore/sign": {
+       "version": "3.1.0",
+@@ -24653,7 +24986,9 @@
+       },
+       "engines": {
+         "node": "^18.17.0 || >=20.5.0"
+-      }
++      },
++      "resolved": "https://registry.npmjs.org/@sigstore/sign/-/sign-3.1.0.tgz",
++      "integrity": "sha512-knzjmaOHOov1Ur7N/z4B1oPqZ0QX5geUfhrVaqVlu+hl0EAoL4o+l0MSULINcD5GCWe3Z0+YJO8ues6vFlW0Yw=="
      },
      "node_modules/npm/node_modules/@sigstore/tuf": {
        "version": "3.1.1",
-@@ -23824,7 +24137,9 @@
+@@ -24666,7 +25001,9 @@
        },
        "engines": {
          "node": "^18.17.0 || >=20.5.0"
@@ -1973,10 +1825,21 @@ index 5607a09..44ec9a4 100644
 +      },
 +      "resolved": "https://registry.npmjs.org/@sigstore/tuf/-/tuf-3.1.1.tgz",
 +      "integrity": "sha512-eFFvlcBIoGwVkkwmTi/vEQFSva3xs5Ot3WmBcjgjVdiaoelBLQaQ/ZBfhlG0MnG0cmTYScPpk7eDdGDWUcFUmg=="
+     },
+     "node_modules/npm/node_modules/@sigstore/verify": {
+       "version": "2.1.1",
+@@ -24680,7 +25017,9 @@
+       },
+       "engines": {
+         "node": "^18.17.0 || >=20.5.0"
+-      }
++      },
++      "resolved": "https://registry.npmjs.org/@sigstore/verify/-/verify-2.1.1.tgz",
++      "integrity": "sha512-hVJD77oT67aowHxwT4+M6PGOp+E2LtLdTK3+FC0lBO9T7sYwItDMXZ7Z07IDCvR1M717a4axbIWckrW67KMP/w=="
      },
      "node_modules/npm/node_modules/@tufjs/canonical-json": {
        "version": "2.0.0",
-@@ -23833,7 +24148,9 @@
+@@ -24689,7 +25028,9 @@
        "license": "MIT",
        "engines": {
          "node": "^16.14.0 || >=18.0.0"
@@ -1987,7 +1850,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/npm/node_modules/abbrev": {
        "version": "3.0.1",
-@@ -23842,7 +24159,9 @@
+@@ -24698,7 +25039,9 @@
        "license": "ISC",
        "engines": {
          "node": "^18.17.0 || >=20.5.0"
@@ -1997,19 +1860,19 @@ index 5607a09..44ec9a4 100644
 +      "integrity": "sha512-AO2ac6pjRB3SJmGJo+v5/aK6Omggp6fsLrs6wN9bd35ulu4cCwaAU9+7ZhXjeqHVkaHThLuzH0nZr0YpCDhygg=="
      },
      "node_modules/npm/node_modules/agent-base": {
-       "version": "7.1.3",
-@@ -23851,7 +24170,9 @@
+       "version": "7.1.4",
+@@ -24707,7 +25050,9 @@
        "license": "MIT",
        "engines": {
          "node": ">= 14"
 -      }
 +      },
-+      "resolved": "https://registry.npmjs.org/agent-base/-/agent-base-7.1.3.tgz",
-+      "integrity": "sha512-jRR5wdylq8CkOe6hei19GGZnxM6rBGwFl3Bg0YItGDimvjGtAvdZk4Pu6Cl4u4Igsws4a1fd1Vq3ezrhn4KmFw=="
++      "resolved": "https://registry.npmjs.org/agent-base/-/agent-base-7.1.4.tgz",
++      "integrity": "sha512-MnA+YT8fwfJPgBx3m60MNqakm30XOkyIoH1y6huTQvC0PwZG7ki8NacLBcrPbNoo8vEZy7Jpuk7+jMO+CUovTQ=="
      },
      "node_modules/npm/node_modules/ansi-regex": {
        "version": "5.0.1",
-@@ -23860,7 +24181,9 @@
+@@ -24716,7 +25061,9 @@
        "license": "MIT",
        "engines": {
          "node": ">=8"
@@ -2019,24 +1882,24 @@ index 5607a09..44ec9a4 100644
 +      "integrity": "sha512-quJQXlTSUGL2LH9SUXo8VwsY4soanhgo6LNSm84E1LBcE8s3O0wpdiRzyR9z/ZZJMlMWv37qOOb9pdJlMUEKFQ=="
      },
      "node_modules/npm/node_modules/ansi-styles": {
-       "version": "6.2.1",
-@@ -23872,25 +24195,33 @@
+       "version": "6.2.3",
+@@ -24728,25 +25075,33 @@
        },
        "funding": {
          "url": "https://github.com/chalk/ansi-styles?sponsor=1"
 -      }
 +      },
-+      "resolved": "https://registry.npmjs.org/ansi-styles/-/ansi-styles-6.2.1.tgz",
-+      "integrity": "sha512-bN798gFfQX+viw3R7yrGWRqnrN2oRkEkUjjl4JNn4E8GxxbjtG3FbrEIIY3l8/hrwUwIeCZvi4QuOTP4MErVug=="
++      "resolved": "https://registry.npmjs.org/ansi-styles/-/ansi-styles-6.2.3.tgz",
++      "integrity": "sha512-4Dj6M28JB+oAH8kFkTLUo+a2jwOFkuqb3yucU0CANcRRUbxS0cP0nZYCGjcc3BNXwRIsUVmDGgzawme7zvJHvg=="
      },
      "node_modules/npm/node_modules/aproba": {
-       "version": "2.0.0",
+       "version": "2.1.0",
        "dev": true,
        "inBundle": true,
 -      "license": "ISC"
 +      "license": "ISC",
-+      "resolved": "https://registry.npmjs.org/aproba/-/aproba-2.0.0.tgz",
-+      "integrity": "sha512-lYe4Gx7QT+MKGbDsA+Z+he/Wtef0BiwDOlK/XkBrdfsh9J/jPPXbX0tE9x9cl27Tmu5gg3QUbUrQYa/y+KOHPQ=="
++      "resolved": "https://registry.npmjs.org/aproba/-/aproba-2.1.0.tgz",
++      "integrity": "sha512-tLIEcj5GuR2RSTnxNKdkK0dJ/GrC7P38sUkiDmDuHfsHmbagTFAxDVIBltoklXEVIQ/f14IL8IMJ5pn9Hez1Ew=="
      },
      "node_modules/npm/node_modules/archy": {
        "version": "1.0.0",
@@ -2058,7 +1921,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/npm/node_modules/bin-links": {
        "version": "5.0.0",
-@@ -23906,7 +24237,9 @@
+@@ -24762,7 +25117,9 @@
        },
        "engines": {
          "node": "^18.17.0 || >=20.5.0"
@@ -2069,7 +1932,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/npm/node_modules/binary-extensions": {
        "version": "2.3.0",
-@@ -23918,7 +24251,9 @@
+@@ -24774,7 +25131,9 @@
        },
        "funding": {
          "url": "https://github.com/sponsors/sindresorhus"
@@ -2080,7 +1943,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/npm/node_modules/brace-expansion": {
        "version": "2.0.2",
-@@ -23927,7 +24262,9 @@
+@@ -24783,7 +25142,9 @@
        "license": "MIT",
        "dependencies": {
          "balanced-match": "^1.0.0"
@@ -2091,7 +1954,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/npm/node_modules/cacache": {
        "version": "19.0.1",
-@@ -23950,7 +24287,9 @@
+@@ -24806,7 +25167,9 @@
        },
        "engines": {
          "node": "^18.17.0 || >=20.5.0"
@@ -2099,87 +1962,43 @@ index 5607a09..44ec9a4 100644
 +      },
 +      "resolved": "https://registry.npmjs.org/cacache/-/cacache-19.0.1.tgz",
 +      "integrity": "sha512-hdsUxulXCi5STId78vRVYEtDAjq99ICAUktLTeTYsLoTE6Z8dS0c8pWNCxwdrk9YfJeobDZc2Y186hD/5ZQgFQ=="
-     },
-     "node_modules/npm/node_modules/cacache/node_modules/chownr": {
-       "version": "3.0.0",
-@@ -23959,7 +24298,9 @@
-       "license": "BlueOak-1.0.0",
-       "engines": {
-         "node": ">=18"
--      }
-+      },
-+      "resolved": "https://registry.npmjs.org/chownr/-/chownr-3.0.0.tgz",
-+      "integrity": "sha512-+IxzY9BZOQd/XuYPRmrvEVjF/nqj5kgT4kEq7VofrDoM1MxoRjEWkrCC3EtLi59TVawxTAn+orJwFQcrqEN1+g=="
-     },
-     "node_modules/npm/node_modules/cacache/node_modules/mkdirp": {
-       "version": "3.0.1",
-@@ -23974,7 +24315,9 @@
-       },
-       "funding": {
-         "url": "https://github.com/sponsors/isaacs"
--      }
-+      },
-+      "resolved": "https://registry.npmjs.org/mkdirp/-/mkdirp-3.0.1.tgz",
-+      "integrity": "sha512-+NsyUUAZDmo6YVHzL/stxSu3t9YS1iljliy3BSDrXJ/dkn1KYdmtZODGGjLcc9XLgVVpH4KshHB8XmZgMhaBXg=="
-     },
-     "node_modules/npm/node_modules/cacache/node_modules/tar": {
-       "version": "7.4.3",
-@@ -23991,7 +24334,9 @@
-       },
-       "engines": {
-         "node": ">=18"
--      }
-+      },
-+      "resolved": "https://registry.npmjs.org/tar/-/tar-7.4.3.tgz",
-+      "integrity": "sha512-5S7Va8hKfV7W5U6g3aYxXmlPoZVAwUMy9AOKyF2fVuZa2UD3qZjg578OrLRt8PcNN1PleVaL/5/yYATNL0ICUw=="
-     },
-     "node_modules/npm/node_modules/cacache/node_modules/yallist": {
-       "version": "5.0.0",
-@@ -24000,7 +24345,9 @@
-       "license": "BlueOak-1.0.0",
-       "engines": {
-         "node": ">=18"
--      }
-+      },
-+      "resolved": "https://registry.npmjs.org/yallist/-/yallist-5.0.0.tgz",
-+      "integrity": "sha512-YgvUTfwqyc7UXVMrB+SImsVYSmTS8X/tSrtdNZMImM+n7+QTriRXyXim0mBrTXNeqzVF0KWGgHPeiyViFFrNDw=="
      },
      "node_modules/npm/node_modules/chalk": {
-       "version": "5.4.1",
-@@ -24012,7 +24359,9 @@
+       "version": "5.6.2",
+@@ -24818,7 +25181,9 @@
        },
        "funding": {
          "url": "https://github.com/chalk/chalk?sponsor=1"
 -      }
 +      },
-+      "resolved": "https://registry.npmjs.org/chalk/-/chalk-5.4.1.tgz",
-+      "integrity": "sha512-zgVZuo2WcZgfUEmsn6eO3kINexW8RAE4maiQ8QNs8CtpPCSyMiYsULR3HQYkm3w8FIA3SberyMJMSldGsW+U3w=="
++      "resolved": "https://registry.npmjs.org/chalk/-/chalk-5.6.2.tgz",
++      "integrity": "sha512-7NzBL0rN6fMUW+f7A6Io4h40qQlG+xGmtMxfbnH/K7TAtt8JQWVQK+6g0UXKMeVJoyV5EkkNsErQ8pVD3bLHbA=="
      },
      "node_modules/npm/node_modules/chownr": {
-       "version": "2.0.0",
-@@ -24021,7 +24370,9 @@
-       "license": "ISC",
+       "version": "3.0.0",
+@@ -24827,7 +25192,9 @@
+       "license": "BlueOak-1.0.0",
        "engines": {
-         "node": ">=10"
+         "node": ">=18"
 -      }
 +      },
-+      "resolved": "https://registry.npmjs.org/chownr/-/chownr-2.0.0.tgz",
-+      "integrity": "sha512-bIomtDF5KGpdogkLd9VspvFzk9KfpyyGlS8YFVZl7TGPBHL5snIOnxeshwVgPteQ9b4Eydl+pVbIyE1DcvCWgQ=="
++      "resolved": "https://registry.npmjs.org/chownr/-/chownr-3.0.0.tgz",
++      "integrity": "sha512-+IxzY9BZOQd/XuYPRmrvEVjF/nqj5kgT4kEq7VofrDoM1MxoRjEWkrCC3EtLi59TVawxTAn+orJwFQcrqEN1+g=="
      },
      "node_modules/npm/node_modules/ci-info": {
-       "version": "4.2.0",
-@@ -24036,7 +24387,9 @@
+       "version": "4.4.0",
+@@ -24842,7 +25209,9 @@
        "license": "MIT",
        "engines": {
          "node": ">=8"
 -      }
 +      },
-+      "resolved": "https://registry.npmjs.org/ci-info/-/ci-info-4.2.0.tgz",
-+      "integrity": "sha512-cYY9mypksY8NRqgDB1XD1RiJL338v/551niynFTGkZOO2LHuB2OmOYxDIe/ttN9AHwrqdum1360G3ald0W9kCg=="
++      "resolved": "https://registry.npmjs.org/ci-info/-/ci-info-4.4.0.tgz",
++      "integrity": "sha512-77PSwercCZU2Fc4sX94eF8k8Pxte6JAwL4/ICZLFjJLqegs7kCuAsqqj/70NQF6TvDpgFjkubQB2FW2ZZddvQg=="
      },
      "node_modules/npm/node_modules/cidr-regex": {
        "version": "4.1.3",
-@@ -24048,7 +24401,9 @@
+@@ -24854,7 +25223,9 @@
        },
        "engines": {
          "node": ">=14"
@@ -2190,7 +2009,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/npm/node_modules/cli-columns": {
        "version": "4.0.0",
-@@ -24061,7 +24416,9 @@
+@@ -24867,7 +25238,9 @@
        },
        "engines": {
          "node": ">= 10"
@@ -2201,7 +2020,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/npm/node_modules/cmd-shim": {
        "version": "7.0.0",
-@@ -24070,7 +24427,9 @@
+@@ -24876,7 +25249,9 @@
        "license": "ISC",
        "engines": {
          "node": "^18.17.0 || >=20.5.0"
@@ -2212,7 +2031,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/npm/node_modules/color-convert": {
        "version": "2.0.1",
-@@ -24082,19 +24441,25 @@
+@@ -24888,19 +25263,25 @@
        },
        "engines": {
          "node": ">=7.0.0"
@@ -2241,7 +2060,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/npm/node_modules/cross-spawn": {
        "version": "7.0.6",
-@@ -24108,7 +24473,9 @@
+@@ -24914,7 +25295,9 @@
        },
        "engines": {
          "node": ">= 8"
@@ -2252,7 +2071,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/npm/node_modules/cross-spawn/node_modules/which": {
        "version": "2.0.2",
-@@ -24123,7 +24490,9 @@
+@@ -24929,7 +25312,9 @@
        },
        "engines": {
          "node": ">= 8"
@@ -2263,7 +2082,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/npm/node_modules/cssesc": {
        "version": "3.0.0",
-@@ -24135,7 +24504,9 @@
+@@ -24941,7 +25326,9 @@
        },
        "engines": {
          "node": ">=4"
@@ -2273,26 +2092,26 @@ index 5607a09..44ec9a4 100644
 +      "integrity": "sha512-/Tb/JcjK111nNScGob5MNtsntNM1aCNUDipB/TkwZFhyDrrE47SOx/18wF2bbjgc3ZzCSKW1T5nt5EbFoAz/Vg=="
      },
      "node_modules/npm/node_modules/debug": {
-       "version": "4.4.1",
-@@ -24152,7 +24523,9 @@
+       "version": "4.4.3",
+@@ -24958,7 +25345,9 @@
          "supports-color": {
            "optional": true
          }
 -      }
 +      },
-+      "resolved": "https://registry.npmjs.org/debug/-/debug-4.4.1.tgz",
-+      "integrity": "sha512-KcKCqiftBJcZr++7ykoDIEwSa3XWowTfNPo92BYxjXiyYEVrUQh2aLyhxBCwww+heortUFxEJYcRzosstTEBYQ=="
++      "resolved": "https://registry.npmjs.org/debug/-/debug-4.4.3.tgz",
++      "integrity": "sha512-RGwwWnwQvkVfavKVt22FGLw+xYSdzARwm0ru6DhTVA3umU5hZc28V3kO4stgYryrTlLpuvgI9GiijltAjNbcqA=="
      },
      "node_modules/npm/node_modules/diff": {
-       "version": "5.2.0",
-@@ -24161,19 +24534,25 @@
+       "version": "5.2.2",
+@@ -24967,19 +25356,25 @@
        "license": "BSD-3-Clause",
        "engines": {
          "node": ">=0.3.1"
 -      }
 +      },
-+      "resolved": "https://registry.npmjs.org/diff/-/diff-5.2.0.tgz",
-+      "integrity": "sha512-uIFDxqpRZGZ6ThOk84hEfqWoHx2devRFvpTZcTHur85vImfaxUbTW9Ryh4CpCuDnToOP1CEtXKIgytHBPVff5A=="
++      "resolved": "https://registry.npmjs.org/diff/-/diff-5.2.2.tgz",
++      "integrity": "sha512-vtcDfH3TOjP8UekytvnHH1o1P4FcUdt4eQ1Y+Abap1tk/OB2MWQvcwS2ClCd1zuIhc3JKOx6p3kod8Vfys3E+A=="
      },
      "node_modules/npm/node_modules/eastasianwidth": {
        "version": "0.2.0",
@@ -2314,7 +2133,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/npm/node_modules/encoding": {
        "version": "0.1.13",
-@@ -24183,7 +24562,9 @@
+@@ -24989,7 +25384,9 @@
        "optional": true,
        "dependencies": {
          "iconv-lite": "^0.6.2"
@@ -2325,7 +2144,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/npm/node_modules/env-paths": {
        "version": "2.2.1",
-@@ -24192,19 +24573,25 @@
+@@ -24998,19 +25395,25 @@
        "license": "MIT",
        "engines": {
          "node": ">=6"
@@ -2344,17 +2163,17 @@ index 5607a09..44ec9a4 100644
 +      "integrity": "sha512-2bmlRpNKBxT/CRmPOlyISQpNj+qSeYvcym/uT0Jx2bMOlKLtSy1ZmLuVxSEKKyor/N5yhvp/ZiG1oE3DEYMSFA=="
      },
      "node_modules/npm/node_modules/exponential-backoff": {
-       "version": "3.1.2",
+       "version": "3.1.3",
        "dev": true,
        "inBundle": true,
 -      "license": "Apache-2.0"
 +      "license": "Apache-2.0",
-+      "resolved": "https://registry.npmjs.org/exponential-backoff/-/exponential-backoff-3.1.2.tgz",
-+      "integrity": "sha512-8QxYTVXUkuy7fIIoitQkPwGonB8F3Zj8eEO8Sqg9Zv/bkI7RJAzowee4gr81Hak/dUTpA2Z7VfQgoijjPNlUZA=="
++      "resolved": "https://registry.npmjs.org/exponential-backoff/-/exponential-backoff-3.1.3.tgz",
++      "integrity": "sha512-ZgEeZXj30q+I0EN+CbSSpIyPaJ5HVQD18Z1m+u1FXbAeT94mr1zw50q4q6jiiC447Nl/YTcIYSAftiGqetwXCA=="
      },
      "node_modules/npm/node_modules/fastest-levenshtein": {
        "version": "1.0.16",
-@@ -24213,7 +24600,9 @@
+@@ -25019,7 +25422,9 @@
        "license": "MIT",
        "engines": {
          "node": ">= 4.9.1"
@@ -2362,10 +2181,21 @@ index 5607a09..44ec9a4 100644
 +      },
 +      "resolved": "https://registry.npmjs.org/fastest-levenshtein/-/fastest-levenshtein-1.0.16.tgz",
 +      "integrity": "sha512-eRnCtTTtGZFpQCwhJiUOuxPQWRXVKYDn0b2PeHfXL6/Zi53SLAzAHfVhVWK2AryC/WH05kGfxhFIPvTF0SXQzg=="
+     },
+     "node_modules/npm/node_modules/fdir": {
+       "version": "6.5.0",
+@@ -25036,7 +25441,9 @@
+         "picomatch": {
+           "optional": true
+         }
+-      }
++      },
++      "resolved": "https://registry.npmjs.org/fdir/-/fdir-6.5.0.tgz",
++      "integrity": "sha512-tIbYtZbucOs0BRGqPJkshJUYdL+SDH7dVM8gjy+ERp3WAUjLEFJE+02kanyHtwjWOnwrKYBiwAmM0p4kLJAnXg=="
      },
      "node_modules/npm/node_modules/foreground-child": {
        "version": "3.3.1",
-@@ -24229,7 +24618,9 @@
+@@ -25052,7 +25459,9 @@
        },
        "funding": {
          "url": "https://github.com/sponsors/isaacs"
@@ -2376,7 +2206,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/npm/node_modules/fs-minipass": {
        "version": "3.0.3",
-@@ -24241,7 +24632,9 @@
+@@ -25064,7 +25473,9 @@
        },
        "engines": {
          "node": "^14.17.0 || ^16.13.0 || >=18.0.0"
@@ -2386,15 +2216,15 @@ index 5607a09..44ec9a4 100644
 +      "integrity": "sha512-XUBA9XClHbnJWSfBzjkm6RvPsyg3sryZt06BEQoXcF7EK/xpGaQYJgQKDJSUH5SGZ76Y7pFx1QBnXz09rU5Fbw=="
      },
      "node_modules/npm/node_modules/glob": {
-       "version": "10.4.5",
-@@ -24261,13 +24654,17 @@
+       "version": "10.5.0",
+@@ -25084,13 +25495,17 @@
        },
        "funding": {
          "url": "https://github.com/sponsors/isaacs"
 -      }
 +      },
-+      "resolved": "https://registry.npmjs.org/glob/-/glob-10.4.5.tgz",
-+      "integrity": "sha512-7Bv8RF0k6xjo7d4A/PxYLbUCfb6c+Vpd2/mB2yRDlew7Jb5hEXiCD9ibfO7wpk8i4sevK6DFny9h7EYbM3/sHg=="
++      "resolved": "https://registry.npmjs.org/glob/-/glob-10.5.0.tgz",
++      "integrity": "sha512-DfXN8DfhJ7NH3Oe7cFmu3NCu1wKbkReJ8TorzSAFbSKrlNaQSKfIzqYqVY8zlbs2NLBbWpRiU52GX2PbaBVNkg=="
      },
      "node_modules/npm/node_modules/graceful-fs": {
        "version": "4.2.11",
@@ -2407,7 +2237,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/npm/node_modules/hosted-git-info": {
        "version": "8.1.0",
-@@ -24279,13 +24676,17 @@
+@@ -25102,13 +25517,17 @@
        },
        "engines": {
          "node": "^18.17.0 || >=20.5.0"
@@ -2427,7 +2257,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/npm/node_modules/http-proxy-agent": {
        "version": "7.0.2",
-@@ -24298,7 +24699,9 @@
+@@ -25121,7 +25540,9 @@
        },
        "engines": {
          "node": ">= 14"
@@ -2438,7 +2268,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/npm/node_modules/https-proxy-agent": {
        "version": "7.0.6",
-@@ -24311,7 +24714,9 @@
+@@ -25134,7 +25555,9 @@
        },
        "engines": {
          "node": ">= 14"
@@ -2449,7 +2279,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/npm/node_modules/iconv-lite": {
        "version": "0.6.3",
-@@ -24324,7 +24729,9 @@
+@@ -25147,7 +25570,9 @@
        },
        "engines": {
          "node": ">=0.10.0"
@@ -2460,7 +2290,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/npm/node_modules/ignore-walk": {
        "version": "7.0.0",
-@@ -24336,7 +24743,9 @@
+@@ -25159,7 +25584,9 @@
        },
        "engines": {
          "node": "^18.17.0 || >=20.5.0"
@@ -2471,7 +2301,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/npm/node_modules/imurmurhash": {
        "version": "0.1.4",
-@@ -24345,7 +24754,9 @@
+@@ -25168,7 +25595,9 @@
        "license": "MIT",
        "engines": {
          "node": ">=0.8.19"
@@ -2482,7 +2312,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/npm/node_modules/ini": {
        "version": "5.0.0",
-@@ -24354,7 +24765,9 @@
+@@ -25177,7 +25606,9 @@
        "license": "ISC",
        "engines": {
          "node": "^18.17.0 || >=20.5.0"
@@ -2493,7 +2323,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/npm/node_modules/init-package-json": {
        "version": "7.0.2",
-@@ -24372,7 +24785,9 @@
+@@ -25195,7 +25626,9 @@
        },
        "engines": {
          "node": "^18.17.0 || >=20.5.0"
@@ -2503,19 +2333,19 @@ index 5607a09..44ec9a4 100644
 +      "integrity": "sha512-Qg6nAQulaOQZjvaSzVLtYRqZmuqOi7gTknqqgdhZy7LV5oO+ppvHWq15tZYzGyxJLTH5BxRTqTa+cPDx2pSD9Q=="
      },
      "node_modules/npm/node_modules/ip-address": {
-       "version": "9.0.5",
-@@ -24385,7 +24800,9 @@
-       },
+       "version": "10.1.0",
+@@ -25204,7 +25637,9 @@
+       "license": "MIT",
        "engines": {
          "node": ">= 12"
 -      }
 +      },
-+      "resolved": "https://registry.npmjs.org/ip-address/-/ip-address-9.0.5.tgz",
-+      "integrity": "sha512-zHtQzGojZXTwZTHQqra+ETKd4Sn3vgi7uBmlPoXVWZqYvuKmtI0l/VZTjqGmJY9x88GGOaZ9+G9ES8hC4T4X8g=="
++      "resolved": "https://registry.npmjs.org/ip-address/-/ip-address-10.1.0.tgz",
++      "integrity": "sha512-XXADHxXmvT9+CRxhXg56LJovE+bmWnEWB78LB83VZTprKTmaC5QfruXocxzTZ2Kl0DNwKuBdlIhjL8LeY8Sf8Q=="
      },
      "node_modules/npm/node_modules/ip-regex": {
        "version": "5.0.0",
-@@ -24397,7 +24814,9 @@
+@@ -25216,7 +25651,9 @@
        },
        "funding": {
          "url": "https://github.com/sponsors/sindresorhus"
@@ -2526,7 +2356,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/npm/node_modules/is-cidr": {
        "version": "5.1.1",
-@@ -24409,7 +24828,9 @@
+@@ -25228,7 +25665,9 @@
        },
        "engines": {
          "node": ">=14"
@@ -2537,7 +2367,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/npm/node_modules/is-fullwidth-code-point": {
        "version": "3.0.0",
-@@ -24418,13 +24839,17 @@
+@@ -25237,13 +25676,17 @@
        "license": "MIT",
        "engines": {
          "node": ">=8"
@@ -2557,7 +2387,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/npm/node_modules/jackspeak": {
        "version": "3.4.3",
-@@ -24439,13 +24864,17 @@
+@@ -25258,7 +25701,9 @@
        },
        "optionalDependencies": {
          "@pkgjs/parseargs": "^0.11.0"
@@ -2565,19 +2395,10 @@ index 5607a09..44ec9a4 100644
 +      },
 +      "resolved": "https://registry.npmjs.org/jackspeak/-/jackspeak-3.4.3.tgz",
 +      "integrity": "sha512-OGlZQpz2yfahA/Rd1Y8Cd9SIEsqvXkLVoSw/cgwhnhFMDbsQFeZYoJJ7bIZBS9BcamUW96asq/npPWugM+RQBw=="
-     },
-     "node_modules/npm/node_modules/jsbn": {
-       "version": "1.1.0",
-       "dev": true,
-       "inBundle": true,
--      "license": "MIT"
-+      "license": "MIT",
-+      "resolved": "https://registry.npmjs.org/jsbn/-/jsbn-1.1.0.tgz",
-+      "integrity": "sha512-4bYVV3aAMtDTTu4+xsDYa6sy9GyJ69/amsu9sYF2zqjiEoZA5xJi3BrfX3uY+/IekIu7MwdObdbDWpoZdBv3/A=="
      },
      "node_modules/npm/node_modules/json-parse-even-better-errors": {
        "version": "4.0.0",
-@@ -24454,7 +24883,9 @@
+@@ -25267,7 +25712,9 @@
        "license": "MIT",
        "engines": {
          "node": "^18.17.0 || >=20.5.0"
@@ -2588,7 +2409,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/npm/node_modules/json-stringify-nice": {
        "version": "1.1.4",
-@@ -24463,7 +24894,9 @@
+@@ -25276,7 +25723,9 @@
        "license": "ISC",
        "funding": {
          "url": "https://github.com/sponsors/isaacs"
@@ -2599,7 +2420,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/npm/node_modules/jsonparse": {
        "version": "1.3.1",
-@@ -24472,19 +24905,25 @@
+@@ -25285,19 +25734,25 @@
          "node >= 0.2.0"
        ],
        "inBundle": true,
@@ -2628,7 +2449,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/npm/node_modules/libnpmaccess": {
        "version": "9.0.0",
-@@ -24497,7 +24936,9 @@
+@@ -25310,7 +25765,9 @@
        },
        "engines": {
          "node": "^18.17.0 || >=20.5.0"
@@ -2638,41 +2459,41 @@ index 5607a09..44ec9a4 100644
 +      "integrity": "sha512-mTCFoxyevNgXRrvgdOhghKJnCWByBc9yp7zX4u9RBsmZjwOYdUDEBfL5DdgD1/8gahsYnauqIWFbq0iK6tO6CQ=="
      },
      "node_modules/npm/node_modules/libnpmdiff": {
-       "version": "7.0.1",
-@@ -24516,7 +24957,9 @@
+       "version": "7.0.5",
+@@ -25329,7 +25786,9 @@
        },
        "engines": {
          "node": "^18.17.0 || >=20.5.0"
 -      }
 +      },
-+      "resolved": "https://registry.npmjs.org/libnpmdiff/-/libnpmdiff-7.0.1.tgz",
-+      "integrity": "sha512-CPcLUr23hLwiil/nAlnMQ/eWSTXPPaX+Qe31di8JvcV2ELbbBueucZHBaXlXruUch6zIlSY6c7JCGNAqKN7yaQ=="
++      "resolved": "https://registry.npmjs.org/libnpmdiff/-/libnpmdiff-7.0.5.tgz",
++      "integrity": "sha512-pQ9Hg/j1DcHoY2tbkMKK8mIuEuDlwL9sYKmhY8foofBC8isgtjfrzXDjm4teoy91Pa2ukpnV8dXqKmFb04mc4A=="
      },
      "node_modules/npm/node_modules/libnpmexec": {
-       "version": "9.0.1",
-@@ -24537,7 +24980,9 @@
+       "version": "9.0.5",
+@@ -25350,7 +25809,9 @@
        },
        "engines": {
          "node": "^18.17.0 || >=20.5.0"
 -      }
 +      },
-+      "resolved": "https://registry.npmjs.org/libnpmexec/-/libnpmexec-9.0.1.tgz",
-+      "integrity": "sha512-+SI/x9p0KUkgJdW9L0nDNqtjsFRY3yA5kQKdtGYNMXX4iP/MXQjuXF8MaUAweuV6Awm8plxqn8xCPs2TelZEUg=="
++      "resolved": "https://registry.npmjs.org/libnpmexec/-/libnpmexec-9.0.5.tgz",
++      "integrity": "sha512-XAuPuoQhSgv8FEI03zvnxgr7ueeClSLUfHRwG+xtE9Ue2gjny7CIgpJsjd2a6evS0yHu8CcqtEumq50WzQ/UtQ=="
      },
      "node_modules/npm/node_modules/libnpmfund": {
-       "version": "6.0.1",
-@@ -24549,7 +24994,9 @@
+       "version": "6.0.5",
+@@ -25362,7 +25823,9 @@
        },
        "engines": {
          "node": "^18.17.0 || >=20.5.0"
 -      }
 +      },
-+      "resolved": "https://registry.npmjs.org/libnpmfund/-/libnpmfund-6.0.1.tgz",
-+      "integrity": "sha512-UBbHY9yhhZVffbBpFJq+TsR2KhhEqpQ2mpsIJa6pt0PPQaZ2zgOjvGUYEjURYIGwg2wL1vfQFPeAtmN5w6i3Gg=="
++      "resolved": "https://registry.npmjs.org/libnpmfund/-/libnpmfund-6.0.5.tgz",
++      "integrity": "sha512-8tGUrvobGjeAmbUxFI7ivjgWpeGsSz9CmI7FtrMdu7iGbtAcTESszl2J+R1+Pu0M+TO9fQIbyeovWGM6lI0akA=="
      },
      "node_modules/npm/node_modules/libnpmhook": {
        "version": "11.0.0",
-@@ -24562,7 +25009,9 @@
+@@ -25375,7 +25838,9 @@
        },
        "engines": {
          "node": "^18.17.0 || >=20.5.0"
@@ -2683,7 +2504,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/npm/node_modules/libnpmorg": {
        "version": "7.0.0",
-@@ -24575,7 +25024,9 @@
+@@ -25388,7 +25853,9 @@
        },
        "engines": {
          "node": "^18.17.0 || >=20.5.0"
@@ -2693,30 +2514,30 @@ index 5607a09..44ec9a4 100644
 +      "integrity": "sha512-DcTodX31gDEiFrlIHurBQiBlBO6Var2KCqMVCk+HqZhfQXqUfhKGmFOp0UHr6HR1lkTVM0MzXOOYtUObk0r6Dg=="
      },
      "node_modules/npm/node_modules/libnpmpack": {
-       "version": "8.0.1",
-@@ -24590,7 +25041,9 @@
+       "version": "8.0.5",
+@@ -25403,7 +25870,9 @@
        },
        "engines": {
          "node": "^18.17.0 || >=20.5.0"
 -      }
 +      },
-+      "resolved": "https://registry.npmjs.org/libnpmpack/-/libnpmpack-8.0.1.tgz",
-+      "integrity": "sha512-E53w3QcldAXg5cG9NpXZcsgNiLw5AEtu7ufGJk6+dxudD0/U5Y6vHIws+CJiI76I9rAidXasKmmS2mwiYDncBw=="
++      "resolved": "https://registry.npmjs.org/libnpmpack/-/libnpmpack-8.0.5.tgz",
++      "integrity": "sha512-j1Zyacp6VRe1HsmOH4MWpEOLMzPKwBkmSgMn5ep83wbALPIwD7LcAvhyjM9sEFjKyFuqmX56XUvNLcF8sUayOg=="
      },
      "node_modules/npm/node_modules/libnpmpublish": {
-       "version": "10.0.1",
-@@ -24609,7 +25062,9 @@
+       "version": "10.0.2",
+@@ -25422,7 +25891,9 @@
        },
        "engines": {
          "node": "^18.17.0 || >=20.5.0"
 -      }
 +      },
-+      "resolved": "https://registry.npmjs.org/libnpmpublish/-/libnpmpublish-10.0.1.tgz",
-+      "integrity": "sha512-xNa1DQs9a8dZetNRV0ky686MNzv1MTqB3szgOlRR3Fr24x1gWRu7aB9OpLZsml0YekmtppgHBkyZ+8QZlzmEyw=="
++      "resolved": "https://registry.npmjs.org/libnpmpublish/-/libnpmpublish-10.0.2.tgz",
++      "integrity": "sha512-Q+PlGO6vOZDlZ6jKPDqDLYbARfV5OBusmJZj9GPbNUiys8OK6/yrwJ8ty8ibbc4GkMspqgOMdJ/1dcJwhtpkDg=="
      },
      "node_modules/npm/node_modules/libnpmsearch": {
        "version": "8.0.0",
-@@ -24621,7 +25076,9 @@
+@@ -25434,7 +25905,9 @@
        },
        "engines": {
          "node": "^18.17.0 || >=20.5.0"
@@ -2727,7 +2548,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/npm/node_modules/libnpmteam": {
        "version": "7.0.0",
-@@ -24634,7 +25091,9 @@
+@@ -25447,7 +25920,9 @@
        },
        "engines": {
          "node": "^18.17.0 || >=20.5.0"
@@ -2738,7 +2559,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/npm/node_modules/libnpmversion": {
        "version": "7.0.0",
-@@ -24650,13 +25109,17 @@
+@@ -25463,13 +25938,17 @@
        },
        "engines": {
          "node": "^18.17.0 || >=20.5.0"
@@ -2758,7 +2579,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/npm/node_modules/make-fetch-happen": {
        "version": "14.0.3",
-@@ -24678,7 +25141,9 @@
+@@ -25491,7 +25970,9 @@
        },
        "engines": {
          "node": "^18.17.0 || >=20.5.0"
@@ -2766,43 +2587,32 @@ index 5607a09..44ec9a4 100644
 +      },
 +      "resolved": "https://registry.npmjs.org/make-fetch-happen/-/make-fetch-happen-14.0.3.tgz",
 +      "integrity": "sha512-QMjGbFTP0blj97EeidG5hk/QhKQ3T4ICckQGLgz38QF7Vgbk6e6FTARN8KhKxyBbWn8R0HU+bnw8aSoFPD4qtQ=="
-     },
-     "node_modules/npm/node_modules/make-fetch-happen/node_modules/negotiator": {
-       "version": "1.0.0",
-@@ -24687,7 +25152,9 @@
-       "license": "MIT",
-       "engines": {
-         "node": ">= 0.6"
--      }
-+      },
-+      "resolved": "https://registry.npmjs.org/negotiator/-/negotiator-1.0.0.tgz",
-+      "integrity": "sha512-8Ofs/AUQh8MaEcrlq5xOX0CQ9ypTF5dl78mjlMNfOK08fzpgTHQRQPBxcPlEtIw0yRpws+Zo/3r+5WRby7u3Gg=="
      },
      "node_modules/npm/node_modules/minimatch": {
-       "version": "9.0.5",
-@@ -24702,7 +25169,9 @@
+       "version": "9.0.9",
+@@ -25506,7 +25987,9 @@
        },
        "funding": {
          "url": "https://github.com/sponsors/isaacs"
 -      }
 +      },
-+      "resolved": "https://registry.npmjs.org/minimatch/-/minimatch-9.0.5.tgz",
-+      "integrity": "sha512-G6T0ZX48xgozx7587koeX9Ys2NYy6Gmv//P89sEte9V9whIapMNF4idKxnW2QtCcLiTWlb/wfCabAtAFWhhBow=="
++      "resolved": "https://registry.npmjs.org/minimatch/-/minimatch-9.0.9.tgz",
++      "integrity": "sha512-OBwBN9AL4dqmETlpS2zasx+vTeWclWzkblfZk7KTA5j3jeOONz/tRCnZomUyvNg83wL5Zv9Ss6HMJXAgL8R2Yg=="
      },
      "node_modules/npm/node_modules/minipass": {
-       "version": "7.1.2",
-@@ -24711,7 +25180,9 @@
-       "license": "ISC",
+       "version": "7.1.3",
+@@ -25515,7 +25998,9 @@
+       "license": "BlueOak-1.0.0",
        "engines": {
          "node": ">=16 || 14 >=14.17"
 -      }
 +      },
-+      "resolved": "https://registry.npmjs.org/minipass/-/minipass-7.1.2.tgz",
-+      "integrity": "sha512-qOOzS1cBTWYF4BH8fVePDBOO9iptMnGUEZwNc/cMWnTV2nVLZ7VoNWEPHkYczZA0pdoA7dl6e7FL659nX9S2aw=="
++      "resolved": "https://registry.npmjs.org/minipass/-/minipass-7.1.3.tgz",
++      "integrity": "sha512-tEBHqDnIoM/1rXME1zgka9g6Q2lcoCkxHLuc7ODJ5BxbP5d4c2Z5cGgtXAku59200Cx7diuHTOYfSBD8n6mm8A=="
      },
      "node_modules/npm/node_modules/minipass-collect": {
        "version": "2.0.1",
-@@ -24723,7 +25194,9 @@
+@@ -25527,7 +26012,9 @@
        },
        "engines": {
          "node": ">=16 || 14 >=14.17"
@@ -2813,7 +2623,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/npm/node_modules/minipass-fetch": {
        "version": "4.0.1",
-@@ -24740,7 +25213,9 @@
+@@ -25544,7 +26031,9 @@
        },
        "optionalDependencies": {
          "encoding": "^0.1.13"
@@ -2824,7 +2634,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/npm/node_modules/minipass-flush": {
        "version": "1.0.5",
-@@ -24752,7 +25227,9 @@
+@@ -25556,7 +26045,9 @@
        },
        "engines": {
          "node": ">= 8"
@@ -2835,7 +2645,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/npm/node_modules/minipass-flush/node_modules/minipass": {
        "version": "3.3.6",
-@@ -24764,7 +25241,9 @@
+@@ -25568,13 +26059,17 @@
        },
        "engines": {
          "node": ">=8"
@@ -2843,10 +2653,19 @@ index 5607a09..44ec9a4 100644
 +      },
 +      "resolved": "https://registry.npmjs.org/minipass/-/minipass-3.3.6.tgz",
 +      "integrity": "sha512-DxiNidxSEK+tHG6zOIklvNOwm3hvCrbUrdtzY74U6HKTJxvIDfOUL5W5P2Ghd3DTkhhKPYGqeNUIh5qcM4YBfw=="
+     },
+     "node_modules/npm/node_modules/minipass-flush/node_modules/yallist": {
+       "version": "4.0.0",
+       "dev": true,
+       "inBundle": true,
+-      "license": "ISC"
++      "license": "ISC",
++      "resolved": "https://registry.npmjs.org/yallist/-/yallist-4.0.0.tgz",
++      "integrity": "sha512-3wdGidZyq5PB084XLES5TpOSRA3wjXAlIWMhum2kRcv/41Sn2emQ0dycQW4uZXLejwKvg6EsvbdlVL+FYEct7A=="
      },
      "node_modules/npm/node_modules/minipass-pipeline": {
        "version": "1.2.4",
-@@ -24776,7 +25255,9 @@
+@@ -25586,7 +26081,9 @@
        },
        "engines": {
          "node": ">=8"
@@ -2857,7 +2676,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/npm/node_modules/minipass-pipeline/node_modules/minipass": {
        "version": "3.3.6",
-@@ -24788,7 +25269,9 @@
+@@ -25598,13 +26095,17 @@
        },
        "engines": {
          "node": ">=8"
@@ -2865,10 +2684,19 @@ index 5607a09..44ec9a4 100644
 +      },
 +      "resolved": "https://registry.npmjs.org/minipass/-/minipass-3.3.6.tgz",
 +      "integrity": "sha512-DxiNidxSEK+tHG6zOIklvNOwm3hvCrbUrdtzY74U6HKTJxvIDfOUL5W5P2Ghd3DTkhhKPYGqeNUIh5qcM4YBfw=="
+     },
+     "node_modules/npm/node_modules/minipass-pipeline/node_modules/yallist": {
+       "version": "4.0.0",
+       "dev": true,
+       "inBundle": true,
+-      "license": "ISC"
++      "license": "ISC",
++      "resolved": "https://registry.npmjs.org/yallist/-/yallist-4.0.0.tgz",
++      "integrity": "sha512-3wdGidZyq5PB084XLES5TpOSRA3wjXAlIWMhum2kRcv/41Sn2emQ0dycQW4uZXLejwKvg6EsvbdlVL+FYEct7A=="
      },
      "node_modules/npm/node_modules/minipass-sized": {
        "version": "1.0.3",
-@@ -24800,7 +25283,9 @@
+@@ -25616,7 +26117,9 @@
        },
        "engines": {
          "node": ">=8"
@@ -2879,7 +2707,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/npm/node_modules/minipass-sized/node_modules/minipass": {
        "version": "3.3.6",
-@@ -24812,7 +25297,9 @@
+@@ -25628,13 +26131,17 @@
        },
        "engines": {
          "node": ">=8"
@@ -2887,28 +2715,26 @@ index 5607a09..44ec9a4 100644
 +      },
 +      "resolved": "https://registry.npmjs.org/minipass/-/minipass-3.3.6.tgz",
 +      "integrity": "sha512-DxiNidxSEK+tHG6zOIklvNOwm3hvCrbUrdtzY74U6HKTJxvIDfOUL5W5P2Ghd3DTkhhKPYGqeNUIh5qcM4YBfw=="
+     },
+     "node_modules/npm/node_modules/minipass-sized/node_modules/yallist": {
+       "version": "4.0.0",
+       "dev": true,
+       "inBundle": true,
+-      "license": "ISC"
++      "license": "ISC",
++      "resolved": "https://registry.npmjs.org/yallist/-/yallist-4.0.0.tgz",
++      "integrity": "sha512-3wdGidZyq5PB084XLES5TpOSRA3wjXAlIWMhum2kRcv/41Sn2emQ0dycQW4uZXLejwKvg6EsvbdlVL+FYEct7A=="
      },
      "node_modules/npm/node_modules/minizlib": {
-       "version": "3.0.2",
-@@ -24824,7 +25311,9 @@
+       "version": "3.1.0",
+@@ -25646,13 +26153,17 @@
        },
        "engines": {
          "node": ">= 18"
 -      }
 +      },
-+      "resolved": "https://registry.npmjs.org/minizlib/-/minizlib-3.0.2.tgz",
-+      "integrity": "sha512-oG62iEk+CYt5Xj2YqI5Xi9xWUeZhDI8jjQmC5oThVH5JGCTgIjr7ciJDzC7MBzYd//WvR1OTmP5Q38Q8ShQtVA=="
-     },
-     "node_modules/npm/node_modules/mkdirp": {
-       "version": "1.0.4",
-@@ -24836,13 +25325,17 @@
-       },
-       "engines": {
-         "node": ">=10"
--      }
-+      },
-+      "resolved": "https://registry.npmjs.org/mkdirp/-/mkdirp-1.0.4.tgz",
-+      "integrity": "sha512-vVqVZQyf3WLx2Shd0qJ9xuvqgAyKPLAiqITEtqW0oIUjzo3PePDd6fW9iFz30ef7Ysp/oiWqbhszeGWW2T6Gzw=="
++      "resolved": "https://registry.npmjs.org/minizlib/-/minizlib-3.1.0.tgz",
++      "integrity": "sha512-KZxYo1BUkWD2TVFLr0MQoM8vUUigWD3LlD83a/75BqC+4qE0Hb1Vo5v1FgcfaNXvfXzr+5EhQ6ing/CaBijTlw=="
      },
      "node_modules/npm/node_modules/ms": {
        "version": "2.1.3",
@@ -2921,7 +2747,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/npm/node_modules/mute-stream": {
        "version": "2.0.0",
-@@ -24851,7 +25344,9 @@
+@@ -25661,7 +26172,9 @@
        "license": "ISC",
        "engines": {
          "node": "^18.17.0 || >=20.5.0"
@@ -2930,64 +2756,31 @@ index 5607a09..44ec9a4 100644
 +      "resolved": "https://registry.npmjs.org/mute-stream/-/mute-stream-2.0.0.tgz",
 +      "integrity": "sha512-WWdIxpyjEn+FhQJQQv9aQAYlHoNVdzIzUySNV1gHUPDSdZJ3yZn7pAAbQcV7B56Mvu881q9FZV+0Vx2xC44VWA=="
      },
-     "node_modules/npm/node_modules/node-gyp": {
-       "version": "11.2.0",
-@@ -24875,7 +25370,9 @@
-       },
-       "engines": {
-         "node": "^18.17.0 || >=20.5.0"
--      }
-+      },
-+      "resolved": "https://registry.npmjs.org/node-gyp/-/node-gyp-11.2.0.tgz",
-+      "integrity": "sha512-T0S1zqskVUSxcsSTkAsLc7xCycrRYmtDHadDinzocrThjyQCn5kMlEBSj6H4qDbgsIOSLmmlRIeb0lZXj+UArA=="
-     },
-     "node_modules/npm/node_modules/node-gyp/node_modules/chownr": {
-       "version": "3.0.0",
-@@ -24884,7 +25381,9 @@
-       "license": "BlueOak-1.0.0",
+     "node_modules/npm/node_modules/negotiator": {
+       "version": "1.0.0",
+@@ -25670,7 +26183,9 @@
+       "license": "MIT",
        "engines": {
-         "node": ">=18"
--      }
-+      },
-+      "resolved": "https://registry.npmjs.org/chownr/-/chownr-3.0.0.tgz",
-+      "integrity": "sha512-+IxzY9BZOQd/XuYPRmrvEVjF/nqj5kgT4kEq7VofrDoM1MxoRjEWkrCC3EtLi59TVawxTAn+orJwFQcrqEN1+g=="
-     },
-     "node_modules/npm/node_modules/node-gyp/node_modules/mkdirp": {
-       "version": "3.0.1",
-@@ -24899,7 +25398,9 @@
-       },
-       "funding": {
-         "url": "https://github.com/sponsors/isaacs"
+         "node": ">= 0.6"
 -      }
 +      },
-+      "resolved": "https://registry.npmjs.org/mkdirp/-/mkdirp-3.0.1.tgz",
-+      "integrity": "sha512-+NsyUUAZDmo6YVHzL/stxSu3t9YS1iljliy3BSDrXJ/dkn1KYdmtZODGGjLcc9XLgVVpH4KshHB8XmZgMhaBXg=="
++      "resolved": "https://registry.npmjs.org/negotiator/-/negotiator-1.0.0.tgz",
++      "integrity": "sha512-8Ofs/AUQh8MaEcrlq5xOX0CQ9ypTF5dl78mjlMNfOK08fzpgTHQRQPBxcPlEtIw0yRpws+Zo/3r+5WRby7u3Gg=="
      },
-     "node_modules/npm/node_modules/node-gyp/node_modules/tar": {
-       "version": "7.4.3",
-@@ -24916,7 +25417,9 @@
+     "node_modules/npm/node_modules/node-gyp": {
+       "version": "11.5.0",
+@@ -25694,7 +26209,9 @@
        },
        "engines": {
-         "node": ">=18"
--      }
-+      },
-+      "resolved": "https://registry.npmjs.org/tar/-/tar-7.4.3.tgz",
-+      "integrity": "sha512-5S7Va8hKfV7W5U6g3aYxXmlPoZVAwUMy9AOKyF2fVuZa2UD3qZjg578OrLRt8PcNN1PleVaL/5/yYATNL0ICUw=="
-     },
-     "node_modules/npm/node_modules/node-gyp/node_modules/yallist": {
-       "version": "5.0.0",
-@@ -24925,7 +25428,9 @@
-       "license": "BlueOak-1.0.0",
-       "engines": {
-         "node": ">=18"
+         "node": "^18.17.0 || >=20.5.0"
 -      }
 +      },
-+      "resolved": "https://registry.npmjs.org/yallist/-/yallist-5.0.0.tgz",
-+      "integrity": "sha512-YgvUTfwqyc7UXVMrB+SImsVYSmTS8X/tSrtdNZMImM+n7+QTriRXyXim0mBrTXNeqzVF0KWGgHPeiyViFFrNDw=="
++      "resolved": "https://registry.npmjs.org/node-gyp/-/node-gyp-11.5.0.tgz",
++      "integrity": "sha512-ra7Kvlhxn5V9Slyus0ygMa2h+UqExPqUIkfk7Pc8QTLT956JLSy51uWFwHtIYy0vI8cB4BDhc/S03+880My/LQ=="
      },
      "node_modules/npm/node_modules/nopt": {
        "version": "8.1.0",
-@@ -24940,7 +25445,9 @@
+@@ -25709,7 +26226,9 @@
        },
        "engines": {
          "node": "^18.17.0 || >=20.5.0"
@@ -2997,19 +2790,19 @@ index 5607a09..44ec9a4 100644
 +      "integrity": "sha512-ieGu42u/Qsa4TFktmaKEwM6MQH0pOWnaB3htzh0JRtx84+Mebc0cbZYN5bC+6WTZ4+77xrL9Pn5m7CV6VIkV7A=="
      },
      "node_modules/npm/node_modules/normalize-package-data": {
-       "version": "7.0.0",
-@@ -24954,7 +25461,9 @@
+       "version": "7.0.1",
+@@ -25723,7 +26242,9 @@
        },
        "engines": {
          "node": "^18.17.0 || >=20.5.0"
 -      }
 +      },
-+      "resolved": "https://registry.npmjs.org/normalize-package-data/-/normalize-package-data-7.0.0.tgz",
-+      "integrity": "sha512-k6U0gKRIuNCTkwHGZqblCfLfBRh+w1vI6tBo+IeJwq2M8FUiOqhX7GH+GArQGScA7azd1WfyRCvxoXDO3hQDIA=="
++      "resolved": "https://registry.npmjs.org/normalize-package-data/-/normalize-package-data-7.0.1.tgz",
++      "integrity": "sha512-linxNAT6M0ebEYZOx2tO6vBEFsVgnPpv+AVjk0wJHfaUIbq31Jm3T6vvZaarnOeWDh8ShnwXuaAyM7WT3RzErA=="
      },
      "node_modules/npm/node_modules/npm-audit-report": {
        "version": "6.0.0",
-@@ -24963,7 +25472,9 @@
+@@ -25732,7 +26253,9 @@
        "license": "ISC",
        "engines": {
          "node": "^18.17.0 || >=20.5.0"
@@ -3020,7 +2813,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/npm/node_modules/npm-bundled": {
        "version": "4.0.0",
-@@ -24975,7 +25486,9 @@
+@@ -25744,7 +26267,9 @@
        },
        "engines": {
          "node": "^18.17.0 || >=20.5.0"
@@ -3030,19 +2823,19 @@ index 5607a09..44ec9a4 100644
 +      "integrity": "sha512-IxaQZDMsqfQ2Lz37VvyyEtKLe8FsRZuysmedy/N06TU1RyVppYKXrO4xIhR0F+7ubIBox6Q7nir6fQI3ej39iA=="
      },
      "node_modules/npm/node_modules/npm-install-checks": {
-       "version": "7.1.1",
-@@ -24987,7 +25500,9 @@
+       "version": "7.1.2",
+@@ -25756,7 +26281,9 @@
        },
        "engines": {
          "node": "^18.17.0 || >=20.5.0"
 -      }
 +      },
-+      "resolved": "https://registry.npmjs.org/npm-install-checks/-/npm-install-checks-7.1.1.tgz",
-+      "integrity": "sha512-u6DCwbow5ynAX5BdiHQ9qvexme4U3qHW3MWe5NqH+NeBm0LbiH6zvGjNNew1fY+AZZUtVHbOPF3j7mJxbUzpXg=="
++      "resolved": "https://registry.npmjs.org/npm-install-checks/-/npm-install-checks-7.1.2.tgz",
++      "integrity": "sha512-z9HJBCYw9Zr8BqXcllKIs5nI+QggAImbBdHphOzVYrz2CB4iQ6FzWyKmlqDZua+51nAu7FcemlbTc9VgQN5XDQ=="
      },
      "node_modules/npm/node_modules/npm-normalize-package-bin": {
        "version": "4.0.0",
-@@ -24996,7 +25511,9 @@
+@@ -25765,7 +26292,9 @@
        "license": "ISC",
        "engines": {
          "node": "^18.17.0 || >=20.5.0"
@@ -3053,7 +2846,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/npm/node_modules/npm-package-arg": {
        "version": "12.0.2",
-@@ -25011,7 +25528,9 @@
+@@ -25780,7 +26309,9 @@
        },
        "engines": {
          "node": "^18.17.0 || >=20.5.0"
@@ -3064,7 +2857,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/npm/node_modules/npm-packlist": {
        "version": "9.0.0",
-@@ -25023,7 +25542,9 @@
+@@ -25792,7 +26323,9 @@
        },
        "engines": {
          "node": "^18.17.0 || >=20.5.0"
@@ -3075,7 +2868,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/npm/node_modules/npm-pick-manifest": {
        "version": "10.0.0",
-@@ -25038,7 +25559,9 @@
+@@ -25807,7 +26340,9 @@
        },
        "engines": {
          "node": "^18.17.0 || >=20.5.0"
@@ -3086,7 +2879,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/npm/node_modules/npm-profile": {
        "version": "11.0.1",
-@@ -25051,7 +25574,9 @@
+@@ -25820,7 +26355,9 @@
        },
        "engines": {
          "node": "^18.17.0 || >=20.5.0"
@@ -3097,7 +2890,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/npm/node_modules/npm-registry-fetch": {
        "version": "18.0.2",
-@@ -25070,7 +25595,9 @@
+@@ -25839,7 +26376,9 @@
        },
        "engines": {
          "node": "^18.17.0 || >=20.5.0"
@@ -3108,7 +2901,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/npm/node_modules/npm-user-validate": {
        "version": "3.0.0",
-@@ -25079,7 +25606,9 @@
+@@ -25848,7 +26387,9 @@
        "license": "BSD-2-Clause",
        "engines": {
          "node": "^18.17.0 || >=20.5.0"
@@ -3118,15 +2911,15 @@ index 5607a09..44ec9a4 100644
 +      "integrity": "sha512-9xi0RdSmJ4mPYTC393VJPz1Sp8LyCx9cUnm/L9Qcb3cFO8gjT4mN20P9FAsea8qDHdQ7LtcN8VLh2UT47SdKCw=="
      },
      "node_modules/npm/node_modules/p-map": {
-       "version": "7.0.3",
-@@ -25091,13 +25620,17 @@
+       "version": "7.0.4",
+@@ -25860,13 +26401,17 @@
        },
        "funding": {
          "url": "https://github.com/sponsors/sindresorhus"
 -      }
 +      },
-+      "resolved": "https://registry.npmjs.org/p-map/-/p-map-7.0.3.tgz",
-+      "integrity": "sha512-VkndIv2fIB99swvQoA65bm+fsmt6UNdGeIB0oxBs+WhAhdh08QA04JXpI7rbB9r08/nkbysKoya9rtDERYOYMA=="
++      "resolved": "https://registry.npmjs.org/p-map/-/p-map-7.0.4.tgz",
++      "integrity": "sha512-tkAQEw8ysMzmkhgw8k+1U/iPhWNhykKnSk4Rd5zLoPJCuJaGRPo6YposrZgaxHKzDHdDWWZvE/Sk7hsL2X/CpQ=="
      },
      "node_modules/npm/node_modules/package-json-from-dist": {
        "version": "1.0.1",
@@ -3138,19 +2931,19 @@ index 5607a09..44ec9a4 100644
 +      "integrity": "sha512-UEZIS3/by4OC8vL3P2dTXRETpebLI2NiI5vIrjaD/5UtrkFX/tNbwjTSRAGC/+7CAo2pIcBaRgWmcBBHcsaCIw=="
      },
      "node_modules/npm/node_modules/pacote": {
-       "version": "19.0.1",
-@@ -25128,7 +25661,9 @@
+       "version": "19.0.2",
+@@ -25897,7 +26442,9 @@
        },
        "engines": {
          "node": "^18.17.0 || >=20.5.0"
 -      }
 +      },
-+      "resolved": "https://registry.npmjs.org/pacote/-/pacote-19.0.1.tgz",
-+      "integrity": "sha512-zIpxWAsr/BvhrkSruspG8aqCQUUrWtpwx0GjiRZQhEM/pZXrigA32ElN3vTcCPUDOFmHr6SFxwYrvVUs5NTEUg=="
++      "resolved": "https://registry.npmjs.org/pacote/-/pacote-19.0.2.tgz",
++      "integrity": "sha512-iNInrWMS+PzYbaef5EW/mU8OiCPxGuTmYn6ht5ImeXd5TZIVY4+dDmIrbpB6v0MKG/KIMMvj2UD7eKU9GbTGHA=="
      },
      "node_modules/npm/node_modules/parse-conflict-json": {
        "version": "4.0.0",
-@@ -25142,7 +25677,9 @@
+@@ -25911,7 +26458,9 @@
        },
        "engines": {
          "node": "^18.17.0 || >=20.5.0"
@@ -3161,7 +2954,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/npm/node_modules/path-key": {
        "version": "3.1.1",
-@@ -25151,7 +25688,9 @@
+@@ -25920,7 +26469,9 @@
        "license": "MIT",
        "engines": {
          "node": ">=8"
@@ -3172,7 +2965,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/npm/node_modules/path-scurry": {
        "version": "1.11.1",
-@@ -25167,7 +25706,9 @@
+@@ -25936,7 +26487,9 @@
        },
        "funding": {
          "url": "https://github.com/sponsors/isaacs"
@@ -3180,21 +2973,32 @@ index 5607a09..44ec9a4 100644
 +      },
 +      "resolved": "https://registry.npmjs.org/path-scurry/-/path-scurry-1.11.1.tgz",
 +      "integrity": "sha512-Xa4Nw17FS9ApQFJ9umLiJS4orGjm7ZzwUrwamcGQuHSzDyth9boKDaycYdDcZDuqYATXw4HFXgaqWTctW/v1HA=="
+     },
+     "node_modules/npm/node_modules/picomatch": {
+       "version": "4.0.3",
+@@ -25948,7 +26501,9 @@
+       },
+       "funding": {
+         "url": "https://github.com/sponsors/jonschlinkert"
+-      }
++      },
++      "resolved": "https://registry.npmjs.org/picomatch/-/picomatch-4.0.3.tgz",
++      "integrity": "sha512-5gTmgEY/sqK6gFXLIsQNH19lWb4ebPDLA4SdLP7dsWkIXHWlG66oPuVvXSGFPppYZz8ZDZq0dYYrbHfBCVUb1Q=="
      },
      "node_modules/npm/node_modules/postcss-selector-parser": {
-       "version": "7.1.0",
-@@ -25180,7 +25721,9 @@
+       "version": "7.1.1",
+@@ -25961,7 +26516,9 @@
        },
        "engines": {
          "node": ">=4"
 -      }
 +      },
-+      "resolved": "https://registry.npmjs.org/postcss-selector-parser/-/postcss-selector-parser-7.1.0.tgz",
-+      "integrity": "sha512-8sLjZwK0R+JlxlYcTuVnyT2v+htpdrjDOKuMcOVdYjt52Lh8hWRYpxBPoKx/Zg+bcjc3wx6fmQevMmUztS/ccA=="
++      "resolved": "https://registry.npmjs.org/postcss-selector-parser/-/postcss-selector-parser-7.1.1.tgz",
++      "integrity": "sha512-orRsuYpJVw8LdAwqqLykBj9ecS5/cRHlI5+nvTo8LcCKmzDmqVORXtOIYEEQuL9D4BxtA1lm5isAqzQZCoQ6Eg=="
      },
      "node_modules/npm/node_modules/proc-log": {
        "version": "5.0.0",
-@@ -25189,7 +25732,9 @@
+@@ -25970,7 +26527,9 @@
        "license": "ISC",
        "engines": {
          "node": "^18.17.0 || >=20.5.0"
@@ -3205,7 +3009,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/npm/node_modules/proggy": {
        "version": "3.0.0",
-@@ -25198,7 +25743,9 @@
+@@ -25979,7 +26538,9 @@
        "license": "ISC",
        "engines": {
          "node": "^18.17.0 || >=20.5.0"
@@ -3216,7 +3020,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/npm/node_modules/promise-all-reject-late": {
        "version": "1.0.1",
-@@ -25207,7 +25754,9 @@
+@@ -25988,7 +26549,9 @@
        "license": "ISC",
        "funding": {
          "url": "https://github.com/sponsors/isaacs"
@@ -3227,7 +3031,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/npm/node_modules/promise-call-limit": {
        "version": "3.0.2",
-@@ -25216,7 +25765,9 @@
+@@ -25997,7 +26560,9 @@
        "license": "ISC",
        "funding": {
          "url": "https://github.com/sponsors/isaacs"
@@ -3238,7 +3042,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/npm/node_modules/promise-retry": {
        "version": "2.0.1",
-@@ -25229,7 +25780,9 @@
+@@ -26010,7 +26575,9 @@
        },
        "engines": {
          "node": ">=10"
@@ -3249,7 +3053,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/npm/node_modules/promzard": {
        "version": "2.0.0",
-@@ -25241,7 +25794,9 @@
+@@ -26022,7 +26589,9 @@
        },
        "engines": {
          "node": "^18.17.0 || >=20.5.0"
@@ -3260,7 +3064,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/npm/node_modules/qrcode-terminal": {
        "version": "0.12.0",
-@@ -25249,7 +25804,9 @@
+@@ -26030,7 +26599,9 @@
        "inBundle": true,
        "bin": {
          "qrcode-terminal": "bin/qrcode-terminal.js"
@@ -3271,7 +3075,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/npm/node_modules/read": {
        "version": "4.1.0",
-@@ -25261,7 +25818,9 @@
+@@ -26042,7 +26613,9 @@
        },
        "engines": {
          "node": "^18.17.0 || >=20.5.0"
@@ -3282,7 +3086,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/npm/node_modules/read-cmd-shim": {
        "version": "5.0.0",
-@@ -25270,7 +25829,9 @@
+@@ -26051,7 +26624,9 @@
        "license": "ISC",
        "engines": {
          "node": "^18.17.0 || >=20.5.0"
@@ -3293,7 +3097,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/npm/node_modules/read-package-json-fast": {
        "version": "4.0.0",
-@@ -25283,7 +25844,9 @@
+@@ -26064,7 +26639,9 @@
        },
        "engines": {
          "node": "^18.17.0 || >=20.5.0"
@@ -3304,7 +3108,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/npm/node_modules/retry": {
        "version": "0.12.0",
-@@ -25292,14 +25855,18 @@
+@@ -26073,14 +26650,18 @@
        "license": "MIT",
        "engines": {
          "node": ">= 4"
@@ -3324,19 +3128,19 @@ index 5607a09..44ec9a4 100644
 +      "integrity": "sha512-YZo3K82SD7Riyi0E1EQPojLz7kpepnSQI9IyPbHHg1XXXevb5dJI7tpyN2ADxGcQbHG7vcyRHk0cbwqcQriUtg=="
      },
      "node_modules/npm/node_modules/semver": {
-       "version": "7.7.2",
-@@ -25311,7 +25878,9 @@
+       "version": "7.7.4",
+@@ -26092,7 +26673,9 @@
        },
        "engines": {
          "node": ">=10"
 -      }
 +      },
-+      "resolved": "https://registry.npmjs.org/semver/-/semver-7.7.2.tgz",
-+      "integrity": "sha512-RF0Fw+rO5AMf9MAyaRXI4AV0Ulj5lMHqVxxdSgiVbixSCXoEmmX/jk0CuJw4+3SqroYO9VoUh+HcuJivvtJemA=="
++      "resolved": "https://registry.npmjs.org/semver/-/semver-7.7.4.tgz",
++      "integrity": "sha512-vFKC2IEtQnVhpT78h1Yp8wzwrf8CM+MzKMHGJZfBtzhZNycRFnXsHk6E5TxIkkMsgNS7mdX3AGB7x2QM2di4lA=="
      },
      "node_modules/npm/node_modules/shebang-command": {
        "version": "2.0.0",
-@@ -25323,7 +25892,9 @@
+@@ -26104,7 +26687,9 @@
        },
        "engines": {
          "node": ">=8"
@@ -3347,7 +3151,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/npm/node_modules/shebang-regex": {
        "version": "3.0.0",
-@@ -25332,7 +25903,9 @@
+@@ -26113,7 +26698,9 @@
        "license": "MIT",
        "engines": {
          "node": ">=8"
@@ -3358,7 +3162,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/npm/node_modules/signal-exit": {
        "version": "4.1.0",
-@@ -25344,7 +25917,9 @@
+@@ -26125,7 +26712,9 @@
        },
        "funding": {
          "url": "https://github.com/sponsors/isaacs"
@@ -3369,7 +3173,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/npm/node_modules/sigstore": {
        "version": "3.1.0",
-@@ -25361,7 +25936,9 @@
+@@ -26142,7 +26731,9 @@
        },
        "engines": {
          "node": "^18.17.0 || >=20.5.0"
@@ -3377,54 +3181,10 @@ index 5607a09..44ec9a4 100644
 +      },
 +      "resolved": "https://registry.npmjs.org/sigstore/-/sigstore-3.1.0.tgz",
 +      "integrity": "sha512-ZpzWAFHIFqyFE56dXqgX/DkDRZdz+rRcjoIk/RQU4IX0wiCv1l8S7ZrXDHcCc+uaf+6o7w3h2l3g6GYG5TKN9Q=="
-     },
-     "node_modules/npm/node_modules/sigstore/node_modules/@sigstore/bundle": {
-       "version": "3.1.0",
-@@ -25373,7 +25950,9 @@
-       },
-       "engines": {
-         "node": "^18.17.0 || >=20.5.0"
--      }
-+      },
-+      "resolved": "https://registry.npmjs.org/@sigstore/bundle/-/bundle-3.1.0.tgz",
-+      "integrity": "sha512-Mm1E3/CmDDCz3nDhFKTuYdB47EdRFRQMOE/EAbiG1MJW77/w1b3P7Qx7JSrVJs8PfwOLOVcKQCHErIwCTyPbag=="
-     },
-     "node_modules/npm/node_modules/sigstore/node_modules/@sigstore/core": {
-       "version": "2.0.0",
-@@ -25382,7 +25961,9 @@
-       "license": "Apache-2.0",
-       "engines": {
-         "node": "^18.17.0 || >=20.5.0"
--      }
-+      },
-+      "resolved": "https://registry.npmjs.org/@sigstore/core/-/core-2.0.0.tgz",
-+      "integrity": "sha512-nYxaSb/MtlSI+JWcwTHQxyNmWeWrUXJJ/G4liLrGG7+tS4vAz6LF3xRXqLH6wPIVUoZQel2Fs4ddLx4NCpiIYg=="
-     },
-     "node_modules/npm/node_modules/sigstore/node_modules/@sigstore/sign": {
-       "version": "3.1.0",
-@@ -25399,7 +25980,9 @@
-       },
-       "engines": {
-         "node": "^18.17.0 || >=20.5.0"
--      }
-+      },
-+      "resolved": "https://registry.npmjs.org/@sigstore/sign/-/sign-3.1.0.tgz",
-+      "integrity": "sha512-knzjmaOHOov1Ur7N/z4B1oPqZ0QX5geUfhrVaqVlu+hl0EAoL4o+l0MSULINcD5GCWe3Z0+YJO8ues6vFlW0Yw=="
-     },
-     "node_modules/npm/node_modules/sigstore/node_modules/@sigstore/verify": {
-       "version": "2.1.1",
-@@ -25413,7 +25996,9 @@
-       },
-       "engines": {
-         "node": "^18.17.0 || >=20.5.0"
--      }
-+      },
-+      "resolved": "https://registry.npmjs.org/@sigstore/verify/-/verify-2.1.1.tgz",
-+      "integrity": "sha512-hVJD77oT67aowHxwT4+M6PGOp+E2LtLdTK3+FC0lBO9T7sYwItDMXZ7Z07IDCvR1M717a4axbIWckrW67KMP/w=="
      },
      "node_modules/npm/node_modules/smart-buffer": {
        "version": "4.2.0",
-@@ -25423,7 +26008,9 @@
+@@ -26152,7 +26743,9 @@
        "engines": {
          "node": ">= 6.0.0",
          "npm": ">= 3.0.0"
@@ -3434,19 +3194,19 @@ index 5607a09..44ec9a4 100644
 +      "integrity": "sha512-94hK0Hh8rPqQl2xXc3HsaBoOXKV20MToPkcXvwbISWLEs+64sBq5kFgn2kJDHb1Pry9yrP0dxrCI9RRci7RXKg=="
      },
      "node_modules/npm/node_modules/socks": {
-       "version": "2.8.5",
-@@ -25437,7 +26024,9 @@
+       "version": "2.8.7",
+@@ -26166,7 +26759,9 @@
        "engines": {
          "node": ">= 10.0.0",
          "npm": ">= 3.0.0"
 -      }
 +      },
-+      "resolved": "https://registry.npmjs.org/socks/-/socks-2.8.5.tgz",
-+      "integrity": "sha512-iF+tNDQla22geJdTyJB1wM/qrX9DMRwWrciEPwWLPRWAUEM8sQiyxgckLxWT1f7+9VabJS0jTGGr4QgBuvi6Ww=="
++      "resolved": "https://registry.npmjs.org/socks/-/socks-2.8.7.tgz",
++      "integrity": "sha512-HLpt+uLy/pxB+bum/9DzAgiKS8CX1EvbWxI4zlmgGCExImLdiad2iCwXT5Z4c9c3Eq8rP2318mPW2c+QbtjK8A=="
      },
      "node_modules/npm/node_modules/socks-proxy-agent": {
        "version": "8.0.5",
-@@ -25451,7 +26040,9 @@
+@@ -26180,7 +26775,9 @@
        },
        "engines": {
          "node": ">= 14"
@@ -3457,7 +3217,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/npm/node_modules/spdx-correct": {
        "version": "3.2.0",
-@@ -25461,7 +26052,9 @@
+@@ -26190,7 +26787,9 @@
        "dependencies": {
          "spdx-expression-parse": "^3.0.0",
          "spdx-license-ids": "^3.0.0"
@@ -3468,7 +3228,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/npm/node_modules/spdx-correct/node_modules/spdx-expression-parse": {
        "version": "3.0.1",
-@@ -25471,13 +26064,17 @@
+@@ -26200,13 +26799,17 @@
        "dependencies": {
          "spdx-exceptions": "^2.1.0",
          "spdx-license-ids": "^3.0.0"
@@ -3488,7 +3248,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/npm/node_modules/spdx-expression-parse": {
        "version": "4.0.0",
-@@ -25487,19 +26084,25 @@
+@@ -26216,13 +26819,17 @@
        "dependencies": {
          "spdx-exceptions": "^2.1.0",
          "spdx-license-ids": "^3.0.0"
@@ -3498,26 +3258,17 @@ index 5607a09..44ec9a4 100644
 +      "integrity": "sha512-Clya5JIij/7C6bRR22+tnGXbc4VKlibKSVj2iHvVeX5iMW7s1SIQlqu699JkODJJIhh/pUu8L0/VLh8xflD+LQ=="
      },
      "node_modules/npm/node_modules/spdx-license-ids": {
-       "version": "3.0.21",
+       "version": "3.0.23",
        "dev": true,
        "inBundle": true,
 -      "license": "CC0-1.0"
 +      "license": "CC0-1.0",
-+      "resolved": "https://registry.npmjs.org/spdx-license-ids/-/spdx-license-ids-3.0.21.tgz",
-+      "integrity": "sha512-Bvg/8F5XephndSK3JffaRqdT+gyhfqIPwDHpX80tJrF8QQRYMo8sNMeaZ2Dp5+jhwKnUmIOyFFQfHRkjJm5nXg=="
-     },
-     "node_modules/npm/node_modules/sprintf-js": {
-       "version": "1.1.3",
-       "dev": true,
-       "inBundle": true,
--      "license": "BSD-3-Clause"
-+      "license": "BSD-3-Clause",
-+      "resolved": "https://registry.npmjs.org/sprintf-js/-/sprintf-js-1.1.3.tgz",
-+      "integrity": "sha512-Oo+0REFV59/rz3gfJNKQiBlwfHaSESl1pcGyABQsnnIfWOFt6JNj5gCog2U6MLZ//IGYD+nA8nI+mTShREReaA=="
++      "resolved": "https://registry.npmjs.org/spdx-license-ids/-/spdx-license-ids-3.0.23.tgz",
++      "integrity": "sha512-CWLcCCH7VLu13TgOH+r8p1O/Znwhqv/dbb6lqWy67G+pT1kHmeD/+V36AVb/vq8QMIQwVShJ6Ssl5FPh0fuSdw=="
      },
      "node_modules/npm/node_modules/ssri": {
        "version": "12.0.0",
-@@ -25511,7 +26114,9 @@
+@@ -26234,7 +26841,9 @@
        },
        "engines": {
          "node": "^18.17.0 || >=20.5.0"
@@ -3528,7 +3279,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/npm/node_modules/string-width": {
        "version": "4.2.3",
-@@ -25525,7 +26130,9 @@
+@@ -26248,7 +26857,9 @@
        },
        "engines": {
          "node": ">=8"
@@ -3539,7 +3290,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/npm/node_modules/string-width-cjs": {
        "name": "string-width",
-@@ -25540,7 +26147,9 @@
+@@ -26263,7 +26874,9 @@
        },
        "engines": {
          "node": ">=8"
@@ -3550,7 +3301,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/npm/node_modules/strip-ansi": {
        "version": "6.0.1",
-@@ -25552,7 +26161,9 @@
+@@ -26275,7 +26888,9 @@
        },
        "engines": {
          "node": ">=8"
@@ -3561,7 +3312,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/npm/node_modules/strip-ansi-cjs": {
        "name": "strip-ansi",
-@@ -25565,7 +26176,9 @@
+@@ -26288,7 +26903,9 @@
        },
        "engines": {
          "node": ">=8"
@@ -3572,7 +3323,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/npm/node_modules/supports-color": {
        "version": "9.4.0",
-@@ -25577,7 +26190,9 @@
+@@ -26300,7 +26917,9 @@
        },
        "funding": {
          "url": "https://github.com/chalk/supports-color?sponsor=1"
@@ -3582,70 +3333,15 @@ index 5607a09..44ec9a4 100644
 +      "integrity": "sha512-VL+lNrEoIXww1coLPOmiEmK/0sGigko5COxI09KzHc2VJXJsQ37UaQ+8quuxjDeA7+KnLGTWRyOXSLLR2Wb4jw=="
      },
      "node_modules/npm/node_modules/tar": {
-       "version": "6.2.1",
-@@ -25594,7 +26209,9 @@
-       },
-       "engines": {
-         "node": ">=10"
--      }
-+      },
-+      "resolved": "https://registry.npmjs.org/tar/-/tar-6.2.1.tgz",
-+      "integrity": "sha512-DZ4yORTwrbTj/7MZYq2w+/ZFdI6OZ/f9SFHR+71gIVUZhOQPHzVCLpvRnPgyaMpfWxxk/4ONva3GQSyNIKRv6A=="
-     },
-     "node_modules/npm/node_modules/tar/node_modules/fs-minipass": {
-       "version": "2.1.0",
-@@ -25606,7 +26223,9 @@
-       },
-       "engines": {
-         "node": ">= 8"
--      }
-+      },
-+      "resolved": "https://registry.npmjs.org/fs-minipass/-/fs-minipass-2.1.0.tgz",
-+      "integrity": "sha512-V/JgOLFCS+R6Vcq0slCuaeWEdNC3ouDlJMNIsacH2VtALiu9mV4LPrHc5cDl8k5aw6J8jwgWWpiTo5RYhmIzvg=="
-     },
-     "node_modules/npm/node_modules/tar/node_modules/fs-minipass/node_modules/minipass": {
-       "version": "3.3.6",
-@@ -25618,7 +26237,9 @@
-       },
-       "engines": {
-         "node": ">=8"
--      }
-+      },
-+      "resolved": "https://registry.npmjs.org/minipass/-/minipass-3.3.6.tgz",
-+      "integrity": "sha512-DxiNidxSEK+tHG6zOIklvNOwm3hvCrbUrdtzY74U6HKTJxvIDfOUL5W5P2Ghd3DTkhhKPYGqeNUIh5qcM4YBfw=="
-     },
-     "node_modules/npm/node_modules/tar/node_modules/minipass": {
-       "version": "5.0.0",
-@@ -25627,7 +26248,9 @@
-       "license": "ISC",
-       "engines": {
-         "node": ">=8"
--      }
-+      },
-+      "resolved": "https://registry.npmjs.org/minipass/-/minipass-5.0.0.tgz",
-+      "integrity": "sha512-3FnjYuehv9k6ovOEbyOswadCDPX1piCfhV8ncmYtHOjuPwylVWsghTLo7rabjC3Rx5xD4HDx8Wm1xnMF7S5qFQ=="
-     },
-     "node_modules/npm/node_modules/tar/node_modules/minizlib": {
-       "version": "2.1.2",
-@@ -25640,7 +26263,9 @@
+       "version": "7.5.11",
+@@ -26316,19 +26935,25 @@
        },
        "engines": {
-         "node": ">= 8"
--      }
-+      },
-+      "resolved": "https://registry.npmjs.org/minizlib/-/minizlib-2.1.2.tgz",
-+      "integrity": "sha512-bAxsR8BVfj60DWXHE3u30oHzfl4G7khkSuPW+qvpd7jFRHm7dLxOjUk1EHACJ/hxLY8phGJ0YhYHZo7jil7Qdg=="
-     },
-     "node_modules/npm/node_modules/tar/node_modules/minizlib/node_modules/minipass": {
-       "version": "3.3.6",
-@@ -25652,19 +26277,25 @@
-       },
-       "engines": {
-         "node": ">=8"
+         "node": ">=18"
 -      }
 +      },
-+      "resolved": "https://registry.npmjs.org/minipass/-/minipass-3.3.6.tgz",
-+      "integrity": "sha512-DxiNidxSEK+tHG6zOIklvNOwm3hvCrbUrdtzY74U6HKTJxvIDfOUL5W5P2Ghd3DTkhhKPYGqeNUIh5qcM4YBfw=="
++      "resolved": "https://registry.npmjs.org/tar/-/tar-7.5.11.tgz",
++      "integrity": "sha512-ChjMH33/KetonMTAtpYdgUFr0tbz69Fp2v7zWxQfYZX4g5ZN2nOBXm1R2xyA+lMIKrLKIoKAwFj93jE/avX9cQ=="
      },
      "node_modules/npm/node_modules/text-table": {
        "version": "0.2.0",
@@ -3666,41 +3362,19 @@ index 5607a09..44ec9a4 100644
 +      "integrity": "sha512-MOQHpzllWxDCHHaDno30hhLfbouoYlOI8YlMNtvKe1zXbjEVhbcEovQxvZrPvtiYW630GQDoMMarCnjfyfHA+A=="
      },
      "node_modules/npm/node_modules/tinyglobby": {
-       "version": "0.2.14",
-@@ -25680,7 +26311,9 @@
+       "version": "0.2.15",
+@@ -26344,7 +26969,9 @@
        },
        "funding": {
          "url": "https://github.com/sponsors/SuperchupuDev"
 -      }
 +      },
-+      "resolved": "https://registry.npmjs.org/tinyglobby/-/tinyglobby-0.2.14.tgz",
-+      "integrity": "sha512-tX5e7OM1HnYr2+a2C/4V0htOcSQcoSTH9KgJnVvNm5zm/cyEWKJ7j7YutsH9CxMdtOkkLFy2AHrMci9IM8IPZQ=="
-     },
-     "node_modules/npm/node_modules/tinyglobby/node_modules/fdir": {
-       "version": "6.4.6",
-@@ -25694,7 +26327,9 @@
-         "picomatch": {
-           "optional": true
-         }
--      }
-+      },
-+      "resolved": "https://registry.npmjs.org/fdir/-/fdir-6.4.6.tgz",
-+      "integrity": "sha512-hiFoqpyZcfNm1yc4u8oWCf9A2c4D3QjCrks3zmoVKVxpQRzmPNar1hUJcBG2RQHvEVGDN+Jm81ZheVLAQMK6+w=="
-     },
-     "node_modules/npm/node_modules/tinyglobby/node_modules/picomatch": {
-       "version": "4.0.2",
-@@ -25706,7 +26341,9 @@
-       },
-       "funding": {
-         "url": "https://github.com/sponsors/jonschlinkert"
--      }
-+      },
-+      "resolved": "https://registry.npmjs.org/picomatch/-/picomatch-4.0.2.tgz",
-+      "integrity": "sha512-M7BAV6Rlcy5u+m6oPhAPFgJTzAioX/6B0DxyvDlo9l8+T3nLKbrczg2WLUyzd45L8RqfUMyGPzekbMvX2Ldkwg=="
++      "resolved": "https://registry.npmjs.org/tinyglobby/-/tinyglobby-0.2.15.tgz",
++      "integrity": "sha512-j2Zq4NyQYG5XMST4cbs02Ak8iJUdxRM0XI5QyxXuZOzKOINmWurp3smXu3y5wDcJrptwpSjgXHzIQxR0omXljQ=="
      },
      "node_modules/npm/node_modules/treeverse": {
        "version": "3.0.0",
-@@ -25715,7 +26352,9 @@
+@@ -26353,7 +26980,9 @@
        "license": "ISC",
        "engines": {
          "node": "^14.17.0 || ^16.13.0 || >=18.0.0"
@@ -3710,19 +3384,19 @@ index 5607a09..44ec9a4 100644
 +      "integrity": "sha512-gcANaAnd2QDZFmHFEOF4k7uc1J/6a6z3DJMd/QwEyxLoKGiptJRwid582r7QIsFlFMIZ3SnxfS52S4hm2DHkuQ=="
      },
      "node_modules/npm/node_modules/tuf-js": {
-       "version": "3.0.1",
-@@ -25729,7 +26368,9 @@
+       "version": "3.1.0",
+@@ -26367,7 +26996,9 @@
        },
        "engines": {
          "node": "^18.17.0 || >=20.5.0"
 -      }
 +      },
-+      "resolved": "https://registry.npmjs.org/tuf-js/-/tuf-js-3.0.1.tgz",
-+      "integrity": "sha512-+68OP1ZzSF84rTckf3FA95vJ1Zlx/uaXyiiKyPd1pA4rZNkpEvDAKmsu1xUSmbF/chCRYgZ6UZkDwC7PmzmAyA=="
++      "resolved": "https://registry.npmjs.org/tuf-js/-/tuf-js-3.1.0.tgz",
++      "integrity": "sha512-3T3T04WzowbwV2FDiGXBbr81t64g1MUGGJRgT4x5o97N+8ArdhVCAF9IxFrxuSJmM3E5Asn7nKHkao0ibcZXAg=="
      },
      "node_modules/npm/node_modules/tuf-js/node_modules/@tufjs/models": {
        "version": "3.0.1",
-@@ -25742,7 +26383,9 @@
+@@ -26380,7 +27011,9 @@
        },
        "engines": {
          "node": "^18.17.0 || >=20.5.0"
@@ -3733,7 +3407,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/npm/node_modules/unique-filename": {
        "version": "4.0.0",
-@@ -25754,7 +26397,9 @@
+@@ -26392,7 +27025,9 @@
        },
        "engines": {
          "node": "^18.17.0 || >=20.5.0"
@@ -3744,7 +3418,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/npm/node_modules/unique-slug": {
        "version": "5.0.0",
-@@ -25766,13 +26411,17 @@
+@@ -26404,13 +27039,17 @@
        },
        "engines": {
          "node": "^18.17.0 || >=20.5.0"
@@ -3764,7 +3438,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/npm/node_modules/validate-npm-package-license": {
        "version": "3.0.4",
-@@ -25782,7 +26431,9 @@
+@@ -26420,7 +27059,9 @@
        "dependencies": {
          "spdx-correct": "^3.0.0",
          "spdx-expression-parse": "^3.0.0"
@@ -3775,7 +3449,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/npm/node_modules/validate-npm-package-license/node_modules/spdx-expression-parse": {
        "version": "3.0.1",
-@@ -25792,7 +26443,9 @@
+@@ -26430,7 +27071,9 @@
        "dependencies": {
          "spdx-exceptions": "^2.1.0",
          "spdx-license-ids": "^3.0.0"
@@ -3785,15 +3459,15 @@ index 5607a09..44ec9a4 100644
 +      "integrity": "sha512-cbqHunsQWnJNE6KhVSMsMeH5H/L9EpymbzqTQ3uLwNCLZ1Q481oWaofqH7nO6V07xlXwY6PhQdQ2IedWx/ZK4Q=="
      },
      "node_modules/npm/node_modules/validate-npm-package-name": {
-       "version": "6.0.1",
-@@ -25801,13 +26454,17 @@
+       "version": "6.0.2",
+@@ -26439,13 +27082,17 @@
        "license": "ISC",
        "engines": {
          "node": "^18.17.0 || >=20.5.0"
 -      }
 +      },
-+      "resolved": "https://registry.npmjs.org/validate-npm-package-name/-/validate-npm-package-name-6.0.1.tgz",
-+      "integrity": "sha512-OaI//3H0J7ZkR1OqlhGA8cA+Cbk/2xFOQpJOt5+s27/ta9eZwpeervh4Mxh4w0im/kdgktowaqVNR7QOrUd7Yg=="
++      "resolved": "https://registry.npmjs.org/validate-npm-package-name/-/validate-npm-package-name-6.0.2.tgz",
++      "integrity": "sha512-IUoow1YUtvoBBC06dXs8bR8B9vuA3aJfmQNKMoaPG/OFsPmoQvw8xh+6Ye25Gx9DQhoEom3Pcu9MKHerm/NpUQ=="
      },
      "node_modules/npm/node_modules/walk-up-path": {
        "version": "3.0.1",
@@ -3806,7 +3480,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/npm/node_modules/which": {
        "version": "5.0.0",
-@@ -25822,7 +26479,9 @@
+@@ -26460,7 +27107,9 @@
        },
        "engines": {
          "node": "^18.17.0 || >=20.5.0"
@@ -3816,19 +3490,19 @@ index 5607a09..44ec9a4 100644
 +      "integrity": "sha512-JEdGzHwwkrbWoGOlIHqQ5gtprKGOenpDHpxE9zVR1bWbOtYRyPPHMe9FaP6x61CmNaTThSkb0DAJte5jD+DmzQ=="
      },
      "node_modules/npm/node_modules/which/node_modules/isexe": {
-       "version": "3.1.1",
-@@ -25831,7 +26490,9 @@
-       "license": "ISC",
+       "version": "3.1.5",
+@@ -26469,7 +27118,9 @@
+       "license": "BlueOak-1.0.0",
        "engines": {
-         "node": ">=16"
+         "node": ">=18"
 -      }
 +      },
-+      "resolved": "https://registry.npmjs.org/isexe/-/isexe-3.1.1.tgz",
-+      "integrity": "sha512-LpB/54B+/2J5hqQ7imZHfdU31OlgQqx7ZicVlkm9kzg9/w8GKLEcFfJl/t7DCEDueOyBAD6zCCwTO6Fzs0NoEQ=="
++      "resolved": "https://registry.npmjs.org/isexe/-/isexe-3.1.5.tgz",
++      "integrity": "sha512-6B3tLtFqtQS4ekarvLVMZ+X+VlvQekbe4taUkf/rhVO3d/h0M2rfARm/pXLcPEsjjMsFgrFgSrhQIxcSVrBz8w=="
      },
      "node_modules/npm/node_modules/wrap-ansi": {
        "version": "8.1.0",
-@@ -25848,7 +26509,9 @@
+@@ -26486,7 +27137,9 @@
        },
        "funding": {
          "url": "https://github.com/chalk/wrap-ansi?sponsor=1"
@@ -3839,7 +3513,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/npm/node_modules/wrap-ansi-cjs": {
        "name": "wrap-ansi",
-@@ -25866,7 +26529,9 @@
+@@ -26504,7 +27157,9 @@
        },
        "funding": {
          "url": "https://github.com/chalk/wrap-ansi?sponsor=1"
@@ -3850,7 +3524,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/npm/node_modules/wrap-ansi-cjs/node_modules/ansi-styles": {
        "version": "4.3.0",
-@@ -25881,7 +26546,9 @@
+@@ -26519,7 +27174,9 @@
        },
        "funding": {
          "url": "https://github.com/chalk/ansi-styles?sponsor=1"
@@ -3860,15 +3534,15 @@ index 5607a09..44ec9a4 100644
 +      "integrity": "sha512-zbB9rCJAT1rbjiVDb2hqKFHNYLxgtk8NURxZ3IZwD3F6NtxbXZQCnnSi1Lkx+IDohdPlFp222wVALIheZJQSEg=="
      },
      "node_modules/npm/node_modules/wrap-ansi/node_modules/ansi-regex": {
-       "version": "6.1.0",
-@@ -25893,13 +26560,17 @@
+       "version": "6.2.2",
+@@ -26531,13 +27188,17 @@
        },
        "funding": {
          "url": "https://github.com/chalk/ansi-regex?sponsor=1"
 -      }
 +      },
-+      "resolved": "https://registry.npmjs.org/ansi-regex/-/ansi-regex-6.1.0.tgz",
-+      "integrity": "sha512-7HSX4QQb4CspciLpVFwyRe79O3xsIZDDLER21kERQ71oaPodF8jL725AgJMFAYbooIqolJoRLuM81SpeUkpkvA=="
++      "resolved": "https://registry.npmjs.org/ansi-regex/-/ansi-regex-6.2.2.tgz",
++      "integrity": "sha512-Bq3SmSpyFHaWjPk8If9yc6svM8c56dB5BAtW4Qbw5jHTwwXXcTLoRMkpDJp6VL0XzlWaCHTXrkFURMYmD0sLqg=="
      },
      "node_modules/npm/node_modules/wrap-ansi/node_modules/emoji-regex": {
        "version": "9.2.2",
@@ -3881,7 +3555,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/npm/node_modules/wrap-ansi/node_modules/string-width": {
        "version": "5.1.2",
-@@ -25916,7 +26587,9 @@
+@@ -26554,7 +27215,9 @@
        },
        "funding": {
          "url": "https://github.com/sponsors/sindresorhus"
@@ -3891,19 +3565,19 @@ index 5607a09..44ec9a4 100644
 +      "integrity": "sha512-HnLOCR3vjcY8beoNLtcjZ5/nxn2afmME6lhrDrebokqMap+XbeW8n9TXpPDOqdGK5qcI3oT0GKTW6wC7EMiVqA=="
      },
      "node_modules/npm/node_modules/wrap-ansi/node_modules/strip-ansi": {
-       "version": "7.1.0",
-@@ -25931,7 +26604,9 @@
+       "version": "7.2.0",
+@@ -26569,7 +27232,9 @@
        },
        "funding": {
          "url": "https://github.com/chalk/strip-ansi?sponsor=1"
 -      }
 +      },
-+      "resolved": "https://registry.npmjs.org/strip-ansi/-/strip-ansi-7.1.0.tgz",
-+      "integrity": "sha512-iq6eVVI64nQQTRYq2KtEg2d2uU7LElhTJwsH4YzIHZshxlgZms/wIc4VoDQTlG/IvVIrBKG06CrZnp0qv7hkcQ=="
++      "resolved": "https://registry.npmjs.org/strip-ansi/-/strip-ansi-7.2.0.tgz",
++      "integrity": "sha512-yDPMNjp4WyfYBkHnjIRLfca1i6KMyGCtsVgoKe/z1+6vukgaENdgGBZt+ZmKPc4gavvEZ5OgHfHdrazhgNyG7w=="
      },
      "node_modules/npm/node_modules/write-file-atomic": {
        "version": "6.0.0",
-@@ -25944,13 +26619,17 @@
+@@ -26582,7 +27247,9 @@
        },
        "engines": {
          "node": "^18.17.0 || >=20.5.0"
@@ -3913,17 +3587,19 @@ index 5607a09..44ec9a4 100644
 +      "integrity": "sha512-GmqrO8WJ1NuzJ2DrziEI2o57jKAVIQNf8a18W3nCYU3H7PNWqCCVTeH6/NQE93CIllIgQS98rrmVkYgTX9fFJQ=="
      },
      "node_modules/npm/node_modules/yallist": {
-       "version": "4.0.0",
-       "dev": true,
-       "inBundle": true,
--      "license": "ISC"
-+      "license": "ISC",
-+      "resolved": "https://registry.npmjs.org/yallist/-/yallist-4.0.0.tgz",
-+      "integrity": "sha512-3wdGidZyq5PB084XLES5TpOSRA3wjXAlIWMhum2kRcv/41Sn2emQ0dycQW4uZXLejwKvg6EsvbdlVL+FYEct7A=="
+       "version": "5.0.0",
+@@ -26591,7 +27258,9 @@
+       "license": "BlueOak-1.0.0",
+       "engines": {
+         "node": ">=18"
+-      }
++      },
++      "resolved": "https://registry.npmjs.org/yallist/-/yallist-5.0.0.tgz",
++      "integrity": "sha512-YgvUTfwqyc7UXVMrB+SImsVYSmTS8X/tSrtdNZMImM+n7+QTriRXyXim0mBrTXNeqzVF0KWGgHPeiyViFFrNDw=="
      },
      "node_modules/nth-check": {
        "version": "2.1.1",
-@@ -26122,7 +26801,9 @@
+@@ -26763,7 +27432,9 @@
        "license": "ISC",
        "dependencies": {
          "wrappy": "1"
@@ -3934,7 +3610,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/onetime": {
        "version": "5.1.2",
-@@ -26138,6 +26819,19 @@
+@@ -26779,6 +27450,19 @@
          "url": "https://github.com/sponsors/sindresorhus"
        }
      },
@@ -3954,7 +3630,7 @@ index 5607a09..44ec9a4 100644
      "node_modules/open": {
        "version": "10.2.0",
        "resolved": "https://registry.npmjs.org/open/-/open-10.2.0.tgz",
-@@ -26194,7 +26888,9 @@
+@@ -26835,7 +27519,9 @@
        },
        "engines": {
          "node": ">= 0.8.0"
@@ -3963,9 +3639,9 @@ index 5607a09..44ec9a4 100644
 +      "resolved": "https://registry.npmjs.org/optionator/-/optionator-0.9.3.tgz",
 +      "integrity": "sha512-JjCoypp+jKn1ttEFExxhetCKeJt9zhAgAve5FXHixTvFDW/5aEktX9bufBKLRRMdU7bNtpLfcGu94B3cdEJgjg=="
      },
-     "node_modules/os-homedir": {
-       "version": "1.0.2",
-@@ -26322,7 +27018,9 @@
+     "node_modules/orderedmap": {
+       "version": "2.1.1",
+@@ -26949,7 +27635,9 @@
        "license": "MIT",
        "engines": {
          "node": ">=8"
@@ -3976,7 +3652,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/p-limit": {
        "version": "3.1.0",
-@@ -26335,7 +27033,9 @@
+@@ -26962,7 +27650,9 @@
        },
        "funding": {
          "url": "https://github.com/sponsors/sindresorhus"
@@ -3987,7 +3663,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/p-locate": {
        "version": "5.0.0",
-@@ -26348,7 +27048,9 @@
+@@ -26975,7 +27665,9 @@
        },
        "funding": {
          "url": "https://github.com/sponsors/sindresorhus"
@@ -3998,7 +3674,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/p-map": {
        "version": "7.0.3",
-@@ -26404,7 +27106,9 @@
+@@ -27031,7 +27723,9 @@
        "license": "MIT",
        "engines": {
          "node": ">=6"
@@ -4009,7 +3685,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/pac-proxy-agent": {
        "version": "7.1.0",
-@@ -26812,7 +27516,9 @@
+@@ -27439,7 +28133,9 @@
        "license": "MIT",
        "engines": {
          "node": ">=8"
@@ -4020,7 +3696,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/path-is-absolute": {
        "version": "1.0.1",
-@@ -26820,7 +27526,9 @@
+@@ -27447,7 +28143,9 @@
        "license": "MIT",
        "engines": {
          "node": ">=0.10.0"
@@ -4031,7 +3707,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/path-is-inside": {
        "version": "1.0.2",
-@@ -26834,11 +27542,15 @@
+@@ -27461,11 +28159,15 @@
        "license": "MIT",
        "engines": {
          "node": ">=8"
@@ -4049,7 +3725,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/path-scurry": {
        "version": "1.11.1",
-@@ -26870,7 +27582,9 @@
+@@ -27498,7 +28200,9 @@
        "license": "MIT",
        "engines": {
          "node": ">=8"
@@ -4060,7 +3736,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/pathe": {
        "version": "2.0.3",
-@@ -26955,7 +27669,9 @@
+@@ -27582,7 +28286,9 @@
        "license": "MIT",
        "engines": {
          "node": ">=4"
@@ -4071,7 +3747,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/pikaday": {
        "version": "1.8.2",
-@@ -27029,7 +27745,9 @@
+@@ -27656,7 +28362,9 @@
        "license": "MIT",
        "engines": {
          "node": ">= 6"
@@ -4082,7 +3758,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/pixelmatch": {
        "version": "7.1.0",
-@@ -27142,7 +27860,9 @@
+@@ -27769,7 +28477,9 @@
        },
        "engines": {
          "node": ">=8"
@@ -4093,7 +3769,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/pkg-dir/node_modules/find-up": {
        "version": "4.1.0",
-@@ -27154,7 +27874,9 @@
+@@ -27781,7 +28491,9 @@
        },
        "engines": {
          "node": ">=8"
@@ -4104,7 +3780,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/pkg-dir/node_modules/locate-path": {
        "version": "5.0.0",
-@@ -27165,7 +27887,9 @@
+@@ -27792,7 +28504,9 @@
        },
        "engines": {
          "node": ">=8"
@@ -4115,7 +3791,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/pkg-dir/node_modules/p-limit": {
        "version": "2.3.0",
-@@ -27179,7 +27903,9 @@
+@@ -27806,7 +28520,9 @@
        },
        "funding": {
          "url": "https://github.com/sponsors/sindresorhus"
@@ -4126,7 +3802,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/pkg-dir/node_modules/p-locate": {
        "version": "4.1.0",
-@@ -27190,7 +27916,9 @@
+@@ -27817,7 +28533,9 @@
        },
        "engines": {
          "node": ">=8"
@@ -4137,7 +3813,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/playwright": {
        "version": "1.56.1",
-@@ -27489,7 +28217,9 @@
+@@ -28115,7 +28833,9 @@
        "license": "MIT",
        "engines": {
          "node": ">= 0.8.0"
@@ -4148,7 +3824,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/prepend-http": {
        "version": "1.0.4",
-@@ -27567,7 +28297,9 @@
+@@ -28193,7 +28913,9 @@
        },
        "funding": {
          "url": "https://github.com/chalk/ansi-styles?sponsor=1"
@@ -4159,7 +3835,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/pretty-ms": {
        "version": "9.0.0",
-@@ -27597,7 +28329,9 @@
+@@ -28213,7 +28935,9 @@
      "node_modules/process-nextick-args": {
        "version": "2.0.1",
        "dev": true,
@@ -4170,7 +3846,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/process-warning": {
        "version": "5.0.0",
-@@ -27670,7 +28404,9 @@
+@@ -28481,7 +29205,9 @@
      },
      "node_modules/proto-list": {
        "version": "1.2.4",
@@ -4181,7 +3857,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/protobufjs": {
        "version": "7.5.0",
-@@ -27770,7 +28506,9 @@
+@@ -28581,7 +29307,9 @@
      },
      "node_modules/proxy-from-env": {
        "version": "1.1.0",
@@ -4192,7 +3868,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/pseudomap": {
        "version": "1.0.2",
-@@ -27938,7 +28676,9 @@
+@@ -28750,7 +29478,9 @@
        "license": "MIT",
        "engines": {
          "node": ">=6"
@@ -4201,9 +3877,9 @@ index 5607a09..44ec9a4 100644
 +      "resolved": "https://registry.npmjs.org/punycode/-/punycode-2.3.0.tgz",
 +      "integrity": "sha512-rRV+zQD8tVFys26lAGR9WUuS4iUAngJScM+ZRSKtvl5tKeZ2t5bvdNFdNHBW9FWR4guGHlgmsZ1G7BSm2wTbuA=="
      },
-     "node_modules/puppeteer": {
-       "version": "24.20.0",
-@@ -28060,7 +28800,9 @@
+     "node_modules/punycode.js": {
+       "version": "2.3.1",
+@@ -28881,7 +29611,9 @@
            "url": "https://feross.org/support"
          }
        ],
@@ -4214,7 +3890,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/quick-format-unescaped": {
        "version": "4.0.4",
-@@ -28125,7 +28867,9 @@
+@@ -28962,7 +29694,9 @@
        },
        "bin": {
          "rc": "cli.js"
@@ -4225,7 +3901,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/rc/node_modules/ini": {
        "version": "1.3.8",
-@@ -28139,7 +28883,9 @@
+@@ -28976,7 +29710,9 @@
        "license": "MIT",
        "engines": {
          "node": ">=0.10.0"
@@ -4236,7 +3912,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/react": {
        "version": "19.2.0",
-@@ -28277,7 +29023,9 @@
+@@ -29100,7 +29836,9 @@
      "node_modules/react-is": {
        "version": "18.2.0",
        "dev": true,
@@ -4247,7 +3923,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/react-reconciler": {
        "version": "0.33.0",
-@@ -28504,12 +29252,16 @@
+@@ -29327,12 +30065,16 @@
          "safe-buffer": "~5.1.1",
          "string_decoder": "~1.1.1",
          "util-deprecate": "~1.0.1"
@@ -4266,7 +3942,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/readdirp": {
        "version": "3.6.0",
-@@ -28801,14 +29553,18 @@
+@@ -29606,14 +30348,18 @@
        "license": "MIT",
        "engines": {
          "node": ">=0.10.0"
@@ -4287,7 +3963,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/require-in-the-middle": {
        "version": "7.5.1",
-@@ -28861,7 +29617,9 @@
+@@ -29666,7 +30412,9 @@
        },
        "engines": {
          "node": ">=8"
@@ -4298,7 +3974,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/resolve-cwd/node_modules/resolve-from": {
        "version": "5.0.0",
-@@ -28869,7 +29627,9 @@
+@@ -29674,7 +30422,9 @@
        "license": "MIT",
        "engines": {
          "node": ">=8"
@@ -4309,7 +3985,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/resolve-from": {
        "version": "4.0.0",
-@@ -28886,7 +29646,9 @@
+@@ -29691,7 +30441,9 @@
        "license": "MIT",
        "funding": {
          "url": "https://github.com/privatenumber/resolve-pkg-maps?sponsor=1"
@@ -4320,7 +3996,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/resolve-url": {
        "version": "0.2.1",
-@@ -28966,7 +29728,9 @@
+@@ -29771,7 +30523,9 @@
        "engines": {
          "iojs": ">=1.0.0",
          "node": ">=0.10.0"
@@ -4331,7 +4007,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/rfdc": {
        "version": "1.4.1",
-@@ -29260,7 +30024,9 @@
+@@ -30030,7 +30784,9 @@
        "license": "MIT",
        "dependencies": {
          "queue-microtask": "^1.2.2"
@@ -4342,7 +4018,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/rxjs": {
        "version": "7.8.1",
-@@ -29314,7 +30080,9 @@
+@@ -30084,7 +30840,9 @@
            "url": "https://feross.org/support"
          }
        ],
@@ -4353,7 +4029,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/safe-push-apply": {
        "version": "1.0.0",
-@@ -29909,14 +30677,18 @@
+@@ -30687,14 +31445,18 @@
        },
        "engines": {
          "node": ">=8"
@@ -4373,8 +4049,8 @@ index 5607a09..44ec9a4 100644
 +      "integrity": "sha512-7++dFhtcx3353uBaq8DDR4NuxBetBzC7ZQOhmTQInHEd6bSrXdiEyzCvG07Z44UYdLShWUyXt5M/yhz8ekcb1A=="
      },
      "node_modules/shell-quote": {
-       "version": "1.8.1",
-@@ -30013,7 +30785,9 @@
+       "version": "1.8.3",
+@@ -30794,7 +31556,9 @@
      },
      "node_modules/signal-exit": {
        "version": "3.0.7",
@@ -4385,7 +4061,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/signale": {
        "version": "1.4.0",
-@@ -30128,7 +30902,9 @@
+@@ -30909,7 +31673,9 @@
            "url": "https://feross.org/support"
          }
        ],
@@ -4396,7 +4072,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/simple-get": {
        "version": "4.0.1",
-@@ -30151,7 +30927,9 @@
+@@ -30932,7 +31698,9 @@
          "decompress-response": "^6.0.0",
          "once": "^1.3.1",
          "simple-concat": "^1.0.0"
@@ -4406,8 +4082,8 @@ index 5607a09..44ec9a4 100644
 +      "integrity": "sha512-brv7p5WgH0jmQJr1ZDDfKDOSeWWg+OVypG99A/5vYGPqJ6pxiaHLy8nxtFjBA7oMa01ebA9gfh1uMCFqOuXxvA=="
      },
      "node_modules/simple-git": {
-       "version": "3.28.0",
-@@ -30245,7 +31023,9 @@
+       "version": "3.36.0",
+@@ -31028,7 +31796,9 @@
        "license": "MIT",
        "engines": {
          "node": ">=8"
@@ -4418,7 +4094,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/slice-ansi": {
        "version": "7.1.0",
-@@ -30426,7 +31206,9 @@
+@@ -31260,7 +32030,9 @@
        "license": "BSD-3-Clause",
        "engines": {
          "node": ">=0.10.0"
@@ -4429,7 +4105,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/source-map-js": {
        "version": "1.2.1",
-@@ -30525,12 +31307,16 @@
+@@ -31359,12 +32131,16 @@
        "license": "ISC",
        "engines": {
          "node": ">= 10.x"
@@ -4448,7 +4124,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/ssh-config": {
        "version": "5.0.4",
-@@ -30546,14 +31332,18 @@
+@@ -31390,14 +32166,18 @@
        },
        "engines": {
          "node": ">=10"
@@ -4469,7 +4145,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/stackback": {
        "version": "0.0.2",
-@@ -30682,11 +31472,15 @@
+@@ -31604,11 +32384,15 @@
        "license": "MIT",
        "dependencies": {
          "safe-buffer": "~5.1.0"
@@ -4487,7 +4163,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/string-argv": {
        "version": "0.3.2",
-@@ -30720,7 +31514,9 @@
+@@ -31643,7 +32427,9 @@
        },
        "engines": {
          "node": ">=8"
@@ -4498,7 +4174,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/string-width-cjs": {
        "name": "string-width",
-@@ -30803,7 +31599,9 @@
+@@ -31726,7 +32512,9 @@
        },
        "engines": {
          "node": ">=8"
@@ -4509,7 +4185,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/strip-ansi-cjs": {
        "name": "strip-ansi",
-@@ -30869,7 +31667,9 @@
+@@ -31792,7 +32580,9 @@
        },
        "funding": {
          "url": "https://github.com/sponsors/sindresorhus"
@@ -4520,7 +4196,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/strip-literal": {
        "version": "3.1.0",
-@@ -31019,7 +31819,9 @@
+@@ -31944,7 +32734,9 @@
        },
        "engines": {
          "node": ">=8"
@@ -4531,7 +4207,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/supports-hyperlinks": {
        "version": "3.1.0",
-@@ -31044,7 +31846,9 @@
+@@ -31969,7 +32761,9 @@
        },
        "funding": {
          "url": "https://github.com/sponsors/ljharb"
@@ -4542,7 +4218,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/symbol-tree": {
        "version": "3.2.4",
-@@ -31200,7 +32004,9 @@
+@@ -32111,7 +32905,9 @@
        "dependencies": {
          "debug": "4.3.1",
          "is2": "^2.0.6"
@@ -4553,7 +4229,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/tcp-port-used/node_modules/debug": {
        "version": "4.3.1",
-@@ -31216,7 +32022,9 @@
+@@ -32127,7 +32923,9 @@
          "supports-color": {
            "optional": true
          }
@@ -4564,7 +4240,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/temp-dir": {
        "version": "3.0.0",
-@@ -31224,7 +32032,9 @@
+@@ -32135,7 +32933,9 @@
        "license": "MIT",
        "engines": {
          "node": ">=14.16"
@@ -4575,7 +4251,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/tempfile": {
        "version": "5.0.0",
-@@ -31238,7 +32048,9 @@
+@@ -32149,7 +32949,9 @@
        },
        "funding": {
          "url": "https://github.com/sponsors/sindresorhus"
@@ -4586,7 +4262,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/tempy": {
        "version": "3.1.0",
-@@ -31427,7 +32239,9 @@
+@@ -32338,7 +33140,9 @@
        },
        "engines": {
          "node": ">=8"
@@ -4596,8 +4272,8 @@ index 5607a09..44ec9a4 100644
 +      "integrity": "sha512-cAGWPIyOHU6zlmg88jwm7VRyXnMN7iV68OGAbYDk/Mh/xC/pzVPlQtY6ngoIH/5/tciuhGfvESU8GrHrcxD56w=="
      },
      "node_modules/test-exclude/node_modules/brace-expansion": {
-       "version": "1.1.11",
-@@ -31708,7 +32522,9 @@
+       "version": "1.1.14",
+@@ -32650,7 +33454,9 @@
      },
      "node_modules/tr46": {
        "version": "0.0.3",
@@ -4608,7 +4284,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/traverse": {
        "version": "0.6.8",
-@@ -32081,7 +32897,9 @@
+@@ -33016,7 +33822,9 @@
        },
        "engines": {
          "node": ">= 0.8.0"
@@ -4619,7 +4295,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/type-detect": {
        "version": "4.0.8",
-@@ -32534,7 +33352,9 @@
+@@ -33474,7 +34282,9 @@
        "license": "MIT",
        "engines": {
          "node": ">= 10.0.0"
@@ -4630,7 +4306,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/unpipe": {
        "version": "1.0.0",
-@@ -32752,7 +33572,9 @@
+@@ -33728,7 +34538,9 @@
        "license": "BSD-2-Clause",
        "dependencies": {
          "punycode": "^2.1.0"
@@ -4641,7 +4317,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/urix": {
        "version": "0.1.0",
-@@ -32803,7 +33625,9 @@
+@@ -33779,7 +34591,9 @@
      },
      "node_modules/util-deprecate": {
        "version": "1.0.2",
@@ -4652,7 +4328,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/uuid": {
        "version": "10.0.0",
-@@ -33515,7 +34339,9 @@
+@@ -34490,7 +35304,9 @@
        },
        "bin": {
          "installServerIntoExtension": "bin/installServerIntoExtension"
@@ -4663,7 +4339,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/vscode-languageserver-protocol": {
        "version": "3.17.5",
-@@ -33523,7 +34349,9 @@
+@@ -34498,7 +35314,9 @@
        "dependencies": {
          "vscode-jsonrpc": "8.2.0",
          "vscode-languageserver-types": "3.17.5"
@@ -4674,7 +4350,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/vscode-languageserver-protocol/node_modules/vscode-jsonrpc": {
        "version": "8.2.0",
-@@ -33541,7 +34369,9 @@
+@@ -34516,7 +35334,9 @@
      },
      "node_modules/vscode-languageserver-types": {
        "version": "3.17.5",
@@ -4685,7 +4361,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/vscode-uri": {
        "version": "3.1.0",
-@@ -34054,7 +34884,9 @@
+@@ -35035,7 +35855,9 @@
      },
      "node_modules/webidl-conversions": {
        "version": "3.0.1",
@@ -4696,7 +4372,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/webpack-sources": {
        "version": "3.3.3",
-@@ -34100,7 +34932,9 @@
+@@ -35081,7 +35903,9 @@
        "dependencies": {
          "tr46": "~0.0.3",
          "webidl-conversions": "^3.0.0"
@@ -4707,7 +4383,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/which": {
        "version": "2.0.2",
-@@ -34113,7 +34947,9 @@
+@@ -35094,7 +35918,9 @@
        },
        "engines": {
          "node": ">= 8"
@@ -4718,7 +4394,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/which-boxed-primitive": {
        "version": "1.1.1",
-@@ -34189,6 +35025,16 @@
+@@ -35170,6 +35996,16 @@
          "url": "https://github.com/sponsors/ljharb"
        }
      },
@@ -4735,7 +4411,7 @@ index 5607a09..44ec9a4 100644
      "node_modules/which-typed-array": {
        "version": "1.1.19",
        "resolved": "https://registry.npmjs.org/which-typed-array/-/which-typed-array-1.1.19.tgz",
-@@ -34335,7 +35181,9 @@
+@@ -35315,7 +36151,9 @@
        },
        "funding": {
          "url": "https://github.com/chalk/wrap-ansi?sponsor=1"
@@ -4746,7 +4422,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/wrap-ansi-cjs": {
        "name": "wrap-ansi",
-@@ -34356,7 +35204,9 @@
+@@ -35336,7 +36174,9 @@
      },
      "node_modules/wrappy": {
        "version": "1.0.2",
@@ -4757,7 +4433,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/write-file-atomic": {
        "version": "4.0.2",
-@@ -34368,7 +35218,9 @@
+@@ -35348,7 +36188,9 @@
        },
        "engines": {
          "node": "^12.13.0 || ^14.15.0 || >=16.0.0"
@@ -4768,7 +4444,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/ws": {
        "version": "8.18.3",
-@@ -34420,7 +35272,9 @@
+@@ -35400,7 +36242,9 @@
      "node_modules/xml": {
        "version": "1.0.1",
        "dev": true,
@@ -4779,7 +4455,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/xml-name-validator": {
        "version": "4.0.0",
-@@ -34460,7 +35314,9 @@
+@@ -35440,7 +36284,9 @@
        "license": "ISC",
        "engines": {
          "node": ">=10"
@@ -4790,7 +4466,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/yallist": {
        "version": "2.1.2",
-@@ -34494,14 +35350,18 @@
+@@ -35478,14 +36324,18 @@
        },
        "engines": {
          "node": ">=12"
@@ -4811,7 +4487,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/yargs-unparser": {
        "version": "2.0.0",
-@@ -34534,7 +35394,9 @@
+@@ -35518,7 +36368,9 @@
        "license": "ISC",
        "engines": {
          "node": ">=12"
@@ -4822,7 +4498,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/yauzl": {
        "version": "2.10.0",
-@@ -34564,7 +35426,9 @@
+@@ -35547,7 +36399,9 @@
        },
        "funding": {
          "url": "https://github.com/sponsors/sindresorhus"
@@ -4833,7 +4509,7 @@ index 5607a09..44ec9a4 100644
      },
      "node_modules/yoctocolors": {
        "version": "2.0.0",
-@@ -34828,6 +35692,84 @@
+@@ -35809,6 +36663,84 @@
        "version": "0.0.0",
        "devDependencies": {}
      },
@@ -4918,7 +4594,7 @@ index 5607a09..44ec9a4 100644
      "packages/lib_ai_configuration": {
        "name": "@gitlab-org/ai-configuration",
        "version": "0.0.0",
-@@ -40060,4 +41002,4 @@
+@@ -41495,4 +42427,4 @@
        }
      }
    }
@@ -4926,10 +4602,10 @@ index 5607a09..44ec9a4 100644
 +}
 \ No newline at end of file
 diff --git c/package.json i/package.json
-index 97a2104..6002fb9 100644
+index a5f3bd6..0aa8b3e 100644
 --- c/package.json
 +++ i/package.json
-@@ -179,7 +179,8 @@
+@@ -184,7 +184,8 @@
      "ts-node": "^10.9.2",
      "tsx": "^4.20.4",
      "type-fest": "^4.41.0",
diff --git a/pkgs/by-name/gi/gitlab-duo/package.nix b/pkgs/by-name/gi/gitlab-duo/package.nix
index e20b66d39fa9..c211fe1785db 100644
--- a/pkgs/by-name/gi/gitlab-duo/package.nix
+++ b/pkgs/by-name/gi/gitlab-duo/package.nix
@@ -8,10 +8,11 @@
   patch-package,
   stdenv,
   versionCheckHook,
+  ripgrep,
 }:
 buildNpmPackage (finalAttrs: {
   pname = "gitlab-duo";
-  version = "8.67.0";
+  version = "8.89.0";
 
   # DOCS https://gitlab.com/gitlab-org/editor-extensions/gitlab-lsp#node-version
   nodejs = nodejs_22;
@@ -21,7 +22,7 @@ buildNpmPackage (finalAttrs: {
     owner = "editor-extensions";
     repo = "gitlab-lsp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-GnL3720MwiWtC7lHA4CrfiZUTeOV+ytWFii16OKGbAM=";
+    hash = "sha256-AiC0xxk8d/2rvRGm31vWqRuJ7nzMrITTGabv7v1LpOA=";
   };
 
   patches = [
@@ -30,13 +31,9 @@ buildNpmPackage (finalAttrs: {
     ./missing-hashes.patch
   ];
 
-  # PATCH: Only build for the current platform, not all targets
-  postPatch = ''
-    sed -i 's/SUPPORTED_TARGETS=".\+"/SUPPORTED_TARGETS="bun-$TARGET"/' packages/cli/scripts/compile_executables.sh
-  '';
-
   npmFlags = [ "--install-links" ];
-  npmDepsHash = "sha256-9b73NGu3GO5Sgus7BZ7WvOaXBvQ3UrW9BUTk6NwH+uY=";
+  npmDepsHash = "sha256-U/dwfYZqy/1CM+Emz1w44mAzY24Z8vKWBXSzSqeVmnY=";
+  npmRebuildFlags = [ "--ignore-scripts" ];
   npmBuildScript = "build:binary";
   npmWorkspace = "@gitlab/duo-cli";
   nativeBuildInputs = [
@@ -48,6 +45,8 @@ buildNpmPackage (finalAttrs: {
   env.ELECTRON_SKIP_BINARY_DOWNLOAD = "true";
   env.PUPPETEER_SKIP_DOWNLOAD = "true";
   env.TARGET = "${stdenv.targetPlatform.node.platform}-${stdenv.targetPlatform.node.arch}";
+  env.SUPPORTED_TARGETS = "bun-${stdenv.targetPlatform.node.platform}-${stdenv.targetPlatform.node.arch}";
+  env.SKIP_RIPGREP_BUNDLE = 1;
 
   postConfigure = ''
     patchShebangs --build ./packages/cli/scripts
@@ -59,6 +58,9 @@ buildNpmPackage (finalAttrs: {
 
     install -Dm755 packages/cli/bin/duo-$TARGET $out/bin/duo
 
+    wrapProgram $out/bin/duo \
+      --prefix PATH : ${lib.getExe ripgrep}
+
     runHook postInstall
   '';
 
diff --git a/pkgs/by-name/gi/gitlab-duo/update.sh b/pkgs/by-name/gi/gitlab-duo/update.sh
index 5d1148543a0e..784b159efc01 100755
--- a/pkgs/by-name/gi/gitlab-duo/update.sh
+++ b/pkgs/by-name/gi/gitlab-duo/update.sh
@@ -1,5 +1,5 @@
 #! /usr/bin/env nix-shell
-#! nix-shell -I nixpkgs=./. -i bash -p git jaq prefetch-npm-deps nix-update npm-lockfile-fix
+#! nix-shell -I nixpkgs=./. -i bash -p git jaq prefetch-npm-deps nix-update npm-lockfile-fix nodejs_22
 set -euo pipefail
 
 # Get new Gitlab Duo release
@@ -45,7 +45,7 @@ npm install --package-lock-only --ignore-scripts
 npm-lockfile-fix package-lock.json
 npmDepsHash="$(prefetch-npm-deps package-lock.json)"
 git add -A
-patch="$(git diff --cached)"
+patch="$(git diff --cached --no-ext-diff)"
 popd
 
 # Update nix expression with new hashes
