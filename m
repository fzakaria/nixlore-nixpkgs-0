From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eslint: 10.15.0 -> 10.16.0
Date: Fri, 27 Nov 2026 20:43:13 +0000
Message-ID: <594336.patch.3ef1823397dd@nixpkgs.nixlore.dev>
In-Reply-To: <594336@nixpkgs.nixlore.dev>
References: <594336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594336/commits/3ef1823397ddbf44987a758973236cc13cbf78bd
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/eslint/eslint/blob/refs/tags/v10.16.0/CHANGELOG.md
---
 pkgs/by-name/es/eslint/package-lock.json | 960 ++++++++++++-----------
 pkgs/by-name/es/eslint/package.nix       |   6 +-
 2 files changed, 493 insertions(+), 473 deletions(-)

diff --git a/pkgs/by-name/es/eslint/package-lock.json b/pkgs/by-name/es/eslint/package-lock.json
index 879443d80701..3091e61be1b5 100644
--- a/pkgs/by-name/es/eslint/package-lock.json
+++ b/pkgs/by-name/es/eslint/package-lock.json
@@ -1,12 +1,12 @@
 {
   "name": "eslint",
-  "version": "10.15.0",
+  "version": "10.16.0",
   "lockfileVersion": 3,
   "requires": true,
   "packages": {
     "": {
       "name": "eslint",
-      "version": "10.15.0",
+      "version": "10.16.0",
       "license": "MIT",
       "workspaces": [
         "packages/*"
@@ -14,7 +14,7 @@
       "dependencies": {
         "@eslint-community/eslint-utils": "^4.8.0",
         "@eslint-community/regexpp": "^4.12.2",
-        "@eslint/config-array": "^0.23.6",
+        "@eslint/config-array": "^0.23.7",
         "@eslint/config-helpers": "^0.7.0",
         "@eslint/core": "^1.2.1",
         "@eslint/plugin-kit": "^0.7.3",
@@ -92,7 +92,7 @@
         "mocha": "^11.7.1",
         "node-polyfill-webpack-plugin": "^1.0.3",
         "npm-license": "^0.3.3",
-        "prettier": "3.9.10",
+        "prettier": "3.10.1",
         "progress": "^2.0.3",
         "proxyquire": "^2.0.1",
         "regenerator-runtime": "^0.14.0",
@@ -213,9 +213,9 @@
       }
     },
     "node_modules/@asamuzakjp/dom-selector": {
-      "version": "10.0.6",
-      "resolved": "https://registry.npmjs.org/@asamuzakjp/dom-selector/-/dom-selector-10.0.6.tgz",
-      "integrity": "sha512-thWv2/7bV1vrCp+tNo8eR8GfpmFh5PhYmDPMNqoYQsPyhLSd8UhV+IZTpKIQ1TGvKKTIV0h9xwEgx7mpx81Zjw==",
+      "version": "10.0.7",
+      "resolved": "https://registry.npmjs.org/@asamuzakjp/dom-selector/-/dom-selector-10.0.7.tgz",
+      "integrity": "sha512-fWUO6pa4z2WBAWbcHsfWIT7SVqjzxi/kqd0M92naZNEcgKO7RQ57IuMTesH5+3bnhO+b41nT6qGYTB8Di4JRUw==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
@@ -254,21 +254,21 @@
       }
     },
     "node_modules/@babel/core": {
-      "version": "7.29.13",
-      "resolved": "https://registry.npmjs.org/@babel/core/-/core-7.29.13.tgz",
-      "integrity": "sha512-j1nvOQCZYSgp7HLmisnCXFTpVvFODiijQ9QHkORfGKWH6YDtskTEeCJS7eV545GZ9UBzrq0e2xsOd5QQ5PjIqw==",
+      "version": "7.29.16",
+      "resolved": "https://registry.npmjs.org/@babel/core/-/core-7.29.16.tgz",
+      "integrity": "sha512-qK40pOeReBJY7B0JX6CCIfauMLAa0IlvuVYJ+aZBYLVJwmNUTvsQcEu0En9hVMmNjeSUSQYwvpi1JgXn5imIQw==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
         "@babel/code-frame": "^7.29.7",
-        "@babel/generator": "^7.29.13",
+        "@babel/generator": "^7.29.16",
         "@babel/helper-compilation-targets": "^7.29.13",
-        "@babel/helper-module-transforms": "^7.29.13",
-        "@babel/helpers": "^7.29.13",
-        "@babel/parser": "^7.29.13",
+        "@babel/helper-module-transforms": "^7.29.16",
+        "@babel/helpers": "^7.29.16",
+        "@babel/parser": "^7.29.15",
         "@babel/template": "^7.29.7",
-        "@babel/traverse": "^7.29.13",
-        "@babel/types": "^7.29.11",
+        "@babel/traverse": "^7.29.16",
+        "@babel/types": "^7.29.15",
         "@jridgewell/remapping": "^2.3.5",
         "convert-source-map": "^2.0.0",
         "debug": "^4.1.0",
@@ -295,14 +295,14 @@
       }
     },
     "node_modules/@babel/generator": {
-      "version": "7.29.14",
-      "resolved": "https://registry.npmjs.org/@babel/generator/-/generator-7.29.14.tgz",
-      "integrity": "sha512-qSY56jgW5JnSXzuekLVil6zaOQxOCtOHidr65KkaMBw772IuAY28Qx4ZykAcDn8+FRF15qk80XzKwgSc/RYW6g==",
+      "version": "7.29.16",
+      "resolved": "https://registry.npmjs.org/@babel/generator/-/generator-7.29.16.tgz",
+      "integrity": "sha512-yRtddtrcYdLJt0l70aP7usb2YpMHNXAdAvJW2hXdka5boR4vKMS/F5BTR5sULkbht9xPk/EKzbY2mCczMutZqQ==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@babel/parser": "^7.29.14",
-        "@babel/types": "^7.29.14",
+        "@babel/parser": "^7.29.15",
+        "@babel/types": "^7.29.15",
         "@jridgewell/gen-mapping": "^0.3.12",
         "@jridgewell/trace-mapping": "^0.3.28",
         "jsesc": "^3.0.2"
@@ -369,18 +369,18 @@
       "license": "ISC"
     },
     "node_modules/@babel/helper-create-class-features-plugin": {
-      "version": "7.29.13",
-      "resolved": "https://registry.npmjs.org/@babel/helper-create-class-features-plugin/-/helper-create-class-features-plugin-7.29.13.tgz",
-      "integrity": "sha512-fo8/Fr44/DMV71FQjk/HA0Npmu3bo5DFoWTCW1dhUR8Vx3NFfAVeEy0TbcBpt4e+hd2QhdmWgmspHo/9iWj8RA==",
+      "version": "7.29.16",
+      "resolved": "https://registry.npmjs.org/@babel/helper-create-class-features-plugin/-/helper-create-class-features-plugin-7.29.16.tgz",
+      "integrity": "sha512-WtgkoMdh0RChZDUirmEzuMRHzswXUyIIiq13tHBgP0mvYuaDWlMK73vsatiba0Q1dsxWCeIceg9q8GE5GynFlw==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
         "@babel/helper-annotate-as-pure": "^7.29.7",
-        "@babel/helper-member-expression-to-functions": "^7.29.7",
+        "@babel/helper-member-expression-to-functions": "^7.29.14",
         "@babel/helper-optimise-call-expression": "^7.29.7",
-        "@babel/helper-replace-supers": "^7.29.7",
+        "@babel/helper-replace-supers": "^7.29.16",
         "@babel/helper-skip-transparent-expression-wrappers": "^7.29.13",
-        "@babel/traverse": "^7.29.13",
+        "@babel/traverse": "^7.29.16",
         "semver": "^6.3.1"
       },
       "engines": {
@@ -485,15 +485,15 @@
       }
     },
     "node_modules/@babel/helper-module-transforms": {
-      "version": "7.29.14",
-      "resolved": "https://registry.npmjs.org/@babel/helper-module-transforms/-/helper-module-transforms-7.29.14.tgz",
-      "integrity": "sha512-2XDvQVd9JESaOgGc4jT2/jquTAO7ppA5noTZQqH+MmZ89yjCzScLwtCPbWtkPZylL+TLWR49IwWmk+QkRR4GsA==",
+      "version": "7.29.16",
+      "resolved": "https://registry.npmjs.org/@babel/helper-module-transforms/-/helper-module-transforms-7.29.16.tgz",
+      "integrity": "sha512-jzdW9nRNJXbNAfcbtfZA75vcQK8c/PRniwNL1KIQukiptryb5JlCl+nwi3idOSj611tMgiZxb9PuKg1FI0BvVQ==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
         "@babel/helper-module-imports": "^7.29.7",
         "@babel/helper-validator-identifier": "^7.29.7",
-        "@babel/traverse": "^7.29.14"
+        "@babel/traverse": "^7.29.16"
       },
       "engines": {
         "node": ">=6.9.0"
@@ -544,15 +544,15 @@
       }
     },
     "node_modules/@babel/helper-replace-supers": {
-      "version": "7.29.7",
-      "resolved": "https://registry.npmjs.org/@babel/helper-replace-supers/-/helper-replace-supers-7.29.7.tgz",
-      "integrity": "sha512-atfGXWSeCiF4DnKZIfmJfQRkSw9b9gNNXR1kqKjbhG4pGYCOnkp8OcTB8E3NXjBu8NpheSnOeNKz8KT7UNFTmQ==",
+      "version": "7.29.16",
+      "resolved": "https://registry.npmjs.org/@babel/helper-replace-supers/-/helper-replace-supers-7.29.16.tgz",
+      "integrity": "sha512-dO04oKhF0qDY0xnuZPF8t34lYkuhimqJ4skwGHEPPAmtxMKH2KS5lGdIbFrgz5tQPWqtyPMBbHfpyJLQacpE1Q==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@babel/helper-member-expression-to-functions": "^7.29.7",
+        "@babel/helper-member-expression-to-functions": "^7.29.14",
         "@babel/helper-optimise-call-expression": "^7.29.7",
-        "@babel/traverse": "^7.29.7"
+        "@babel/traverse": "^7.29.16"
       },
       "engines": {
         "node": ">=6.9.0"
@@ -576,9 +576,9 @@
       }
     },
     "node_modules/@babel/helper-string-parser": {
-      "version": "7.29.14",
-      "resolved": "https://registry.npmjs.org/@babel/helper-string-parser/-/helper-string-parser-7.29.14.tgz",
-      "integrity": "sha512-CXvKMFvM80ihI7Vox9jb+kQjnyjESQNPM+vB7U0Zz6TWuZA+Z/FL0QPMH300h33qJtIx+REeBhXqWOPW48TcAQ==",
+      "version": "7.29.15",
+      "resolved": "https://registry.npmjs.org/@babel/helper-string-parser/-/helper-string-parser-7.29.15.tgz",
+      "integrity": "sha512-C2FuapQ2Kh1OnVHAoLi5rD3GBJ8COb9Q609T6HEpLqaBAo560PDP5OxBE5dCI/h951MBO/+bCUYU5SZ+8ZlV+w==",
       "dev": true,
       "license": "MIT",
       "engines": {
@@ -605,42 +605,42 @@
       }
     },
     "node_modules/@babel/helper-wrap-function": {
-      "version": "7.29.14",
-      "resolved": "https://registry.npmjs.org/@babel/helper-wrap-function/-/helper-wrap-function-7.29.14.tgz",
-      "integrity": "sha512-sBCQEL5D9MYOI5RvWpYtXJBeFLuGGI40hU7wW4WtDvuSZGi0zDV+cn8y9sJWD5rKpjZdsde0+oJniLbU2vdfIg==",
+      "version": "7.29.15",
+      "resolved": "https://registry.npmjs.org/@babel/helper-wrap-function/-/helper-wrap-function-7.29.15.tgz",
+      "integrity": "sha512-14dKROQSpuNYPw+4wpADe87YLS1VnP/ua3gKTRpEAX1ErBayLMgK/KpWbCP/uYiCSBAVGp/a7bY8MqRfFNRqOQ==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
         "@babel/template": "^7.29.7",
-        "@babel/traverse": "^7.29.14",
-        "@babel/types": "^7.29.14"
+        "@babel/traverse": "^7.29.15",
+        "@babel/types": "^7.29.15"
       },
       "engines": {
         "node": ">=6.9.0"
       }
     },
     "node_modules/@babel/helpers": {
-      "version": "7.29.14",
-      "resolved": "https://registry.npmjs.org/@babel/helpers/-/helpers-7.29.14.tgz",
-      "integrity": "sha512-6E3Mi1r0B0umq6vmZa4/78q+64fqO2YY0THUdjDPKUCKhNb0yQy5NQIaPHCSD3ryTgiTss//P4JsWS80AsZ6LQ==",
+      "version": "7.29.16",
+      "resolved": "https://registry.npmjs.org/@babel/helpers/-/helpers-7.29.16.tgz",
+      "integrity": "sha512-JGNbyEyvOAvceLDQoO6b/w/HbW6KX3sdWgrPCFcAyHfhfsqRoRN14vfaG3GZ90g2dVK7UEe65giopuldeimBjg==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
         "@babel/template": "^7.29.7",
-        "@babel/types": "^7.29.14"
+        "@babel/types": "^7.29.15"
       },
       "engines": {
         "node": ">=6.9.0"
       }
     },
     "node_modules/@babel/parser": {
-      "version": "7.29.14",
-      "resolved": "https://registry.npmjs.org/@babel/parser/-/parser-7.29.14.tgz",
-      "integrity": "sha512-VL220vXuyO2z3rNIQwY7ftj9UwpqOt+33sH+sBWkOekbsSR2g7EEMnOx24ZlCH0xOA3DM/33SifVFGbnJD8r/w==",
+      "version": "7.29.15",
+      "resolved": "https://registry.npmjs.org/@babel/parser/-/parser-7.29.15.tgz",
+      "integrity": "sha512-RpKWyisHoP81twtSCgmE02iU0RnPcq1DN5bBEbpUePrjA9Q3wXhufnCJrrayPpoZieqFh3zyZQqwtSK0gGccRA==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@babel/types": "^7.29.14"
+        "@babel/types": "^7.29.15"
       },
       "bin": {
         "parser": "bin/babel-parser.js"
@@ -881,9 +881,9 @@
       }
     },
     "node_modules/@babel/plugin-transform-block-scoping": {
-      "version": "7.29.13",
-      "resolved": "https://registry.npmjs.org/@babel/plugin-transform-block-scoping/-/plugin-transform-block-scoping-7.29.13.tgz",
-      "integrity": "sha512-q7f5zYLtDLqO11ydQK1w2RqZ1m5kmcAlmgZlfXssKgqVyL8+HgDvWXMxvuEz8TuJfq1UNsY9sB6ABjjtQkN6wA==",
+      "version": "7.29.16",
+      "resolved": "https://registry.npmjs.org/@babel/plugin-transform-block-scoping/-/plugin-transform-block-scoping-7.29.16.tgz",
+      "integrity": "sha512-LRtPA4rwT4hkuvoFk/0l32acTAiXVOf58JwsyMcf+3vgKGu7aThsPb/ukWyWv5JfaLe3+StkkkxYLB8peYdZcQ==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
@@ -931,18 +931,18 @@
       }
     },
     "node_modules/@babel/plugin-transform-classes": {
-      "version": "7.29.11",
-      "resolved": "https://registry.npmjs.org/@babel/plugin-transform-classes/-/plugin-transform-classes-7.29.11.tgz",
-      "integrity": "sha512-f8kTDM/nTvpLeafb+TJ4jboFr/Y3BbC+QzgPpPGzSKJqWLnj9LW0WLqv4XKA11LX5sr+EgvLE6Ix3YsCEusodw==",
+      "version": "7.29.16",
+      "resolved": "https://registry.npmjs.org/@babel/plugin-transform-classes/-/plugin-transform-classes-7.29.16.tgz",
+      "integrity": "sha512-Tg70GK4ewfbGY6sfu8/F+S5rv6Wc8iJFirHbvZ494JCOcSjr5qPXLJbfZruMCsLh8FLqdpWq1S/9gzVpnt9ssw==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
         "@babel/helper-annotate-as-pure": "^7.29.7",
-        "@babel/helper-compilation-targets": "^7.29.7",
+        "@babel/helper-compilation-targets": "^7.29.13",
         "@babel/helper-globals": "^7.29.7",
         "@babel/helper-plugin-utils": "^7.29.7",
-        "@babel/helper-replace-supers": "^7.29.7",
-        "@babel/traverse": "^7.29.10"
+        "@babel/helper-replace-supers": "^7.29.16",
+        "@babel/traverse": "^7.29.16"
       },
       "engines": {
         "node": ">=6.9.0"
@@ -952,9 +952,9 @@
       }
     },
     "node_modules/@babel/plugin-transform-computed-properties": {
-      "version": "7.29.7",
-      "resolved": "https://registry.npmjs.org/@babel/plugin-transform-computed-properties/-/plugin-transform-computed-properties-7.29.7.tgz",
-      "integrity": "sha512-RK7/IyU5phpuCdBAuig5VkzG/EnbDaui5SQGdU9BFrHdV+mV4cUjLMQ9lJDjLNtWHsqtiefpGZUXQP2BiTYMsA==",
+      "version": "7.29.15",
+      "resolved": "https://registry.npmjs.org/@babel/plugin-transform-computed-properties/-/plugin-transform-computed-properties-7.29.15.tgz",
+      "integrity": "sha512-7KXqHuNE6FMjtFW8mDbc6VxIN96wz5+3AtHCZMAU6onPLM5p4M3u+G35EildFczRQotAZjDvDjEPD/wGNPAPAA==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
@@ -1003,9 +1003,9 @@
       }
     },
     "node_modules/@babel/plugin-transform-duplicate-keys": {
-      "version": "7.29.7",
-      "resolved": "https://registry.npmjs.org/@babel/plugin-transform-duplicate-keys/-/plugin-transform-duplicate-keys-7.29.7.tgz",
-      "integrity": "sha512-6IvRRriEMqnBwD6chtxdLpMYCHWEzN+oL5cyQtjykya19UgzbmKhxmhZgKC/LHxS2nYr9Q/qYPZ5Lr6jOL9+yQ==",
+      "version": "7.29.15",
+      "resolved": "https://registry.npmjs.org/@babel/plugin-transform-duplicate-keys/-/plugin-transform-duplicate-keys-7.29.15.tgz",
+      "integrity": "sha512-iv3sO0YBzp3QEmnY5yg2OydUp6TbfvdBtOojKL2Jp4BcgHs5ewbuq73YJNlDDLgRV2B6sTDbOEeONigLmzdIAg==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
@@ -1052,14 +1052,14 @@
       }
     },
     "node_modules/@babel/plugin-transform-explicit-resource-management": {
-      "version": "7.29.7",
-      "resolved": "https://registry.npmjs.org/@babel/plugin-transform-explicit-resource-management/-/plugin-transform-explicit-resource-management-7.29.7.tgz",
-      "integrity": "sha512-Rstj7coNz8sE+7Ju7ihpHLI564lsK5pUpNNlvptCIC/16E/S5hbl6n3kESPKdNRmqEWlpn5xpS5Q2dvXBsySLw==",
+      "version": "7.29.15",
+      "resolved": "https://registry.npmjs.org/@babel/plugin-transform-explicit-resource-management/-/plugin-transform-explicit-resource-management-7.29.15.tgz",
+      "integrity": "sha512-vucdtV+NaX38S/D/Yf7MfF0txyyOrV3Mb8nPjJMyqe3PnzvyhK1/Y1FTrNw0hRKD/DdXHxX6ECsDn7RMB5AfaQ==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
         "@babel/helper-plugin-utils": "^7.29.7",
-        "@babel/plugin-transform-destructuring": "^7.29.7"
+        "@babel/plugin-transform-destructuring": "^7.29.13"
       },
       "engines": {
         "node": ">=6.9.0"
@@ -1085,9 +1085,9 @@
       }
     },
     "node_modules/@babel/plugin-transform-export-namespace-from": {
-      "version": "7.29.7",
-      "resolved": "https://registry.npmjs.org/@babel/plugin-transform-export-namespace-from/-/plugin-transform-export-namespace-from-7.29.7.tgz",
-      "integrity": "sha512-24B2nOy2TeJSMheqwPD4DDQOV/elLSIlKxjZt4i05H5AgdPdWR3n18HnNrcJ+j76WJd9gbwb9jPjNYUy6RautA==",
+      "version": "7.29.15",
+      "resolved": "https://registry.npmjs.org/@babel/plugin-transform-export-namespace-from/-/plugin-transform-export-namespace-from-7.29.15.tgz",
+      "integrity": "sha512-wUo8dEPcDN/gO5/ZoNLDcAFqbJ//idBuMpprfa7NAZ6+Y3PRShTNLcgnKnBAW6vnEDMHiPDwDi62mM90qz7mcQ==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
@@ -1101,9 +1101,9 @@
       }
     },
     "node_modules/@babel/plugin-transform-for-of": {
-      "version": "7.29.13",
-      "resolved": "https://registry.npmjs.org/@babel/plugin-transform-for-of/-/plugin-transform-for-of-7.29.13.tgz",
-      "integrity": "sha512-dFjiIw+xBYpgLhYDc1QFQOZmMX44se0YCmXUjPsm9SQEj9HaCJAjvVnK6/yK9iE4E1LaKU5fIAKVJPZWCbKwXw==",
+      "version": "7.29.15",
+      "resolved": "https://registry.npmjs.org/@babel/plugin-transform-for-of/-/plugin-transform-for-of-7.29.15.tgz",
+      "integrity": "sha512-JHa0QfVEG23goXwV1j8HT31EEIZ8nUJBKNTJ/UU1AwfRqY+7xXBEg9M61Tbz60sxKomE2MQBA3vovEbplL964Q==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
@@ -1200,13 +1200,13 @@
       }
     },
     "node_modules/@babel/plugin-transform-modules-amd": {
-      "version": "7.29.14",
-      "resolved": "https://registry.npmjs.org/@babel/plugin-transform-modules-amd/-/plugin-transform-modules-amd-7.29.14.tgz",
-      "integrity": "sha512-n0CzmQX3BoyPq3p3+udWNd99Yag9NJPKA1d/2SA5wLZS2Rrep8BSIP6uXfwz3ydJYL2ycXIMsuew2mtSYacG1A==",
+      "version": "7.29.16",
+      "resolved": "https://registry.npmjs.org/@babel/plugin-transform-modules-amd/-/plugin-transform-modules-amd-7.29.16.tgz",
+      "integrity": "sha512-lYgLdLcLwe842v1oTZcoKAhoJ8EOonaD9wuwAn65fklAuOMwrdaKn2/SsO13w3APrdpFpET4osd8vX1whC2C7Q==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@babel/helper-module-transforms": "^7.29.14",
+        "@babel/helper-module-transforms": "^7.29.16",
         "@babel/helper-plugin-utils": "^7.29.7"
       },
       "engines": {
@@ -1217,13 +1217,13 @@
       }
     },
     "node_modules/@babel/plugin-transform-modules-commonjs": {
-      "version": "7.29.14",
-      "resolved": "https://registry.npmjs.org/@babel/plugin-transform-modules-commonjs/-/plugin-transform-modules-commonjs-7.29.14.tgz",
-      "integrity": "sha512-mbv2yy5dqP6e3DbusCx+5AypXkFbyJD/JhG4/XhA+BIADOw5o7W+X0ewSp/h3w7gRL3oR5yny2/K8ljiydj4uA==",
+      "version": "7.29.16",
+      "resolved": "https://registry.npmjs.org/@babel/plugin-transform-modules-commonjs/-/plugin-transform-modules-commonjs-7.29.16.tgz",
+      "integrity": "sha512-bQgsq3VGgNZLoEaT3EA5cH9t2cEbzZWrmaEBPCeDG4SnaXjO0WKycCbOfl/+QKxy8mnja+O+5/YhL/EHdEZrmw==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@babel/helper-module-transforms": "^7.29.14",
+        "@babel/helper-module-transforms": "^7.29.16",
         "@babel/helper-plugin-utils": "^7.29.7"
       },
       "engines": {
@@ -1234,16 +1234,16 @@
       }
     },
     "node_modules/@babel/plugin-transform-modules-systemjs": {
-      "version": "7.29.8",
-      "resolved": "https://registry.npmjs.org/@babel/plugin-transform-modules-systemjs/-/plugin-transform-modules-systemjs-7.29.8.tgz",
-      "integrity": "sha512-6iSnEK0zlkLKU4heofK/AdmRD4e2SHVpJMtrwnTCzhnaM98ria4rTrOXBBi45BTTYnJtO8txnPsX4fChYXkmeA==",
+      "version": "7.29.16",
+      "resolved": "https://registry.npmjs.org/@babel/plugin-transform-modules-systemjs/-/plugin-transform-modules-systemjs-7.29.16.tgz",
+      "integrity": "sha512-/qgrtXJxPMfjsYXPFbxSrfwfzWFt2mDI2nyvywCiUYlE9GmDBA4YHU7tq5Pm6IY8gKT1OluPfMgtYgxQaXLmtg==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@babel/helper-module-transforms": "^7.29.7",
+        "@babel/helper-module-transforms": "^7.29.16",
         "@babel/helper-plugin-utils": "^7.29.7",
         "@babel/helper-validator-identifier": "^7.29.7",
-        "@babel/traverse": "^7.29.8"
+        "@babel/traverse": "^7.29.16"
       },
       "engines": {
         "node": ">=6.9.0"
@@ -1388,14 +1388,14 @@
       }
     },
     "node_modules/@babel/plugin-transform-optional-chaining": {
-      "version": "7.29.7",
-      "resolved": "https://registry.npmjs.org/@babel/plugin-transform-optional-chaining/-/plugin-transform-optional-chaining-7.29.7.tgz",
-      "integrity": "sha512-6GM1dhvK3gNODkXcEcMCOLEDCLSoZ/sBbro2Ax8HURyasQ4NshagQixkRFdh5niI6E4gmA/jYI/4aT7rRos3ZQ==",
+      "version": "7.29.16",
+      "resolved": "https://registry.npmjs.org/@babel/plugin-transform-optional-chaining/-/plugin-transform-optional-chaining-7.29.16.tgz",
+      "integrity": "sha512-A5R2n4cBu9Rr7jLcu+2N1O9TrbiFOKyD07XU7j7dqYjwRWan3oQEwviEgyf73mLu4Nn/aHg1CJSYot6fsVcoSg==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
         "@babel/helper-plugin-utils": "^7.29.7",
-        "@babel/helper-skip-transparent-expression-wrappers": "^7.29.7"
+        "@babel/helper-skip-transparent-expression-wrappers": "^7.29.13"
       },
       "engines": {
         "node": ">=6.9.0"
@@ -1438,14 +1438,14 @@
       }
     },
     "node_modules/@babel/plugin-transform-private-property-in-object": {
-      "version": "7.29.7",
-      "resolved": "https://registry.npmjs.org/@babel/plugin-transform-private-property-in-object/-/plugin-transform-private-property-in-object-7.29.7.tgz",
-      "integrity": "sha512-+BNo06dnrzdNNqCm1X6YUaVv0DKk8Q+JYcoZfOkLhYWNCXzlwTSRq8zGWayT1csjcpNXV9CQTBRRbmTLZac5cA==",
+      "version": "7.29.16",
+      "resolved": "https://registry.npmjs.org/@babel/plugin-transform-private-property-in-object/-/plugin-transform-private-property-in-object-7.29.16.tgz",
+      "integrity": "sha512-GcfGRfUwktYNUN4WAzWBxP2dnXzbgWMGHTlH9pQgoRo6hJ3gGo6KVmVLrW+ziOf9uia8UeXHm0+jOCSgXGCy7A==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
         "@babel/helper-annotate-as-pure": "^7.29.7",
-        "@babel/helper-create-class-features-plugin": "^7.29.7",
+        "@babel/helper-create-class-features-plugin": "^7.29.16",
         "@babel/helper-plugin-utils": "^7.29.7"
       },
       "engines": {
@@ -1472,9 +1472,9 @@
       }
     },
     "node_modules/@babel/plugin-transform-regenerator": {
-      "version": "7.29.8",
-      "resolved": "https://registry.npmjs.org/@babel/plugin-transform-regenerator/-/plugin-transform-regenerator-7.29.8.tgz",
-      "integrity": "sha512-0UpIXPtdDtMXfnV2OJAVMLpj3H/92vmkA6lpSRakmycJvj3VUy6Xs1dM8tXRugupykr5WB+LpiVl0J8LMVg2mg==",
+      "version": "7.29.16",
+      "resolved": "https://registry.npmjs.org/@babel/plugin-transform-regenerator/-/plugin-transform-regenerator-7.29.16.tgz",
+      "integrity": "sha512-p3vpw4U5390ReOyc6s0dBMsf7EolYD0t5v8uJ+EXo6Bu39bgh2WLRAgvhiBhWEGyLjzRLMJN/itLg0z0ENWzEQ==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
@@ -1537,14 +1537,14 @@
       }
     },
     "node_modules/@babel/plugin-transform-spread": {
-      "version": "7.29.11",
-      "resolved": "https://registry.npmjs.org/@babel/plugin-transform-spread/-/plugin-transform-spread-7.29.11.tgz",
-      "integrity": "sha512-5xWGhfuMgbOfIjsk/I2c4uMnoqRwQdKYi4QjvybQrcEVE0G9/p3qmIkp2Sxe8YF8DGNNVs5whfwNqIM5684XoQ==",
+      "version": "7.29.16",
+      "resolved": "https://registry.npmjs.org/@babel/plugin-transform-spread/-/plugin-transform-spread-7.29.16.tgz",
+      "integrity": "sha512-hGstg/Knidvmmt6YCIZMQ1WvSp1bMaevQBml5tZ7paNZ1kGLDcq8vPls+wCkp5EHE3HhQciiyg2dmW/lSMgr1A==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
         "@babel/helper-plugin-utils": "^7.29.7",
-        "@babel/helper-skip-transparent-expression-wrappers": "^7.29.7"
+        "@babel/helper-skip-transparent-expression-wrappers": "^7.29.13"
       },
       "engines": {
         "node": ">=6.9.0"
@@ -1795,18 +1795,18 @@
       }
     },
     "node_modules/@babel/traverse": {
-      "version": "7.29.14",
-      "resolved": "https://registry.npmjs.org/@babel/traverse/-/traverse-7.29.14.tgz",
-      "integrity": "sha512-RAdQJrBgmIH1FWvN0X+1hoDxzMzlP4cv/1Zi4dn4tG1H0cTb+rw7CzUxQJhp1f4ANd8j5vH3fy8BAWFGkBDEsA==",
+      "version": "7.29.16",
+      "resolved": "https://registry.npmjs.org/@babel/traverse/-/traverse-7.29.16.tgz",
+      "integrity": "sha512-a16ah9dTLOLUq5BL7NElJ7keefg/276vgfTfExDf1PizddYboqRnQXDTooVPb0VArIqrKe8KLlghnTxlZFEZtQ==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
         "@babel/code-frame": "^7.29.7",
-        "@babel/generator": "^7.29.14",
+        "@babel/generator": "^7.29.16",
         "@babel/helper-globals": "^7.29.7",
-        "@babel/parser": "^7.29.14",
+        "@babel/parser": "^7.29.15",
         "@babel/template": "^7.29.7",
-        "@babel/types": "^7.29.14",
+        "@babel/types": "^7.29.15",
         "debug": "^4.3.1"
       },
       "engines": {
@@ -1814,13 +1814,13 @@
       }
     },
     "node_modules/@babel/types": {
-      "version": "7.29.14",
-      "resolved": "https://registry.npmjs.org/@babel/types/-/types-7.29.14.tgz",
-      "integrity": "sha512-UjI/dKmwJwT9pOszJitq2G6EObZPnsZUfdCr92z2TlF3EZK9J3EdfOKUrCzHl6wFthbzwhzl1Soc/UIwxRiq6w==",
+      "version": "7.29.15",
+      "resolved": "https://registry.npmjs.org/@babel/types/-/types-7.29.15.tgz",
+      "integrity": "sha512-/XKpKDakL//LZ66bq1XsZOswuqeI5MZqPLDu18o3XdkU1fNJ7bdPtzgnc4ZNS+bBGHV0FJG8jjb8SwcC3nNVQQ==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@babel/helper-string-parser": "^7.29.14",
+        "@babel/helper-string-parser": "^7.29.15",
         "@babel/helper-validator-identifier": "^7.29.7"
       },
       "engines": {
@@ -1845,9 +1845,9 @@
       "license": "ISC"
     },
     "node_modules/@bramus/specificity": {
-      "version": "2.4.3",
-      "resolved": "https://registry.npmjs.org/@bramus/specificity/-/specificity-2.4.3.tgz",
-      "integrity": "sha512-0GEz8qJWokkUVYQYRukmkSHIFNoBH8QTreeHrAFbvz1XFYc3Y+puhMs8PQ5x8GNugiC2l5jvDBXKLbBIByeSBw==",
+      "version": "2.4.5",
+      "resolved": "https://registry.npmjs.org/@bramus/specificity/-/specificity-2.4.5.tgz",
+      "integrity": "sha512-TWjoxMCb5z1j19ZAVlGIkRkoq22F9F1+s+sTcJcw3GN+sEj/ZhWD+PPyol0feaRGZyajOA22FTCv95Ow26i6iA==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
@@ -1891,9 +1891,9 @@
       }
     },
     "node_modules/@csstools/color-helpers": {
-      "version": "6.1.2",
-      "resolved": "https://registry.npmjs.org/@csstools/color-helpers/-/color-helpers-6.1.2.tgz",
-      "integrity": "sha512-grhRy3OKmniaAEKXMjua5z/EODX0MSqBGjunw8+j/3HQjOnahs2AGhvEOIYVUWcU6ScApbhLhVrQTX8XqrMrow==",
+      "version": "6.1.3",
+      "resolved": "https://registry.npmjs.org/@csstools/color-helpers/-/color-helpers-6.1.3.tgz",
+      "integrity": "sha512-c6CpX5G1pvuOKTXiRFJ54Lzc8zQrZ3qUjp44QC5DJNt1OmA1vmfUxOMCcKdDqsvffVDG0/MHnY63J+Mn0nmdUg==",
       "dev": true,
       "funding": [
         {
@@ -1911,9 +1911,9 @@
       }
     },
     "node_modules/@csstools/css-calc": {
-      "version": "3.4.3",
-      "resolved": "https://registry.npmjs.org/@csstools/css-calc/-/css-calc-3.4.3.tgz",
-      "integrity": "sha512-iex20d8CHVkyvg6B7UKV7uHnI2Bqo9g+EFfT9E0y+GvTvhZ/DwONJ+9aKb1dlqm0ZiGsL5RXjp0fCoJYnkeDjA==",
+      "version": "3.4.4",
+      "resolved": "https://registry.npmjs.org/@csstools/css-calc/-/css-calc-3.4.4.tgz",
+      "integrity": "sha512-Jwo1Z8DUsZ8xVOLBdLMfhjJFvWD6pqaUTlBNQZ+qIB2i9g7yG8kd/UBJj2c9J9Twr+u87cjy9BjkmfvMbyOk3Q==",
       "dev": true,
       "funding": [
         {
@@ -1930,14 +1930,14 @@
         "node": ">=20.19.0"
       },
       "peerDependencies": {
-        "@csstools/css-parser-algorithms": "^4.0.2",
-        "@csstools/css-tokenizer": "^4.0.2"
+        "@csstools/css-parser-algorithms": "^4.0.3",
+        "@csstools/css-tokenizer": "^4.0.3"
       }
     },
     "node_modules/@csstools/css-color-parser": {
-      "version": "4.2.7",
-      "resolved": "https://registry.npmjs.org/@csstools/css-color-parser/-/css-color-parser-4.2.7.tgz",
-      "integrity": "sha512-zgm9yjQz5iJB4VL8RyVwd71TWB8Q89FSxt/NzXoWqPSkEBOVtn9L6vAPtSc9hpKfB0Awo/AL2VKFHjYetBLFHQ==",
+      "version": "4.2.8",
+      "resolved": "https://registry.npmjs.org/@csstools/css-color-parser/-/css-color-parser-4.2.8.tgz",
+      "integrity": "sha512-JLsKBee9dmnA3L+H+vYK4lQ6n5CoY3yEnh33zdlMutRfrTxtqt+hFeoZ1maHRt5vLw67huDLpOkDb3rl9A51MQ==",
       "dev": true,
       "funding": [
         {
@@ -1951,21 +1951,21 @@
       ],
       "license": "MIT",
       "dependencies": {
-        "@csstools/color-helpers": "^6.1.2",
-        "@csstools/css-calc": "^3.4.3"
+        "@csstools/color-helpers": "^6.1.3",
+        "@csstools/css-calc": "^3.4.4"
       },
       "engines": {
         "node": ">=20.19.0"
       },
       "peerDependencies": {
-        "@csstools/css-parser-algorithms": "^4.0.2",
-        "@csstools/css-tokenizer": "^4.0.2"
+        "@csstools/css-parser-algorithms": "^4.0.3",
+        "@csstools/css-tokenizer": "^4.0.3"
       }
     },
     "node_modules/@csstools/css-parser-algorithms": {
-      "version": "4.0.2",
-      "resolved": "https://registry.npmjs.org/@csstools/css-parser-algorithms/-/css-parser-algorithms-4.0.2.tgz",
-      "integrity": "sha512-40cSKyMvK+tq4qz6Awrlye2WGuOKt3FwPgtGg6KTfbHOWNw+Rk1rzbAtZnZ6IBhsY491HLRnDXwoyBAijmmILA==",
+      "version": "4.0.3",
+      "resolved": "https://registry.npmjs.org/@csstools/css-parser-algorithms/-/css-parser-algorithms-4.0.3.tgz",
+      "integrity": "sha512-EpCfUDaJtwohPHC7egoXxPGT/R1/WyyAhw87MKB/7BPPZvZU+IcEqo4er5FpLnby2Gvwt9Lpxy+WNEDyFjoXtA==",
       "dev": true,
       "funding": [
         {
@@ -1982,13 +1982,13 @@
         "node": ">=20.19.0"
       },
       "peerDependencies": {
-        "@csstools/css-tokenizer": "^4.0.2"
+        "@csstools/css-tokenizer": "^4.0.3"
       }
     },
     "node_modules/@csstools/css-syntax-patches-for-csstree": {
-      "version": "1.1.16",
-      "resolved": "https://registry.npmjs.org/@csstools/css-syntax-patches-for-csstree/-/css-syntax-patches-for-csstree-1.1.16.tgz",
-      "integrity": "sha512-LsDbJPP/B8cPasUJyTA5S99F7C4G93ngW8hUluXz8CFeOaaRnBPtBiIlvgcPYU0HmHNz8CXg+1vwFrIB4F6Dgw==",
+      "version": "1.1.17",
+      "resolved": "https://registry.npmjs.org/@csstools/css-syntax-patches-for-csstree/-/css-syntax-patches-for-csstree-1.1.17.tgz",
+      "integrity": "sha512-IPx9W33+t0Yt5TVb+Y7oICrThOIry0TY6GuXfSHOatxA0uiHqbzi98Gai905lpBAX1m/LH7iI96e9jcI7Dkvxw==",
       "dev": true,
       "funding": [
         {
@@ -2011,9 +2011,9 @@
       }
     },
     "node_modules/@csstools/css-tokenizer": {
-      "version": "4.0.2",
-      "resolved": "https://registry.npmjs.org/@csstools/css-tokenizer/-/css-tokenizer-4.0.2.tgz",
-      "integrity": "sha512-OoKoR0f76dCY666JlcbhmVTs2drYj1GUXZTYTcbUgJjh9Nv41aFfZ21bPQTERm5+L5cBDo466NltB2lplS5GBw==",
+      "version": "4.0.3",
+      "resolved": "https://registry.npmjs.org/@csstools/css-tokenizer/-/css-tokenizer-4.0.3.tgz",
+      "integrity": "sha512-gdkFe/Z4KU1q8Y5S3GYScXGcOnO56dgWwIs5+97Ij1VIKISItOIUlCXUq4VLbdnRclF+SSQ49sLsn3KeV111AA==",
       "dev": true,
       "funding": [
         {
@@ -2189,9 +2189,9 @@
       }
     },
     "node_modules/@eslint-community/eslint-plugin-eslint-comments/node_modules/ignore": {
-      "version": "7.0.14",
-      "resolved": "https://registry.npmjs.org/ignore/-/ignore-7.0.14.tgz",
-      "integrity": "sha512-wCBiZ77u1tuWde6G/nfOtLaCTYcFDU5yCzARzK10y+rLhzYoL7a7yEemcopcc2Mzow7gZOIjnV2ym1NYmdiJOQ==",
+      "version": "7.0.17",
+      "resolved": "https://registry.npmjs.org/ignore/-/ignore-7.0.17.tgz",
+      "integrity": "sha512-0c3zcBRlWmcKhcIQWckzkYncJRv5HHB8O32wO/FcWL8DDXWDJgiEF6SX9ThbTv5h/eZ+xJK+VvDjjQ+cQJhp3Q==",
       "license": "MIT",
       "engines": {
         "node": ">= 4"
@@ -2228,18 +2228,18 @@
       }
     },
     "node_modules/@eslint-community/regexpp": {
-      "version": "4.12.3",
-      "resolved": "https://registry.npmjs.org/@eslint-community/regexpp/-/regexpp-4.12.3.tgz",
-      "integrity": "sha512-R76UKbvsqI68DJJVTVyqFKqU98CN4+B+acxNfEA2IFarSzP0SjtKf/3+fFiXzTyv5Fj3PxLkGHe2wnVWWMxobQ==",
+      "version": "4.12.4",
+      "resolved": "https://registry.npmjs.org/@eslint-community/regexpp/-/regexpp-4.12.4.tgz",
+      "integrity": "sha512-1qH3WeISXHFS8P3QI0lntHlMrlfTh1OarxlRbPNDEkSCqoyXC3apBE7MDyRKOL8HpuW48aQtff30wvEFww/4ww==",
       "license": "MIT",
       "engines": {
         "node": "^12.0.0 || ^14.0.0 || >=16.0.0"
       }
     },
     "node_modules/@eslint/config-array": {
-      "version": "0.23.6",
-      "resolved": "https://registry.npmjs.org/@eslint/config-array/-/config-array-0.23.6.tgz",
-      "integrity": "sha512-WrTH7nioI9QPY4NZGnsywmecswJdgeq4BCM76qok9VgjTO29ZgUzUvcuJLVPYVQM4uDbaPBU0M33R9DIxI8X3w==",
+      "version": "0.23.7",
+      "resolved": "https://registry.npmjs.org/@eslint/config-array/-/config-array-0.23.7.tgz",
+      "integrity": "sha512-Ix1tmZjA7/OmE7ROAfORe83hVnqlDzLpZVHFjHQt5mvLm1U03qMexpaxKqFIL362QV32SoPaZqmKQr3tdqFY2w==",
       "license": "Apache-2.0",
       "dependencies": {
         "@eslint/object-schema": "^3.0.5",
@@ -2701,9 +2701,9 @@
       }
     },
     "node_modules/@kikobeats/got": {
-      "version": "11.8.9",
-      "resolved": "https://registry.npmjs.org/@kikobeats/got/-/got-11.8.9.tgz",
-      "integrity": "sha512-prp4bep3y3RBFwpkOg4x8BJLCMPtQG8v4XK/ngXsqPDcbY5W0m/8D1w4nd9i/cuizo6Tmd7XyIRRdPIHjx/vyA==",
+      "version": "11.8.13",
+      "resolved": "https://registry.npmjs.org/@kikobeats/got/-/got-11.8.13.tgz",
+      "integrity": "sha512-SNMhScxxVDC6okKhSZRhHpA6f1bL7gKT/n8kWCSuSqzt1N37iO3e0nwpB7Us7auObJ9NBKmC7a8/xt+rpI4jKA==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
@@ -2711,7 +2711,7 @@
         "@szmarczak/http-timer": "^4.0.5",
         "@types/cacheable-request": "^6.0.1",
         "@types/responselike": "^1.0.0",
-        "cacheable-lookup": "^5.0.3",
+        "cacheable-lookup": "^6.1.0",
         "cacheable-request": "npm:@kikobeats/cacheable-request@^7.0.7",
         "decompress-response": "^6.0.0",
         "http2-wrapper": "^1.0.0-beta.5.2",
@@ -2747,9 +2747,9 @@
       }
     },
     "node_modules/@metascraper/helpers": {
-      "version": "5.58.4",
-      "resolved": "https://registry.npmjs.org/@metascraper/helpers/-/helpers-5.58.4.tgz",
-      "integrity": "sha512-3pyzjvl+2IjDoZpBhwmFJVyiTKq0wPk6d8tiL+MjeI07++VNutSyGIQZdcQK3cYhs3u+HL2Z+BH4rBQlGJ2yfg==",
+      "version": "5.58.10",
+      "resolved": "https://registry.npmjs.org/@metascraper/helpers/-/helpers-5.58.10.tgz",
+      "integrity": "sha512-vd3BHquVVitMFVO0z+TDezMtNwWAEoeI8E5t35GrRPY7eEf3JkAWLhI5D3Zx6ofsq9DbfM9BxPtoNXNawbSIgA==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
@@ -2769,13 +2769,13 @@
         "jsdom": "~30.1.2",
         "jsonrepair": "~3.15.0",
         "lodash": "~4.18.1",
-        "memoize-one": "~6.0.0",
+        "memoize-one": "~7.0.0",
         "microsoft-capitalize": "~1.0.8",
         "mime": "4",
         "normalize-url": "9",
         "re2": "~1.27.0",
         "smartquotes": "~2.3.2",
-        "tldts": "~7.4.18",
+        "tldts": "~7.5.4",
         "url-regex-safe": "~4.0.0",
         "video-extensions": "2"
       },
@@ -2857,9 +2857,9 @@
       }
     },
     "node_modules/@oxc-parser/binding-android-arm-eabi": {
-      "version": "0.156.0",
-      "resolved": "https://registry.npmjs.org/@oxc-parser/binding-android-arm-eabi/-/binding-android-arm-eabi-0.156.0.tgz",
-      "integrity": "sha512-RMq7DKNzEp1T51QKNLTn0NryNEt2IYfh7mZBlIdi2Ju52ltOEDMeIXv0XBpA6dL7j7ChjlcovtGcc1Jv4qMipg==",
+      "version": "0.160.0",
+      "resolved": "https://registry.npmjs.org/@oxc-parser/binding-android-arm-eabi/-/binding-android-arm-eabi-0.160.0.tgz",
+      "integrity": "sha512-IGhHufQ5uRhivrpzCcUJ92Mj4kYyFVhghaWk9hgZP/b+7WxdzdhFqBbH+PwEcfssDdIW10YHXcFvWib3kMX4Zg==",
       "cpu": [
         "arm"
       ],
@@ -2874,9 +2874,9 @@
       }
     },
     "node_modules/@oxc-parser/binding-android-arm64": {
-      "version": "0.156.0",
-      "resolved": "https://registry.npmjs.org/@oxc-parser/binding-android-arm64/-/binding-android-arm64-0.156.0.tgz",
-      "integrity": "sha512-mwkWKhOBpmh8fWc3m4MiLsmEAtx0YuHmvyo9ff557cnb3QZ2kt2eauSz75wCGIpiZG3gUsJ4WwzEjm4R4/BHig==",
+      "version": "0.160.0",
+      "resolved": "https://registry.npmjs.org/@oxc-parser/binding-android-arm64/-/binding-android-arm64-0.160.0.tgz",
+      "integrity": "sha512-VxqVDFdTJG/QrJJ5pc/JIocKExtxCGcKf9qBsjIMS2VymVnHNdDu58d35pkgxIMFhxJ92YD79+66SBv86GXfCw==",
       "cpu": [
         "arm64"
       ],
@@ -2891,9 +2891,9 @@
       }
     },
     "node_modules/@oxc-parser/binding-darwin-arm64": {
-      "version": "0.156.0",
-      "resolved": "https://registry.npmjs.org/@oxc-parser/binding-darwin-arm64/-/binding-darwin-arm64-0.156.0.tgz",
-      "integrity": "sha512-6pGR5fUszM9M4eBBapqpGjCRJolFwuCldx8bRQjqXyM09cQysBTWVF2Ttg4UNJVxYSaw5RRINbveCOOCrsuGvA==",
+      "version": "0.160.0",
+      "resolved": "https://registry.npmjs.org/@oxc-parser/binding-darwin-arm64/-/binding-darwin-arm64-0.160.0.tgz",
+      "integrity": "sha512-W5ULJkX2YAZAi6h2gkWCZCq1Ws5ZTIejBXjQP3tdf/UOeJaNQes4Vo5659/szYrFoBTef+WWcOU4HaY3TT4OYQ==",
       "cpu": [
         "arm64"
       ],
@@ -2908,9 +2908,9 @@
       }
     },
     "node_modules/@oxc-parser/binding-darwin-x64": {
-      "version": "0.156.0",
-      "resolved": "https://registry.npmjs.org/@oxc-parser/binding-darwin-x64/-/binding-darwin-x64-0.156.0.tgz",
-      "integrity": "sha512-M9QghL7uCAqMKjYJv1rDGblfEvkeQu3QzTPd7Uwo16gG3uO7m9ikVQ9OL8FZTnKzU4vbCEby6kTlEkqN+JeEMA==",
+      "version": "0.160.0",
+      "resolved": "https://registry.npmjs.org/@oxc-parser/binding-darwin-x64/-/binding-darwin-x64-0.160.0.tgz",
+      "integrity": "sha512-NNV6qakT/DX8SLqpe/gJ2ab2yDVJ+y6DKdJrbyTAdkpMjTP1KljiUxtAwoKVlHVPqfGMFPpSHIU9yL3FAWG/3w==",
       "cpu": [
         "x64"
       ],
@@ -2925,9 +2925,9 @@
       }
     },
     "node_modules/@oxc-parser/binding-freebsd-x64": {
-      "version": "0.156.0",
-      "resolved": "https://registry.npmjs.org/@oxc-parser/binding-freebsd-x64/-/binding-freebsd-x64-0.156.0.tgz",
-      "integrity": "sha512-lX0ANxSwAOrpOT7NHB+YsrBqDJ8sOVon5m7GS9eQtkuUeNzQMMGpFsJLsStawTbrdwOF5KDVxgPWcKmt/DIZUQ==",
+      "version": "0.160.0",
+      "resolved": "https://registry.npmjs.org/@oxc-parser/binding-freebsd-x64/-/binding-freebsd-x64-0.160.0.tgz",
+      "integrity": "sha512-P1Ay7bTnFJarHefoBOOrzZ8ynRluk0w92p/+PwkAYgg38Fh5Z2eQN2slzYqODyNQRDd2YrdecLV038V6KmqfXw==",
       "cpu": [
         "x64"
       ],
@@ -2942,9 +2942,9 @@
       }
     },
     "node_modules/@oxc-parser/binding-linux-arm-gnueabihf": {
-      "version": "0.156.0",
-      "resolved": "https://registry.npmjs.org/@oxc-parser/binding-linux-arm-gnueabihf/-/binding-linux-arm-gnueabihf-0.156.0.tgz",
-      "integrity": "sha512-iPgYpasRcqk7X3TGncQg7B+6RotDvG8weug0UrgF+FXLf4KmaNDyT91BKONlqbHcNgK9Nryp7AEZGuQn32fP6g==",
+      "version": "0.160.0",
+      "resolved": "https://registry.npmjs.org/@oxc-parser/binding-linux-arm-gnueabihf/-/binding-linux-arm-gnueabihf-0.160.0.tgz",
+      "integrity": "sha512-jw16rzFMeyaGRTVoHTiKAe5qHa6T5v54GX0TGoAvbEskN+hQcK0pZQ+pi5n3yGZ7b1+vTF2eBuqQP98mgcd6XA==",
       "cpu": [
         "arm"
       ],
@@ -2959,9 +2959,9 @@
       }
     },
     "node_modules/@oxc-parser/binding-linux-arm-musleabihf": {
-      "version": "0.156.0",
-      "resolved": "https://registry.npmjs.org/@oxc-parser/binding-linux-arm-musleabihf/-/binding-linux-arm-musleabihf-0.156.0.tgz",
-      "integrity": "sha512-sJqJDEZevtkEfoxrXfaRTkSt6Itckr549cIfBbs11UgXv8bFyqQsXTQa6iKm8mTiWYmCDDFJf7TLnqxcbqzPOw==",
+      "version": "0.160.0",
+      "resolved": "https://registry.npmjs.org/@oxc-parser/binding-linux-arm-musleabihf/-/binding-linux-arm-musleabihf-0.160.0.tgz",
+      "integrity": "sha512-B55bnJn8XMC8NDBbEsL6Za2ZuFx6RIG49GMSlHYfpIc2pWQ6sbJRwarP+iKXnPgpJ1N7wfOAotMp58NUYjzQaQ==",
       "cpu": [
         "arm"
       ],
@@ -2976,9 +2976,9 @@
       }
     },
     "node_modules/@oxc-parser/binding-linux-arm64-gnu": {
-      "version": "0.156.0",
-      "resolved": "https://registry.npmjs.org/@oxc-parser/binding-linux-arm64-gnu/-/binding-linux-arm64-gnu-0.156.0.tgz",
-      "integrity": "sha512-mrQs5OdRiqKskRuWEORPKT6YGIFhrpVvCvL9hqVaIh60EzgR4qjPvSsV6hWZcOfyWHBTbdEvfnDJPh/eQlxPRQ==",
+      "version": "0.160.0",
+      "resolved": "https://registry.npmjs.org/@oxc-parser/binding-linux-arm64-gnu/-/binding-linux-arm64-gnu-0.160.0.tgz",
+      "integrity": "sha512-YKVHxONDpWXTPfilLv2MKvaI7VbYnKHARr5wJ3KKKGk0OkauDc0tVFyZlKFwIy9+br46fh8AjTVCnz6+9gKxVA==",
       "cpu": [
         "arm64"
       ],
@@ -2996,9 +2996,9 @@
       }
     },
     "node_modules/@oxc-parser/binding-linux-arm64-musl": {
-      "version": "0.156.0",
-      "resolved": "https://registry.npmjs.org/@oxc-parser/binding-linux-arm64-musl/-/binding-linux-arm64-musl-0.156.0.tgz",
-      "integrity": "sha512-ZtPqgCU3+wpU7dvX7YbaEiw71r0UdguzuPhcx4PIEZSs4XFqc6F5wXCtNdb6M7m3DMErlxrwosryoXrzYOY/Gg==",
+      "version": "0.160.0",
+      "resolved": "https://registry.npmjs.org/@oxc-parser/binding-linux-arm64-musl/-/binding-linux-arm64-musl-0.160.0.tgz",
+      "integrity": "sha512-uiVA0AemCVB3+oZ3JmjQCSEqiGIgl+o3+bLqORIfviJbyYlVUChoRh6cVbyyDG6zm4fW0RtQIdKq3fVYuNTA3Q==",
       "cpu": [
         "arm64"
       ],
@@ -3016,9 +3016,9 @@
       }
     },
     "node_modules/@oxc-parser/binding-linux-ppc64-gnu": {
-      "version": "0.156.0",
-      "resolved": "https://registry.npmjs.org/@oxc-parser/binding-linux-ppc64-gnu/-/binding-linux-ppc64-gnu-0.156.0.tgz",
-      "integrity": "sha512-ZuGRT/adReZZJn3PYNneb1HQIOH0iIZ2fzFgC1/XJYpMQ5KsRKmWIEzy3wEFsUwIOTomCmnmTZ/zbFYo9z9VeA==",
+      "version": "0.160.0",
+      "resolved": "https://registry.npmjs.org/@oxc-parser/binding-linux-ppc64-gnu/-/binding-linux-ppc64-gnu-0.160.0.tgz",
+      "integrity": "sha512-h/tr4lWGdRXs4rUktl84Z0CprQhdDlxN4D82/cCcoKr0Kb4TEIJriXZVqHPznp12/uBWcV+BiihUBPbeyZm1KQ==",
       "cpu": [
         "ppc64"
       ],
@@ -3036,9 +3036,9 @@
       }
     },
     "node_modules/@oxc-parser/binding-linux-riscv64-gnu": {
-      "version": "0.156.0",
-      "resolved": "https://registry.npmjs.org/@oxc-parser/binding-linux-riscv64-gnu/-/binding-linux-riscv64-gnu-0.156.0.tgz",
-      "integrity": "sha512-T+iWCeAOoEAJpHqr6/pogHIv98g9p8Ctccysm/h962hG4ayX5OL2c0Ih4oYe+JuFndLXy/OASvwMlTPe76sIiw==",
+      "version": "0.160.0",
+      "resolved": "https://registry.npmjs.org/@oxc-parser/binding-linux-riscv64-gnu/-/binding-linux-riscv64-gnu-0.160.0.tgz",
+      "integrity": "sha512-bA/Ba24KZYxorIUBHF2NbXM0OVY24xowGu4L0YBzpXhivt+ks1z8BT/c+BYGSfdFFqWrfNkC5TJjQGWdRkUHWQ==",
       "cpu": [
         "riscv64"
       ],
@@ -3056,9 +3056,9 @@
       }
     },
     "node_modules/@oxc-parser/binding-linux-riscv64-musl": {
-      "version": "0.156.0",
-      "resolved": "https://registry.npmjs.org/@oxc-parser/binding-linux-riscv64-musl/-/binding-linux-riscv64-musl-0.156.0.tgz",
-      "integrity": "sha512-wL55bI2kVKfwdxScbw60zVgzAqbQbmE5zpSPWPZoZ9RSG8egm6ITE/UWE5mDWlglxz1QElJCcUbpaJCtHD11BQ==",
+      "version": "0.160.0",
+      "resolved": "https://registry.npmjs.org/@oxc-parser/binding-linux-riscv64-musl/-/binding-linux-riscv64-musl-0.160.0.tgz",
+      "integrity": "sha512-1uI9RghjO7/JQzkL9M/EDnG0Egy5z4v3k5TCUbPESZVUawHEmC52MMnCLe7f2CjMtiLjsm879CnO2HkRtsECNA==",
       "cpu": [
         "riscv64"
       ],
@@ -3076,9 +3076,9 @@
       }
     },
     "node_modules/@oxc-parser/binding-linux-s390x-gnu": {
-      "version": "0.156.0",
-      "resolved": "https://registry.npmjs.org/@oxc-parser/binding-linux-s390x-gnu/-/binding-linux-s390x-gnu-0.156.0.tgz",
-      "integrity": "sha512-+D+JilhLqwrDLODYEl4qtovVwgxKALb23FkAWBiPvgmUWYgjCV83KKuwwxZJM8GCdKlNA1vt3iKtow8HUFjXtg==",
+      "version": "0.160.0",
+      "resolved": "https://registry.npmjs.org/@oxc-parser/binding-linux-s390x-gnu/-/binding-linux-s390x-gnu-0.160.0.tgz",
+      "integrity": "sha512-1gaVKLXjT+UML8w8ypK93KUJurvUUmegqgQ/7qijDNpGCuogmTOIu0KgsYqL2hH//amY3AtfQhTTMlw9l363wA==",
       "cpu": [
         "s390x"
       ],
@@ -3096,9 +3096,9 @@
       }
     },
     "node_modules/@oxc-parser/binding-linux-x64-gnu": {
-      "version": "0.156.0",
-      "resolved": "https://registry.npmjs.org/@oxc-parser/binding-linux-x64-gnu/-/binding-linux-x64-gnu-0.156.0.tgz",
-      "integrity": "sha512-jRfwpN4xKrsEpC+SgrUPY5k0mINYZn7aLrt22I3uQFoumiSgHgsLYgS9f84ntbkvSydH4HiwGuDa2b1XCHaJzw==",
+      "version": "0.160.0",
+      "resolved": "https://registry.npmjs.org/@oxc-parser/binding-linux-x64-gnu/-/binding-linux-x64-gnu-0.160.0.tgz",
+      "integrity": "sha512-v44/JCrzpIof2jAJwF9W1j9l7mZKEaKihd8vBECBaNyIPcOiO4dtkeGX51MxnGmrJbsltdvTJb60VXLyMyAD2w==",
       "cpu": [
         "x64"
       ],
@@ -3116,9 +3116,9 @@
       }
     },
     "node_modules/@oxc-parser/binding-linux-x64-musl": {
-      "version": "0.156.0",
-      "resolved": "https://registry.npmjs.org/@oxc-parser/binding-linux-x64-musl/-/binding-linux-x64-musl-0.156.0.tgz",
-      "integrity": "sha512-P/ajnypgLmxmuRRyCIZcp2o4lOwmCaXYH5+eqDTcCW+MCTI+csKSw/Zc6GB67jZoVa4ey3q1jXEt7S60adBEMQ==",
+      "version": "0.160.0",
+      "resolved": "https://registry.npmjs.org/@oxc-parser/binding-linux-x64-musl/-/binding-linux-x64-musl-0.160.0.tgz",
+      "integrity": "sha512-NOT9x+x27Aitn+z6PggidaeHiKOpbglRXwzcHg+3VqbMT7nv/C3fnXKeVESy4o0u3Yb3mEocwPrtzlT5O53JSA==",
       "cpu": [
         "x64"
       ],
@@ -3136,9 +3136,9 @@
       }
     },
     "node_modules/@oxc-parser/binding-openharmony-arm64": {
-      "version": "0.156.0",
-      "resolved": "https://registry.npmjs.org/@oxc-parser/binding-openharmony-arm64/-/binding-openharmony-arm64-0.156.0.tgz",
-      "integrity": "sha512-WSN6rQZZc9KqgZ4lMfjVDvqKhVOCjey/YEZIPisGXmwBqwgWOzru207dyiH50LHcf1n9LO2oceGk/id6RL9v0g==",
+      "version": "0.160.0",
+      "resolved": "https://registry.npmjs.org/@oxc-parser/binding-openharmony-arm64/-/binding-openharmony-arm64-0.160.0.tgz",
+      "integrity": "sha512-kXFdUqEkbB1E66dfqu7sk65w0CaDVp+uPeJ4eOacxBuVgKk/poy+b8/XpFfV443UNB8LUUvzgTzyWLxDQte2Dw==",
       "cpu": [
         "arm64"
       ],
@@ -3153,9 +3153,9 @@
       }
     },
     "node_modules/@oxc-parser/binding-win32-arm64-msvc": {
-      "version": "0.156.0",
-      "resolved": "https://registry.npmjs.org/@oxc-parser/binding-win32-arm64-msvc/-/binding-win32-arm64-msvc-0.156.0.tgz",
-      "integrity": "sha512-l21Tz6tjraGBC3JefVeJZ9pojD0fCiB62PydAv+i9nrqJX7z/pDmyDNYLamDr/PRcQ4UQbFwkSnz7NKBB9UMLw==",
+      "version": "0.160.0",
+      "resolved": "https://registry.npmjs.org/@oxc-parser/binding-win32-arm64-msvc/-/binding-win32-arm64-msvc-0.160.0.tgz",
+      "integrity": "sha512-tzYHz6BOwmKCY2c8txeV06CkMzwEVQhFwug8OR75q2UVRMfksf9yD5UBjAeauPEiFhzNogg1RRyk8UZ0bjMXvg==",
       "cpu": [
         "arm64"
       ],
@@ -3170,9 +3170,9 @@
       }
     },
     "node_modules/@oxc-parser/binding-win32-ia32-msvc": {
-      "version": "0.156.0",
-      "resolved": "https://registry.npmjs.org/@oxc-parser/binding-win32-ia32-msvc/-/binding-win32-ia32-msvc-0.156.0.tgz",
-      "integrity": "sha512-CUq0ZFl/RODqPiIgfNNSamkpTj5x8AjBTkR/y1DNVIQiTGnmWqjHcn3o08ZW3q/LgkI4g9G9g6UirmmQFvuOZw==",
+      "version": "0.160.0",
+      "resolved": "https://registry.npmjs.org/@oxc-parser/binding-win32-ia32-msvc/-/binding-win32-ia32-msvc-0.160.0.tgz",
+      "integrity": "sha512-vyYZ4gcWUPuPANDj66eBnZ7+CFzUU0pzX28a5armxejWxM7onM3awHkM4PB/al8eEZ3MH8l0AprX/1jXrfGh7Q==",
       "cpu": [
         "ia32"
       ],
@@ -3187,9 +3187,9 @@
       }
     },
     "node_modules/@oxc-parser/binding-win32-x64-msvc": {
-      "version": "0.156.0",
-      "resolved": "https://registry.npmjs.org/@oxc-parser/binding-win32-x64-msvc/-/binding-win32-x64-msvc-0.156.0.tgz",
-      "integrity": "sha512-dcpx5Y1x2v/cs7U/q3SZMvmxfyXjVvqC86jMuw2ZZUbHDd7W2cW7uSMQfg3GLVaE68Su3H9xd/Pc4v6QNyeSRg==",
+      "version": "0.160.0",
+      "resolved": "https://registry.npmjs.org/@oxc-parser/binding-win32-x64-msvc/-/binding-win32-x64-msvc-0.160.0.tgz",
+      "integrity": "sha512-KvENUAjmLfLBJBTF9yQ2wb5/DH41+FPM45oM7NMTgW0R3kN49NUj314SaDqqqkba+4cNTBt8NA2Ux5dekZB68w==",
       "cpu": [
         "x64"
       ],
@@ -3204,9 +3204,9 @@
       }
     },
     "node_modules/@oxc-project/types": {
-      "version": "0.156.0",
-      "resolved": "https://registry.npmjs.org/@oxc-project/types/-/types-0.156.0.tgz",
-      "integrity": "sha512-1Duyg48TdJNdyhEB8Xn1L36bT9Pv6GUtlKjHxOys8xkaF/rQq3XJE+bAurSK/AgIz5mGFsb77cn9Pb20+WCScw==",
+      "version": "0.160.0",
+      "resolved": "https://registry.npmjs.org/@oxc-project/types/-/types-0.160.0.tgz",
+      "integrity": "sha512-gw4k9syEmnckbOgw2A2FU1TBDdX9hfwV9jEn/uio65pguPzwWiXQS3OIJDMEhv9m06tj9XiEe6RoD0YA+LgreA==",
       "dev": true,
       "license": "MIT",
       "funding": {
@@ -3607,6 +3607,13 @@
       "dev": true,
       "license": "(Unlicense OR Apache-2.0)"
     },
+    "node_modules/@standard-schema/spec": {
+      "version": "1.1.0",
+      "resolved": "https://registry.npmjs.org/@standard-schema/spec/-/spec-1.1.0.tgz",
+      "integrity": "sha512-l2aFy5jALhniG5HgqrD6jXLi/rUWrKvqN/qJx6yoJsgKhblVd+iqqU4RCXavm/jPityDo5TCvKMnpjKnOriy0w==",
+      "dev": true,
+      "license": "MIT"
+    },
     "node_modules/@szmarczak/http-timer": {
       "version": "4.0.6",
       "resolved": "https://registry.npmjs.org/@szmarczak/http-timer/-/http-timer-4.0.6.tgz",
@@ -3621,9 +3628,9 @@
       }
     },
     "node_modules/@tybys/wasm-util": {
-      "version": "0.10.4",
-      "resolved": "https://registry.npmjs.org/@tybys/wasm-util/-/wasm-util-0.10.4.tgz",
-      "integrity": "sha512-W3c4gRigFS0T/Ma4qIYF3GDAc5AQdHb1yL5znJT1Zv1YaD9Kitx656wBjvr19qbiosmZT8lWDM5BEMynUqX65A==",
+      "version": "0.10.5",
+      "resolved": "https://registry.npmjs.org/@tybys/wasm-util/-/wasm-util-0.10.5.tgz",
+      "integrity": "sha512-dOGOPxlaNV+G046mZzN+9C0dAcQZeSKcXiVaM0TYy/LM4ttTmgSBDxYfovcYI8Em3+eAbiAYpvWLOv8+ZVRJKA==",
       "dev": true,
       "license": "MIT",
       "optional": true,
@@ -3671,9 +3678,9 @@
       "license": "MIT"
     },
     "node_modules/@types/estree": {
-      "version": "1.0.10",
-      "resolved": "https://registry.npmjs.org/@types/estree/-/estree-1.0.10.tgz",
-      "integrity": "sha512-lTyOMnOcmRBzdCv6/4zUZCrEhV0xrqQiUZBZtVcbmLHBXKLnN8q89v/wKRF/Q0HbwVsqbIG3o5HDoFl9sduM+g==",
+      "version": "1.0.11",
+      "resolved": "https://registry.npmjs.org/@types/estree/-/estree-1.0.11.tgz",
+      "integrity": "sha512-YBdNe5JcjYR0sPhJW1QIeRCmI11YhYvaRuGCs9+WCeTTb+Yhb2BE2XMe5/wAqF10FK5g3+q1PDhQABfT7aX0gg==",
       "license": "MIT"
     },
     "node_modules/@types/http-cache-semantics": {
@@ -3721,9 +3728,9 @@
       "license": "MIT"
     },
     "node_modules/@types/node": {
-      "version": "22.20.5",
-      "resolved": "https://registry.npmjs.org/@types/node/-/node-22.20.5.tgz",
-      "integrity": "sha512-U2+DNr+wSjpsTS/wZGYHq7GcwfuSmKiKvoPvK22zwTlRhU91yOniN4qRR5KhIjvif7ysw/dz/hKmfDH0Ris4aA==",
+      "version": "22.20.7",
+      "resolved": "https://registry.npmjs.org/@types/node/-/node-22.20.7.tgz",
+      "integrity": "sha512-F/Mcc4pD3YwXQCG50hb8BjB5RmrOere6hge7n2XHf0V8tpkZOVEjwYv9Ql7n0MpMn8Bv7+q12P9w6UHsBm0Sfw==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
@@ -3780,16 +3787,16 @@
       }
     },
     "node_modules/@typescript-eslint/parser": {
-      "version": "8.72.2",
-      "resolved": "https://registry.npmjs.org/@typescript-eslint/parser/-/parser-8.72.2.tgz",
-      "integrity": "sha512-llP+T1YuJOLlxEciP6OyQGtz5SMxyn+9LA2BvZw5RmToGVa1y4beEDVQL6Gje7T5WFYh19WREjDCN9Ev4gm5AA==",
+      "version": "8.74.0",
+      "resolved": "https://registry.npmjs.org/@typescript-eslint/parser/-/parser-8.74.0.tgz",
+      "integrity": "sha512-ecr8AYdig7avVkxaHdQvxHnIJ/mOyliO4Gv/uWF8q69vBew/z3sexqBwHUZX5Vql+Ns0w4sH6gBLkICGbOvJkA==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@typescript-eslint/scope-manager": "8.72.2",
-        "@typescript-eslint/types": "8.72.2",
-        "@typescript-eslint/typescript-estree": "8.72.2",
-        "@typescript-eslint/visitor-keys": "8.72.2",
+        "@typescript-eslint/scope-manager": "8.74.0",
+        "@typescript-eslint/types": "8.74.0",
+        "@typescript-eslint/typescript-estree": "8.74.0",
+        "@typescript-eslint/visitor-keys": "8.74.0",
         "debug": "^4.4.3"
       },
       "engines": {
@@ -3805,14 +3812,14 @@
       }
     },
     "node_modules/@typescript-eslint/project-service": {
-      "version": "8.72.2",
-      "resolved": "https://registry.npmjs.org/@typescript-eslint/project-service/-/project-service-8.72.2.tgz",
-      "integrity": "sha512-6y5dLTZdHhI8Eh3yIQ/bfQhRKwn5e+TpJj64o18Cngc0iW/BCrVvrr6zGYqXPnYH31u6YXAYiFh0+qxX5mybJw==",
+      "version": "8.74.0",
+      "resolved": "https://registry.npmjs.org/@typescript-eslint/project-service/-/project-service-8.74.0.tgz",
+      "integrity": "sha512-z/mymuE+JlEeSFIv3Mo70EvgG1Zz74Hl0IDfExfXutARAP834bt+MppTD7mVAwmZO0GdxdOAi0jbTam749eH6g==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@typescript-eslint/tsconfig-utils": "^8.72.2",
-        "@typescript-eslint/types": "^8.72.2",
+        "@typescript-eslint/tsconfig-utils": "^8.74.0",
+        "@typescript-eslint/types": "^8.74.0",
         "debug": "^4.4.3"
       },
       "engines": {
@@ -3827,14 +3834,14 @@
       }
     },
     "node_modules/@typescript-eslint/scope-manager": {
-      "version": "8.72.2",
-      "resolved": "https://registry.npmjs.org/@typescript-eslint/scope-manager/-/scope-manager-8.72.2.tgz",
-      "integrity": "sha512-iIoMJ6/8c1/QpFNyFjU0d1YzPco4MsZjQw0k3V+vfzNWAFmUmvhlyMoYEoYYDQZXc+J6Gi1X5XcxlzW2taIIGQ==",
+      "version": "8.74.0",
+      "resolved": "https://registry.npmjs.org/@typescript-eslint/scope-manager/-/scope-manager-8.74.0.tgz",
+      "integrity": "sha512-kpOdpu4CpWN5U38ox3f727DwWRBtUAVhyUJtqTBYe5gf2wYoxac7PgKP14txrxN7ICVtcjlLdzjqfRgpSnDKvQ==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@typescript-eslint/types": "8.72.2",
-        "@typescript-eslint/visitor-keys": "8.72.2"
+        "@typescript-eslint/types": "8.74.0",
+        "@typescript-eslint/visitor-keys": "8.74.0"
       },
       "engines": {
         "node": "^18.18.0 || ^20.9.0 || >=21.1.0"
@@ -3845,9 +3852,9 @@
       }
     },
     "node_modules/@typescript-eslint/tsconfig-utils": {
-      "version": "8.72.2",
-      "resolved": "https://registry.npmjs.org/@typescript-eslint/tsconfig-utils/-/tsconfig-utils-8.72.2.tgz",
-      "integrity": "sha512-+h3iCgZXuTNtoLXcnnjP12ZUHLMqoUcIHPfQrFEXTUqvb9dF8QK9b5nv5VtSo5fLkdHuks8ehbTzZj3rImAm9w==",
+      "version": "8.74.0",
+      "resolved": "https://registry.npmjs.org/@typescript-eslint/tsconfig-utils/-/tsconfig-utils-8.74.0.tgz",
+      "integrity": "sha512-p07wAuaS6BjCYgOSXKJi4YhvTnAf7fiG37e9THcpnYaQEt2QiTTYZWKwUFNgeRiywiMudazhzgddAirZ0GgHtQ==",
       "dev": true,
       "license": "MIT",
       "engines": {
@@ -3862,9 +3869,9 @@
       }
     },
     "node_modules/@typescript-eslint/types": {
-      "version": "8.72.2",
-      "resolved": "https://registry.npmjs.org/@typescript-eslint/types/-/types-8.72.2.tgz",
-      "integrity": "sha512-Xfn37OLZx03+PCU7qWx9DTv2FCRh1E6fk2+wONeNY15HXIwtcwuveaSwVpGAUptkNmPQegRxW5JyRel9T7wrog==",
+      "version": "8.74.0",
+      "resolved": "https://registry.npmjs.org/@typescript-eslint/types/-/types-8.74.0.tgz",
+      "integrity": "sha512-MpnMrJCVNpP1iVL8NiHkQZgQqIMBH5ewDGUPBh1pqQXwFtMFjsl1M03QcYPXmv6stCKEiF0PN7CGbU1ZbXFzEA==",
       "license": "MIT",
       "engines": {
         "node": "^18.18.0 || ^20.9.0 || >=21.1.0"
@@ -3875,18 +3882,18 @@
       }
     },
     "node_modules/@typescript-eslint/typescript-estree": {
-      "version": "8.72.2",
-      "resolved": "https://registry.npmjs.org/@typescript-eslint/typescript-estree/-/typescript-estree-8.72.2.tgz",
-      "integrity": "sha512-pQEGqIK/cqEvKivVWaFLYpe7XYejFxfuAOi4mu1oAWFvIo36aRHI9esRFTUxcIy/z8N482RJyH+LpZB0ZIU7Ow==",
+      "version": "8.74.0",
+      "resolved": "https://registry.npmjs.org/@typescript-eslint/typescript-estree/-/typescript-estree-8.74.0.tgz",
+      "integrity": "sha512-wL348k6l92DNG+kPP5rVpKwNBoz7a3xRZy3TPKc1uymQttd7u7gcMv3eENmcuh4CjC4mO3FTM0DYstFXMyDLuw==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@typescript-eslint/project-service": "8.72.2",
-        "@typescript-eslint/tsconfig-utils": "8.72.2",
-        "@typescript-eslint/types": "8.72.2",
-        "@typescript-eslint/visitor-keys": "8.72.2",
+        "@typescript-eslint/project-service": "8.74.0",
+        "@typescript-eslint/tsconfig-utils": "8.74.0",
+        "@typescript-eslint/types": "8.74.0",
+        "@typescript-eslint/visitor-keys": "8.74.0",
         "debug": "^4.4.3",
-        "minimatch": "^10.2.2",
+        "minimatch": "^11.0.1",
         "semver": "^7.7.3",
         "tinyglobby": "^0.2.15",
         "ts-api-utils": "^2.5.0"
@@ -3899,36 +3906,26 @@
         "url": "https://opencollective.com/typescript-eslint"
       },
       "peerDependencies": {
+        "@typescript/native": "npm:typescript@>=7.1.0-dev.20261009.1 || >=7.1.0-beta <7.1.0-dev",
         "typescript": ">=4.8.4 <6.1.0"
-      }
-    },
-    "node_modules/@typescript-eslint/typescript-estree/node_modules/minimatch": {
-      "version": "10.2.6",
-      "resolved": "https://registry.npmjs.org/minimatch/-/minimatch-10.2.6.tgz",
-      "integrity": "sha512-vpLQEs+VLCr1nU0BXS07maYoFwlDAH0gngQuuttxIwutDFEMHq2blX+8vpgxDdK3J1PwjCJiep77OitTZ4Ll1A==",
-      "dev": true,
-      "license": "BlueOak-1.0.0",
-      "dependencies": {
-        "brace-expansion": "^5.0.8"
       },
-      "engines": {
-        "node": "18 || 20 || >=22"
-      },
-      "funding": {
-        "url": "https://github.com/sponsors/isaacs"
+      "peerDependenciesMeta": {
+        "@typescript/native": {
+          "optional": true
+        }
       }
     },
     "node_modules/@typescript-eslint/utils": {
-      "version": "8.72.2",
-      "resolved": "https://registry.npmjs.org/@typescript-eslint/utils/-/utils-8.72.2.tgz",
-      "integrity": "sha512-hv3eRYbpPbbpezuax1EfGrzpa3C4ySgNZkPUkLOWOAjU8HsOKowEDAr8C7nsNl1C+SBSKDpvno6VKHnlhvp9iA==",
+      "version": "8.74.0",
+      "resolved": "https://registry.npmjs.org/@typescript-eslint/utils/-/utils-8.74.0.tgz",
+      "integrity": "sha512-IpWXPxXXomzxyTcvjhZJexgdvtTR1TooLAPpuxzaGqQ8BHll1lf4Ysp/BTE/l0U5TJ+x1j7B4bEM8pLRrvY+XA==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
         "@eslint-community/eslint-utils": "^4.9.1",
-        "@typescript-eslint/scope-manager": "8.72.2",
-        "@typescript-eslint/types": "8.72.2",
-        "@typescript-eslint/typescript-estree": "8.72.2"
+        "@typescript-eslint/scope-manager": "8.74.0",
+        "@typescript-eslint/types": "8.74.0",
+        "@typescript-eslint/typescript-estree": "8.74.0"
       },
       "engines": {
         "node": "^18.18.0 || ^20.9.0 || >=21.1.0"
@@ -3943,13 +3940,13 @@
       }
     },
     "node_modules/@typescript-eslint/visitor-keys": {
-      "version": "8.72.2",
-      "resolved": "https://registry.npmjs.org/@typescript-eslint/visitor-keys/-/visitor-keys-8.72.2.tgz",
-      "integrity": "sha512-NAGrjn0Pitjqzq/GkgMC4kBYm233PQ8GffyQ9+kTA3AlNQYEzOf25EIM02BAHZv5FRJSpHpJk+OGUxVkOB93GQ==",
+      "version": "8.74.0",
+      "resolved": "https://registry.npmjs.org/@typescript-eslint/visitor-keys/-/visitor-keys-8.74.0.tgz",
+      "integrity": "sha512-XSZmOtMUbWCBIM+2BK134FyMFxmll1mW2mPLk/PSwYQYzGIPMgJAqL929U4qXVizLv7Xq5b7r41/o7Ombuwk0g==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@typescript-eslint/types": "8.72.2",
+        "@typescript-eslint/types": "8.74.0",
         "eslint-visitor-keys": "^5.0.0"
       },
       "engines": {
@@ -4656,9 +4653,9 @@
       "license": "MIT"
     },
     "node_modules/baseline-browser-mapping": {
-      "version": "2.11.37",
-      "resolved": "https://registry.npmjs.org/baseline-browser-mapping/-/baseline-browser-mapping-2.11.37.tgz",
-      "integrity": "sha512-QYph+vfurmaxhNwi9FprfmtkT5cx2Keg8FzZ0vnjO8ukscIybVyZGMFwdllKGlTI6qyU8ck43OM9UXh+IFJihQ==",
+      "version": "2.11.40",
+      "resolved": "https://registry.npmjs.org/baseline-browser-mapping/-/baseline-browser-mapping-2.11.40.tgz",
+      "integrity": "sha512-WJhaQ3kW5+5BpOduI64ewvykhCyK/IHHG5jCIzivmW2nkYPRowUjs0DbBXY4CAr1LLrN7QEzZGL9727aXH9sJA==",
       "license": "Apache-2.0",
       "bin": {
         "baseline-browser-mapping": "dist/cli.cjs"
@@ -4726,9 +4723,9 @@
       "license": "ISC"
     },
     "node_modules/brace-expansion": {
-      "version": "5.0.13",
-      "resolved": "https://registry.npmjs.org/brace-expansion/-/brace-expansion-5.0.13.tgz",
-      "integrity": "sha512-Vh3dmFbc4wZeox7M9I/0L9GfFd83Su4+yCck/OF9Gi/P/dAHn0RT7X4K9R7gMNMhDck3DvhR6QXsnQdjjgwNvQ==",
+      "version": "5.1.0",
+      "resolved": "https://registry.npmjs.org/brace-expansion/-/brace-expansion-5.1.0.tgz",
+      "integrity": "sha512-aa11Dv491GKnYqxaul3aRJ0szew7yMJMfZPnqD44NjGrZXoj62l41OEDDpdpC4eE2P88vBFfLuSyRhpG91NUvg==",
       "license": "MIT",
       "dependencies": {
         "balanced-match": "^4.0.2"
@@ -4898,9 +4895,9 @@
       }
     },
     "node_modules/browserslist": {
-      "version": "4.29.5",
-      "resolved": "https://registry.npmjs.org/browserslist/-/browserslist-4.29.5.tgz",
-      "integrity": "sha512-khTmKu5NGYTotqcYo8Bew2k4RAE9PuXRSFRXG2lQBrCEQHyeQ/vX6gKMxfokwywBsLiXZMnHsmWMG1pnO8J7uQ==",
+      "version": "4.29.6",
+      "resolved": "https://registry.npmjs.org/browserslist/-/browserslist-4.29.6.tgz",
+      "integrity": "sha512-CmVVIQ3RVc5HxYEc9X84GvxK/C8C1wH8TlKAiO7uTxF8PDwt7r8t9Qk3J9NkMOVzX5O/HbLv3yzxZg9HPrnI9w==",
       "funding": [
         {
           "type": "opencollective",
@@ -4917,11 +4914,11 @@
       ],
       "license": "MIT",
       "dependencies": {
-        "baseline-browser-mapping": "^2.11.33",
-        "caniuse-lite": "^1.0.30001819",
-        "electron-to-chromium": "^1.5.464",
-        "node-releases": "^2.0.60",
-        "update-browserslist-db": "^1.3.4"
+        "baseline-browser-mapping": "^2.11.37",
+        "caniuse-lite": "^1.0.30001826",
+        "electron-to-chromium": "^1.5.486",
+        "node-releases": "^2.0.64",
+        "update-browserslist-db": "^1.4.0"
       },
       "bin": {
         "browserslist": "cli.js"
@@ -5046,9 +5043,9 @@
       }
     },
     "node_modules/cacheable-lookup": {
-      "version": "5.0.4",
-      "resolved": "https://registry.npmjs.org/cacheable-lookup/-/cacheable-lookup-5.0.4.tgz",
-      "integrity": "sha512-2/kNscPhpcxrOigMZzbiWF7dz8ilhb/nIHU3EyZiXWXpeq/au8qJ8VhdftMkty3n7Gj6HIGalQG8oiBNB3AJgA==",
+      "version": "6.1.0",
+      "resolved": "https://registry.npmjs.org/cacheable-lookup/-/cacheable-lookup-6.1.0.tgz",
+      "integrity": "sha512-KJ/Dmo1lDDhmW2XDPMo+9oiy/CeqosPguPCrgcVzKyZrL6pM1gU2GmPY/xo6OQPTUaA/c0kwHuywB4E6nmT9ww==",
       "dev": true,
       "license": "MIT",
       "engines": {
@@ -5057,20 +5054,20 @@
     },
     "node_modules/cacheable-request": {
       "name": "@kikobeats/cacheable-request",
-      "version": "7.0.7",
-      "resolved": "https://registry.npmjs.org/@kikobeats/cacheable-request/-/cacheable-request-7.0.7.tgz",
-      "integrity": "sha512-bEA02SGb+nb6DZUWBA5gTifY5S8f6ZiJcFw0LIs1D+jeYtC9EEbF9DUsqFcsQjv6ZL76WPXciLofOcIzdFFtJA==",
+      "version": "7.0.8",
+      "resolved": "https://registry.npmjs.org/@kikobeats/cacheable-request/-/cacheable-request-7.0.8.tgz",
+      "integrity": "sha512-xmQ4APxxk3uTFXYBDsUOGahKNL+Ez6K8CN6YHFc8wsKcs22QzmPUwzaT1MEkCVgKPyanidiYNvjph/2oK9qC4A==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
         "clone-response": "^2.0.0",
         "http-cache-semantics": "^4.1.1",
         "keyv": "^4.5.4",
-        "normalize-url": "^6.0.3",
+        "normalize-url": "~9.0.1",
         "responselike": "^2.0.0"
       },
       "engines": {
-        "node": ">=18"
+        "node": ">=20.19 <21 || >=22.12"
       }
     },
     "node_modules/cacheable-request/node_modules/keyv": {
@@ -5083,19 +5080,6 @@
         "json-buffer": "3.0.1"
       }
     },
-    "node_modules/cacheable-request/node_modules/normalize-url": {
-      "version": "6.1.0",
-      "resolved": "https://registry.npmjs.org/normalize-url/-/normalize-url-6.1.0.tgz",
-      "integrity": "sha512-DlL+XwOy3NxAQ8xuC0okPgK46iuVNAK01YN7RueYBqqFeGsBjV9XmCAzAdgt+667bCl5kPh9EqKKDwnaPG1I7A==",
-      "dev": true,
-      "license": "MIT",
-      "engines": {
-        "node": ">=10"
-      },
-      "funding": {
-        "url": "https://github.com/sponsors/sindresorhus"
-      }
-    },
     "node_modules/cached-factory": {
       "version": "0.3.0",
       "resolved": "https://registry.npmjs.org/cached-factory/-/cached-factory-0.3.0.tgz",
@@ -5190,9 +5174,9 @@
       }
     },
     "node_modules/caniuse-lite": {
-      "version": "1.0.30001826",
-      "resolved": "https://registry.npmjs.org/caniuse-lite/-/caniuse-lite-1.0.30001826.tgz",
-      "integrity": "sha512-wTB+9tIbLro/BCXwLuNV1meHE4L9dS6dArMDwgYfNBPMYScqClHyGunhkCSDtHhe/69Xl0sHlKgBVZ+fNsYtWA==",
+      "version": "1.0.30001828",
+      "resolved": "https://registry.npmjs.org/caniuse-lite/-/caniuse-lite-1.0.30001828.tgz",
+      "integrity": "sha512-7MWeT+3DlrpuDybTWHl4Zb1Z80Z1fLLnOXuBjDXebzDVcqnEWUlV8JcbASg8B8BhcW8QT2UiR1KAtzYFIZHZYA==",
       "funding": [
         {
           "type": "opencollective",
@@ -6659,9 +6643,9 @@
       }
     },
     "node_modules/electron-to-chromium": {
-      "version": "1.5.486",
-      "resolved": "https://registry.npmjs.org/electron-to-chromium/-/electron-to-chromium-1.5.486.tgz",
-      "integrity": "sha512-rpybw4Ac4ak/An6G1Me2+61xzwobowDGyuJe71QHHOVpkZv4fPVobsLl7WH6zHSKusAMpaHxGKTpOvpy7+r3dQ==",
+      "version": "1.5.495",
+      "resolved": "https://registry.npmjs.org/electron-to-chromium/-/electron-to-chromium-1.5.495.tgz",
+      "integrity": "sha512-dZcmtNbDI5oeT9uP9Z+D7h/H5C1mvBewDTLgZgo9WgyPmqOXSt2cmoCK99evPygUOn9lyXZ4w0Eb8APrkBjqBA==",
       "license": "ISC"
     },
     "node_modules/elliptic": {
@@ -6835,13 +6819,6 @@
         "node": ">= 0.4"
       }
     },
-    "node_modules/es-module-lexer": {
-      "version": "2.3.2",
-      "resolved": "https://registry.npmjs.org/es-module-lexer/-/es-module-lexer-2.3.2.tgz",
-      "integrity": "sha512-poHGpORABojJJucnV9KbOavETW8lBVnphkW77ER5/BQ5Fz7oXSoCNek7IH3vR5nRjdsEz926ibFYX8KtLQmdyw==",
-      "dev": true,
-      "license": "MIT"
-    },
     "node_modules/es-object-atoms": {
       "version": "1.1.2",
       "resolved": "https://registry.npmjs.org/es-object-atoms/-/es-object-atoms-1.1.2.tgz",
@@ -6970,16 +6947,16 @@
       }
     },
     "node_modules/eslint-plugin-expect-type": {
-      "version": "0.7.0",
-      "resolved": "https://registry.npmjs.org/eslint-plugin-expect-type/-/eslint-plugin-expect-type-0.7.0.tgz",
-      "integrity": "sha512-oeI4oaG/1holaqSqBMXAD58SlMDTvWTc+BTIT1c2AoN7GR6c3rDlS7dIoqfKrBe9uovboR7FMhW9dIxAIOtyCQ==",
+      "version": "0.7.3",
+      "resolved": "https://registry.npmjs.org/eslint-plugin-expect-type/-/eslint-plugin-expect-type-0.7.3.tgz",
+      "integrity": "sha512-nCl46pCocHn/ox7YQSU83aSFUJiE1yi3X2mVvSJh9JSplxcQ4FG26/JYkt0RCXEFkQZJOTR4Q4GWWW3le+Bo7A==",
       "dev": true,
       "license": "Apache-2.0",
       "dependencies": {
         "@typescript-eslint/utils": "^6.10.0 || ^7.0.1 || ^8",
         "cached-factory": "^0.3.0",
-        "fs-extra": "^11.1.1",
-        "get-tsconfig": "^4.8.1"
+        "fs-extra": "^11.4.0",
+        "get-tsconfig": "^4.14.3"
       },
       "engines": {
         "node": "^20.19.0 || >=22.12.0"
@@ -7919,20 +7896,23 @@
       }
     },
     "node_modules/formatly": {
-      "version": "0.11.4",
-      "resolved": "https://registry.npmjs.org/formatly/-/formatly-0.11.4.tgz",
-      "integrity": "sha512-TeCC10lP8KCgoX+Fe5lryILIT0/Dy+nP0OSVnsuB5CwXoLuOdqxCYlPFF1inR8S/zTy1ec7TjhS2TeRKWzzImA==",
+      "version": "0.12.3",
+      "resolved": "https://registry.npmjs.org/formatly/-/formatly-0.12.3.tgz",
+      "integrity": "sha512-jGtjZLVw6OXvfwqxrxYBc+x+CxmOcMT/KjZagmkrYCQTEtQxJPablRqZPFSNq75drNsHsadjb1djIsE9KE705w==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
         "fd-package-json": "^2.0.0",
-        "package-manager-detector": "^1.8.0"
+        "package-manager-detector": "^1.8.0",
+        "parse-standard-args": "^0.3.0",
+        "tinyexec": "^1.3.1",
+        "zod": "^4.2.0"
       },
       "bin": {
         "formatly": "bin/index.mjs"
       },
       "engines": {
-        "node": ">=18.14.0"
+        "node": "^20.12.0 || >=22"
       }
     },
     "node_modules/fs-extra": {
@@ -8262,9 +8242,9 @@
       }
     },
     "node_modules/globby/node_modules/ignore": {
-      "version": "7.0.14",
-      "resolved": "https://registry.npmjs.org/ignore/-/ignore-7.0.14.tgz",
-      "integrity": "sha512-wCBiZ77u1tuWde6G/nfOtLaCTYcFDU5yCzARzK10y+rLhzYoL7a7yEemcopcc2Mzow7gZOIjnV2ym1NYmdiJOQ==",
+      "version": "7.0.17",
+      "resolved": "https://registry.npmjs.org/ignore/-/ignore-7.0.17.tgz",
+      "integrity": "sha512-0c3zcBRlWmcKhcIQWckzkYncJRv5HHB8O32wO/FcWL8DDXWDJgiEF6SX9ThbTv5h/eZ+xJK+VvDjjQ+cQJhp3Q==",
       "dev": true,
       "license": "MIT",
       "engines": {
@@ -9713,9 +9693,9 @@
       }
     },
     "node_modules/knip": {
-      "version": "6.45.1",
-      "resolved": "https://registry.npmjs.org/knip/-/knip-6.45.1.tgz",
-      "integrity": "sha512-zp3zXKy2cZWiIttdlWU5fisKxVQaLSU6471ej0KGz1GdHdaHxpzTAO/LIyFNc3gU3v1W7LJaqvYumoO3l/u+6A==",
+      "version": "6.49.0",
+      "resolved": "https://registry.npmjs.org/knip/-/knip-6.49.0.tgz",
+      "integrity": "sha512-8Gf4R0xcJx1NdNKfr6gOGgSVBE1flB+KHPKPybDTKJ/hPtnswxyFE7Zpsk71kBvzAKReezakbe3DbQ0qAT4vzA==",
       "dev": true,
       "funding": [
         {
@@ -9729,16 +9709,16 @@
       ],
       "license": "ISC",
       "dependencies": {
-        "formatly": "^0.11.4",
+        "formatly": "^0.12.3",
         "get-tsconfig": "4.14.3",
         "jiti": "^2.7.0",
-        "oxc-parser": "^0.156.0",
+        "oxc-parser": "^0.160.0",
         "oxc-resolver": "11.24.2",
         "picomatch": "^4.0.7",
         "smol-toml": "^1.9.1",
         "strip-json-comments": "5.0.3",
         "tinyglobby": "^0.2.17",
-        "unbash": "^6.0.4",
+        "unbash": "^6.0.5",
         "yaml": "^2.9.1"
       },
       "bin": {
@@ -10549,9 +10529,9 @@
       "license": "MIT"
     },
     "node_modules/memoize-one": {
-      "version": "6.0.0",
-      "resolved": "https://registry.npmjs.org/memoize-one/-/memoize-one-6.0.0.tgz",
-      "integrity": "sha512-rkpe71W0N0c0Xz6QD0eJETuWAJGnJ9afsl1srmwPrI+yBCkge5EycXXbYRyvL29zZVUWQCY7InPRCv3GDXuZNw==",
+      "version": "7.0.0",
+      "resolved": "https://registry.npmjs.org/memoize-one/-/memoize-one-7.0.0.tgz",
+      "integrity": "sha512-2N/rFuzS9eTTDXVmo/PO86KmapXPCOqDgR3eOnmWW1NVW8YXGzXcTWMKiGq/VAsYVl42Pd8rQ2DMsoYunIATLw==",
       "dev": true,
       "license": "MIT"
     },
@@ -10583,13 +10563,13 @@
       }
     },
     "node_modules/metascraper": {
-      "version": "5.58.6",
-      "resolved": "https://registry.npmjs.org/metascraper/-/metascraper-5.58.6.tgz",
-      "integrity": "sha512-pAyeLuxiY3MRst2UBD0jjGCm7VFBF8hX4ogNbWnRF9iK3qFTYEQWqUqBTzsnd9628wlJRFi6hZtdw8C0wKr34g==",
+      "version": "5.58.10",
+      "resolved": "https://registry.npmjs.org/metascraper/-/metascraper-5.58.10.tgz",
+      "integrity": "sha512-suCwS06TnAu2MM4ZuyZ8vtaVUPsF6t0Y55dwHpd0bDqV3mGrOPVFafs1d451kc8JVQTQNDtxVuusaRbMQGBqjQ==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@metascraper/helpers": "5.58.4",
+        "@metascraper/helpers": "5.58.10",
         "cheerio": "~1.2.0",
         "debug-logfmt": "~1.4.15",
         "whoops": "~5.1.4"
@@ -10599,39 +10579,39 @@
       }
     },
     "node_modules/metascraper-description": {
-      "version": "5.58.4",
-      "resolved": "https://registry.npmjs.org/metascraper-description/-/metascraper-description-5.58.4.tgz",
-      "integrity": "sha512-uWfbJr7h2FTJKgryAPMGbt5Qr8UMGtl/BsDIehoAZq1sIs+cns4gtJzfclUj22wsEgd5TNJoTXMtMdzVeS2Xdg==",
+      "version": "5.58.10",
+      "resolved": "https://registry.npmjs.org/metascraper-description/-/metascraper-description-5.58.10.tgz",
+      "integrity": "sha512-BoTAT9ciV91mwfeVyPiNeyesL4cWlFCfRQrlKMZNZaF/Ju4BfUUM6Ckd2pwuaM79Rm1YkwvGdQNIdjKOyfk7SA==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@metascraper/helpers": "5.58.4"
+        "@metascraper/helpers": "5.58.10"
       },
       "engines": {
         "node": ">= 22"
       }
     },
     "node_modules/metascraper-image": {
-      "version": "5.58.4",
-      "resolved": "https://registry.npmjs.org/metascraper-image/-/metascraper-image-5.58.4.tgz",
-      "integrity": "sha512-Ft9XbmVYMjLcf6ohySi8ChVUHt8I5y7XdB8+DYB7QiTarZiAVYojysVzXKj9xhrrpsH/ShFySL3su3uyzSTvLA==",
+      "version": "5.58.10",
+      "resolved": "https://registry.npmjs.org/metascraper-image/-/metascraper-image-5.58.10.tgz",
+      "integrity": "sha512-vh/djru4/HFDIP7Eb/qtS+a/o8Bw066muXS5YVrwB0www5pNgStgMDiVBPWuRl39VsxKvHErhirTVT5vo1/PeQ==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@metascraper/helpers": "5.58.4"
+        "@metascraper/helpers": "5.58.10"
       },
       "engines": {
         "node": ">= 22"
       }
     },
     "node_modules/metascraper-logo": {
-      "version": "5.58.4",
-      "resolved": "https://registry.npmjs.org/metascraper-logo/-/metascraper-logo-5.58.4.tgz",
-      "integrity": "sha512-PL/4sQoQGG92+QMEuIHxUuZrnjwh3us7nSEaffEOmVzNR/+L9zSTP6BTEdpZiw9S/v5yDps54kShQ/AhGIMFAg==",
+      "version": "5.58.10",
+      "resolved": "https://registry.npmjs.org/metascraper-logo/-/metascraper-logo-5.58.10.tgz",
+      "integrity": "sha512-JSR8ud0ZgjNFbTeEHdVhV5R8pCKRF/T95e3rPta0gvezm985WXxw/2TaXPUJoRJcbYYJOU/NniutoKdaxUXf0A==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@metascraper/helpers": "5.58.4",
+        "@metascraper/helpers": "5.58.10",
         "lodash": "~4.18.1"
       },
       "engines": {
@@ -10639,14 +10619,14 @@
       }
     },
     "node_modules/metascraper-logo-favicon": {
-      "version": "5.58.4",
-      "resolved": "https://registry.npmjs.org/metascraper-logo-favicon/-/metascraper-logo-favicon-5.58.4.tgz",
-      "integrity": "sha512-VePE8rkd7S7wmLfHAbQ6M43jI19rWBQmJxortDKXYeE52I9CRzmh8cW4uloqy/ypidBNfUGMhmbqdrbvzkwufA==",
+      "version": "5.58.10",
+      "resolved": "https://registry.npmjs.org/metascraper-logo-favicon/-/metascraper-logo-favicon-5.58.10.tgz",
+      "integrity": "sha512-/bJWLvQ4PH/7zDmeYzEK1oH7LFxnxekJeZLdosQIHO0PYo7QpNzXNBnf1uTiW2gvl7hlHfiW9ZdHgiOW3yVqTQ==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
         "@keyvhq/memoize": "~2.2.7",
-        "@metascraper/helpers": "5.58.4",
+        "@metascraper/helpers": "5.58.10",
         "lodash": "~4.18.1",
         "reachable-url": "~2.1.4"
       },
@@ -10655,13 +10635,13 @@
       }
     },
     "node_modules/metascraper-title": {
-      "version": "5.58.4",
-      "resolved": "https://registry.npmjs.org/metascraper-title/-/metascraper-title-5.58.4.tgz",
-      "integrity": "sha512-G0/Vhm3kxNhbF0E19TlyxXa3MeIe5AeRfrf50yCyKEbJspeWVX2E+nskSCt+pibQnYUnHxh942KudUoWrzKW5Q==",
+      "version": "5.58.10",
+      "resolved": "https://registry.npmjs.org/metascraper-title/-/metascraper-title-5.58.10.tgz",
+      "integrity": "sha512-3BzIq34wcem/RTl1Ve20EEHu9wJio/EISbjeaKD8JbAEfjHeux/FvGC+FWTCvig9lTH9sOJJGQLU9nn1L3RcBw==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@metascraper/helpers": "5.58.4"
+        "@metascraper/helpers": "5.58.10"
       },
       "engines": {
         "node": ">= 22"
@@ -11529,9 +11509,9 @@
       "license": "MIT"
     },
     "node_modules/minimatch": {
-      "version": "11.0.8",
-      "resolved": "https://registry.npmjs.org/minimatch/-/minimatch-11.0.8.tgz",
-      "integrity": "sha512-nFQuYSTVrGvysVBps5Ih+0BdnYFN/Cj3C816r6+p7yK+FHrVLGE4O4N9AFwykrlNlvM2HYt+Rad1Uiro6h88Ig==",
+      "version": "11.0.9",
+      "resolved": "https://registry.npmjs.org/minimatch/-/minimatch-11.0.9.tgz",
+      "integrity": "sha512-KCFkfyjqerNlSstjlhIGNXIKZGA/6O4V4RlhZ+Dsr621SPPw0mzlypE9D9ZOoPiVefHID+j7/XuMMlqfD/F60Q==",
       "license": "BlueOak-1.0.0",
       "dependencies": {
         "@isaacs/nonrecursive-glob-match": "^1.1.0",
@@ -11555,14 +11535,14 @@
       }
     },
     "node_modules/minimizer-webpack-plugin": {
-      "version": "5.14.0",
-      "resolved": "https://registry.npmjs.org/minimizer-webpack-plugin/-/minimizer-webpack-plugin-5.14.0.tgz",
-      "integrity": "sha512-PnvQXCJxhgH2ZVVO7Lj0sM6q8L1XGxnUvd8wVQIRwi8khMCLq5wg0Ngxe44bcuZL2FSN81RdVE7YHEVzTKsQDQ==",
+      "version": "5.14.1",
+      "resolved": "https://registry.npmjs.org/minimizer-webpack-plugin/-/minimizer-webpack-plugin-5.14.1.tgz",
+      "integrity": "sha512-qsfTb5Ao4nre9krFweqj8k5bVU7KxgsP4WkLO/ITTuiJkbitCzYBY+Aum5KTKRhY0wDr8VJ1RILsTCSUtPd1kQ==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
         "jest-worker": "^27.4.5",
-        "schema-utils": "^4.6.0",
+        "schema-utils": "^4.8.5",
         "terser": "^5.51.0"
       },
       "engines": {
@@ -11664,9 +11644,9 @@
       "license": "MIT"
     },
     "node_modules/minimizer-webpack-plugin/node_modules/schema-utils": {
-      "version": "4.8.3",
-      "resolved": "https://registry.npmjs.org/schema-utils/-/schema-utils-4.8.3.tgz",
-      "integrity": "sha512-qIfo3f+lRNqnMPgpXSKvUhsT3pY5U+ppmgGr4j8LanFP3W/Ze+xj8DY/dPb5qVu3m6qFIMyMWKVRLNKxrNhxWg==",
+      "version": "4.8.5",
+      "resolved": "https://registry.npmjs.org/schema-utils/-/schema-utils-4.8.5.tgz",
+      "integrity": "sha512-K1RRP7aTUAY2lGXNzPwjMK6AMMzbETdpF3pTPMEnH/RrpmPx6K1X47/gSebrV+1I9pRcgpwZwqpYBlyZAsliiw==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
@@ -12063,9 +12043,9 @@
       }
     },
     "node_modules/node-releases": {
-      "version": "2.0.64",
-      "resolved": "https://registry.npmjs.org/node-releases/-/node-releases-2.0.64.tgz",
-      "integrity": "sha512-zAPCKqMcnqs2nGy6nlkm7JduFseiBJy3EXHGLh+8pFR+TxGCBxxiEN21+UROU5CKwX/f4TlUcYjiM+vs/tsyxw==",
+      "version": "2.0.66",
+      "resolved": "https://registry.npmjs.org/node-releases/-/node-releases-2.0.66.tgz",
+      "integrity": "sha512-uSMWN9/XtWzxaE0d9ZNHe00Hda6028AXH3WRjTsK71neiPCSeL5nGSD9MXTQX/6Qx0k7Op1AyyinmIUw9fBzrg==",
       "license": "MIT",
       "engines": {
         "node": ">=18"
@@ -12226,9 +12206,9 @@
       "license": "MIT"
     },
     "node_modules/object-inspect": {
-      "version": "1.13.4",
-      "resolved": "https://registry.npmjs.org/object-inspect/-/object-inspect-1.13.4.tgz",
-      "integrity": "sha512-W67iLl4J2EXEGTbfeHCffrjDfitvLANg0UlX3wFUUSTx92KXRFegMHUVgSqE+wvhAbi4WqjGg9czysTV2Epbew==",
+      "version": "1.14.0",
+      "resolved": "https://registry.npmjs.org/object-inspect/-/object-inspect-1.14.0.tgz",
+      "integrity": "sha512-IVgHNlp/jwQX271+Xzoq9LZNTWXxZK+cEOrGBOBxXNbn7fapnZ+Ts6TVMgNOuAezwG2wdtnMX97tTPK6VEnuOQ==",
       "dev": true,
       "license": "MIT",
       "engines": {
@@ -12354,13 +12334,13 @@
       "license": "MIT"
     },
     "node_modules/oxc-parser": {
-      "version": "0.156.0",
-      "resolved": "https://registry.npmjs.org/oxc-parser/-/oxc-parser-0.156.0.tgz",
-      "integrity": "sha512-7JhjgOfZjrIFJH5TlHrpRua864Si5GvwrPr5+eIRCY2sszhKXo6pyhP0HQKOGTtfO4UowwZ72XTGba0+lZphOQ==",
+      "version": "0.160.0",
+      "resolved": "https://registry.npmjs.org/oxc-parser/-/oxc-parser-0.160.0.tgz",
+      "integrity": "sha512-IIc9PydmdnTcH1hucWCHfTUbAuHWPDEs8+WlmW7td3jJnaYrbzvPQgcc99FEJc0gURrVU8EskpAr2VMyJ8VbzA==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@oxc-project/types": "^0.156.0"
+        "@oxc-project/types": "^0.160.0"
       },
       "engines": {
         "node": "^20.19.0 || >=22.12.0"
@@ -12369,25 +12349,25 @@
         "url": "https://github.com/sponsors/oxc-project"
       },
       "optionalDependencies": {
-        "@oxc-parser/binding-android-arm-eabi": "0.156.0",
-        "@oxc-parser/binding-android-arm64": "0.156.0",
-        "@oxc-parser/binding-darwin-arm64": "0.156.0",
-        "@oxc-parser/binding-darwin-x64": "0.156.0",
-        "@oxc-parser/binding-freebsd-x64": "0.156.0",
-        "@oxc-parser/binding-linux-arm-gnueabihf": "0.156.0",
-        "@oxc-parser/binding-linux-arm-musleabihf": "0.156.0",
-        "@oxc-parser/binding-linux-arm64-gnu": "0.156.0",
-        "@oxc-parser/binding-linux-arm64-musl": "0.156.0",
-        "@oxc-parser/binding-linux-ppc64-gnu": "0.156.0",
-        "@oxc-parser/binding-linux-riscv64-gnu": "0.156.0",
-        "@oxc-parser/binding-linux-riscv64-musl": "0.156.0",
-        "@oxc-parser/binding-linux-s390x-gnu": "0.156.0",
-        "@oxc-parser/binding-linux-x64-gnu": "0.156.0",
-        "@oxc-parser/binding-linux-x64-musl": "0.156.0",
-        "@oxc-parser/binding-openharmony-arm64": "0.156.0",
-        "@oxc-parser/binding-win32-arm64-msvc": "0.156.0",
-        "@oxc-parser/binding-win32-ia32-msvc": "0.156.0",
-        "@oxc-parser/binding-win32-x64-msvc": "0.156.0"
+        "@oxc-parser/binding-android-arm-eabi": "0.160.0",
+        "@oxc-parser/binding-android-arm64": "0.160.0",
+        "@oxc-parser/binding-darwin-arm64": "0.160.0",
+        "@oxc-parser/binding-darwin-x64": "0.160.0",
+        "@oxc-parser/binding-freebsd-x64": "0.160.0",
+        "@oxc-parser/binding-linux-arm-gnueabihf": "0.160.0",
+        "@oxc-parser/binding-linux-arm-musleabihf": "0.160.0",
+        "@oxc-parser/binding-linux-arm64-gnu": "0.160.0",
+        "@oxc-parser/binding-linux-arm64-musl": "0.160.0",
+        "@oxc-parser/binding-linux-ppc64-gnu": "0.160.0",
+        "@oxc-parser/binding-linux-riscv64-gnu": "0.160.0",
+        "@oxc-parser/binding-linux-riscv64-musl": "0.160.0",
+        "@oxc-parser/binding-linux-s390x-gnu": "0.160.0",
+        "@oxc-parser/binding-linux-x64-gnu": "0.160.0",
+        "@oxc-parser/binding-linux-x64-musl": "0.160.0",
+        "@oxc-parser/binding-openharmony-arm64": "0.160.0",
+        "@oxc-parser/binding-win32-arm64-msvc": "0.160.0",
+        "@oxc-parser/binding-win32-ia32-msvc": "0.160.0",
+        "@oxc-parser/binding-win32-x64-msvc": "0.160.0"
       }
     },
     "node_modules/oxc-resolver": {
@@ -12613,6 +12593,27 @@
         "node": ">=6"
       }
     },
+    "node_modules/parse-standard-args": {
+      "version": "0.3.0",
+      "resolved": "https://registry.npmjs.org/parse-standard-args/-/parse-standard-args-0.3.0.tgz",
+      "integrity": "sha512-SH663jox6V7vxSZgroZJw9DgvSbcNHWOnjHjgvsPyj0/+OIbFraNJyDQbA+ATaAUIi0OGAmV27bIGUgcAEM41g==",
+      "dev": true,
+      "license": "MIT",
+      "dependencies": {
+        "@standard-schema/spec": "^1.1.0"
+      },
+      "engines": {
+        "node": ">=18.7.0"
+      },
+      "peerDependencies": {
+        "@clack/prompts": ">=0.11"
+      },
+      "peerDependenciesMeta": {
+        "@clack/prompts": {
+          "optional": true
+        }
+      }
+    },
     "node_modules/parse-statements": {
       "version": "1.0.11",
       "resolved": "https://registry.npmjs.org/parse-statements/-/parse-statements-1.0.11.tgz",
@@ -12963,9 +12964,9 @@
       }
     },
     "node_modules/prettier": {
-      "version": "3.9.10",
-      "resolved": "https://registry.npmjs.org/prettier/-/prettier-3.9.10.tgz",
-      "integrity": "sha512-skGHTH1Yb9QvaTC4hWnRTzEYtCpApF0UMBPz+t/0ZPzP8ihefo/btKd+QA7pUE0fEwA1SbS/NmhyEcstdXOIdA==",
+      "version": "3.10.1",
+      "resolved": "https://registry.npmjs.org/prettier/-/prettier-3.10.1.tgz",
+      "integrity": "sha512-70vp3ZUYoPlFbF9uiTdXHUUCGEIp7d4+6p+8DYbkm2jP7x/3i/paXVF6dopSI3zd/CEitrZN1rc4i85xWmmXlg==",
       "dev": true,
       "license": "MIT",
       "bin": {
@@ -13254,9 +13255,9 @@
       }
     },
     "node_modules/re2": {
-      "version": "1.27.1",
-      "resolved": "https://registry.npmjs.org/re2/-/re2-1.27.1.tgz",
-      "integrity": "sha512-J0RHubiwH/isNWD2Z+TX+hpVZCkaS/X30KPtYwckK5sjEaW8BRhnd15EPIjBB5GxD174iEVtJmmCoqfErH1qDQ==",
+      "version": "1.27.2",
+      "resolved": "https://registry.npmjs.org/re2/-/re2-1.27.2.tgz",
+      "integrity": "sha512-bjhBWehTN+8J7Ch3PxCSvqySP/E2jh/pDKFy0kCNm/a4ZmkrtcsHw+/ziE7JCMVyB/iYuhzgc3mrY3gKp7JSRw==",
       "dev": true,
       "hasInstallScript": true,
       "license": "BSD-3-Clause",
@@ -14391,13 +14392,13 @@
       }
     },
     "node_modules/source-map-js": {
-      "version": "1.2.2",
-      "resolved": "https://registry.npmjs.org/source-map-js/-/source-map-js-1.2.2.tgz",
-      "integrity": "sha512-KGj/8Y43x35aZVDtt+J4mK1hoLGHULMYfSkODJNQjNDC3oW1PqPoxMwo0pLUsWM/UEGzON/NxeHywEfNXNP3Vw==",
+      "version": "1.2.4",
+      "resolved": "https://registry.npmjs.org/source-map-js/-/source-map-js-1.2.4.tgz",
+      "integrity": "sha512-J7ZjMvHd9O1fcT/5V09QWaaSl2BbWx3F6O08spde82Namf9UB0GxRVIPiNbVsdKkoizHiSpTodo3vp2bAy91MA==",
       "dev": true,
       "license": "BSD-3-Clause",
       "engines": {
-        "node": ">=0.10.0"
+        "node": ">=6.0.0"
       }
     },
     "node_modules/source-map-support": {
@@ -14503,9 +14504,9 @@
       }
     },
     "node_modules/string_decoder": {
-      "version": "1.3.0",
-      "resolved": "https://registry.npmjs.org/string_decoder/-/string_decoder-1.3.0.tgz",
-      "integrity": "sha512-hkRX8U1WjJFd8LsDJ2yQ/wWWxaopEsABU1XfkM8A+j0+85JAGppt16cr1Whg6KIbb4okU6Mql6BOj+uup/wKeA==",
+      "version": "1.4.0",
+      "resolved": "https://registry.npmjs.org/string_decoder/-/string_decoder-1.4.0.tgz",
+      "integrity": "sha512-r8azg21Y67ckRmeG0hHol5CeDXMs4ZFkFT6eXMO39hX7khvJcopBcYTCeWZ0rQXkMoPh8lVdbjmsOMGL8krxRQ==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
@@ -14725,9 +14726,9 @@
       }
     },
     "node_modules/tar": {
-      "version": "7.5.23",
-      "resolved": "https://registry.npmjs.org/tar/-/tar-7.5.23.tgz",
-      "integrity": "sha512-lkukzdoGngZHJZXxW4S/E4Fp9ghTDlyZXrQGRNoJ/LXvDKcXUTq2sg5yQe74po7Voea6n/IN09+wE/QvJMiifA==",
+      "version": "7.5.24",
+      "resolved": "https://registry.npmjs.org/tar/-/tar-7.5.24.tgz",
+      "integrity": "sha512-to/OxuCk5DeVONcjjODT7aeoRq5NIPPlfPc0tNML+wLlnf6u5BcJz97Uukv3pT3jzorkFhUevylkAiBr+ZmV2w==",
       "dev": true,
       "license": "BlueOak-1.0.0",
       "dependencies": {
@@ -14742,9 +14743,9 @@
       }
     },
     "node_modules/terser": {
-      "version": "5.51.2",
-      "resolved": "https://registry.npmjs.org/terser/-/terser-5.51.2.tgz",
-      "integrity": "sha512-bWnjSNscmuI+GJze6ZupnHP8G/cTcsJF+bXCeQknk2SHQsgbNJnLrqiH9jZ2W4STPVXH2mDKKRX3iwPhc9Cn/Q==",
+      "version": "5.51.4",
+      "resolved": "https://registry.npmjs.org/terser/-/terser-5.51.4.tgz",
+      "integrity": "sha512-VPi1CkDvCWLGUVIToctNBG+NdHbSXwOPjHJnQ3pdB0XknaldnI76wSkAFOGxV2ZdkzOP5d6gpQ5c58XvDghRvw==",
       "dev": true,
       "license": "BSD-2-Clause",
       "dependencies": {
@@ -14886,6 +14887,16 @@
         "node": ">=0.6.0"
       }
     },
+    "node_modules/tinyexec": {
+      "version": "1.4.0",
+      "resolved": "https://registry.npmjs.org/tinyexec/-/tinyexec-1.4.0.tgz",
+      "integrity": "sha512-PV6lIcJQh57aFeJDwx16JNHmgFRh5xguzallrDW1qe8nAghYgr5MKz2K5k7wEyV/ygZhdnIAP8+HZSarHPBCsg==",
+      "dev": true,
+      "license": "MIT",
+      "engines": {
+        "node": ">=18"
+      }
+    },
     "node_modules/tinyglobby": {
       "version": "0.2.17",
       "resolved": "https://registry.npmjs.org/tinyglobby/-/tinyglobby-0.2.17.tgz",
@@ -14914,22 +14925,22 @@
       }
     },
     "node_modules/tldts": {
-      "version": "7.4.28",
-      "resolved": "https://registry.npmjs.org/tldts/-/tldts-7.4.28.tgz",
-      "integrity": "sha512-zbyA+C3nBymq7u4gZnKShj7RcyxJuQy66VRF9V9Zx8g1Jl8ui+9DVbV6knlRKaqKX6nSvhhy7D7KM75A6uVf6g==",
+      "version": "7.5.6",
+      "resolved": "https://registry.npmjs.org/tldts/-/tldts-7.5.6.tgz",
+      "integrity": "sha512-78a/2zOOpMAgcd+GhQMx8tQSGYojszqzAKhXzd5/t7lgyglt1INshF2tiVfWBw9NNYaMuMVCz1RAcggt383LTg==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "tldts-core": "^7.4.28"
+        "tldts-core": "^7.5.6"
       },
       "bin": {
         "tldts": "bin/cli.js"
       }
     },
     "node_modules/tldts-core": {
-      "version": "7.5.4",
-      "resolved": "https://registry.npmjs.org/tldts-core/-/tldts-core-7.5.4.tgz",
-      "integrity": "sha512-9+4zWtKEDZ3V3FoZ1B97rv+5z5oqp7yeXGVze3CxgQ+CJro9do9DCPD00wxstYZDXDMXsurkBerFfiB6GYtPbA==",
+      "version": "7.6.2",
+      "resolved": "https://registry.npmjs.org/tldts-core/-/tldts-core-7.6.2.tgz",
+      "integrity": "sha512-/ZG+gignPzfgtpWNnbS7AKcU1ptt9jDqhIlr7vHOaw/Psz6HjXyB2CeFS3RrUGYwER/Q4F6IS8+9rZuYfRUz+Q==",
       "dev": true,
       "license": "MIT"
     },
@@ -15189,9 +15200,9 @@
       "license": "MIT"
     },
     "node_modules/unbash": {
-      "version": "6.0.4",
-      "resolved": "https://registry.npmjs.org/unbash/-/unbash-6.0.4.tgz",
-      "integrity": "sha512-t3OptUArewg9OpYGDskTSlxhyLDahfmZ4d36hE44Efb1y3HRLLpzsVqwH+AwBVymP4t7pP71xN+nnduudn2awA==",
+      "version": "6.0.5",
+      "resolved": "https://registry.npmjs.org/unbash/-/unbash-6.0.5.tgz",
+      "integrity": "sha512-5P8o+nYRueKpHxmemofYqZRZCSWAi+Tqy31MQS8l/sT54Z+Axn55N9CnWPo19BxxJD4wYYf6RqlcURhWkrFXew==",
       "dev": true,
       "license": "ISC",
       "engines": {
@@ -15205,9 +15216,9 @@
       "dev": true
     },
     "node_modules/undici": {
-      "version": "8.12.4",
-      "resolved": "https://registry.npmjs.org/undici/-/undici-8.12.4.tgz",
-      "integrity": "sha512-8Mx+uNKKER2bA4AdtedkqRbwUCIJFr2nJckXRe5yrDqzePqwLP7VNcctN8/XdmDSbF7mS+jJKIszlL+vbam1VA==",
+      "version": "8.13.1",
+      "resolved": "https://registry.npmjs.org/undici/-/undici-8.13.1.tgz",
+      "integrity": "sha512-Kt7EaPjh0s93lJH/PmW3d5rhkcpUa6fS3jqZ7+YGxNd9L7Xy/i827xe4C2uhhq+pJebM4tQOl5AgHmW11G5Skg==",
       "dev": true,
       "license": "MIT",
       "engines": {
@@ -15319,9 +15330,9 @@
       }
     },
     "node_modules/update-browserslist-db": {
-      "version": "1.3.4",
-      "resolved": "https://registry.npmjs.org/update-browserslist-db/-/update-browserslist-db-1.3.4.tgz",
-      "integrity": "sha512-t8wonIOdQyOjtPd2VktlBu6QjTVTks6v8bSi7kd0r2Vll8TK1JYDZtRRdbmCHOAMphkZgrzK+L+vXK4pyZ8t4A==",
+      "version": "1.4.0",
+      "resolved": "https://registry.npmjs.org/update-browserslist-db/-/update-browserslist-db-1.4.0.tgz",
+      "integrity": "sha512-WPJuOnjI9FWDct4fB+ej4Mz8opLaw5CDcZ2t44tFZ0vIQVYWzBhWR3mkixuUj/A7+vY4V9+ApOZ2YYLwdgq46w==",
       "funding": [
         {
           "type": "opencollective",
@@ -15564,9 +15575,9 @@
       }
     },
     "node_modules/webpack": {
-      "version": "5.112.2",
-      "resolved": "https://registry.npmjs.org/webpack/-/webpack-5.112.2.tgz",
-      "integrity": "sha512-B2tp1LI9D8GVpPDqprdt12ukTkXXahj9MzqSWJq4faSPgOUM7CdZaGAB6HrL/8E6UwbBpdj4vzWDbKoFnVoU6g==",
+      "version": "5.113.0",
+      "resolved": "https://registry.npmjs.org/webpack/-/webpack-5.113.0.tgz",
+      "integrity": "sha512-q54iF0LNaAAdLEt3al9qMXC2zARvcx7LVKjHp+ExjCRkGx0M8TmawGHAXykXwofWzxhNzPTAh3kLVXvNg0El4A==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
@@ -15577,16 +15588,15 @@
         "@webassemblyjs/wasm-parser": "^1.14.1",
         "browserslist": "^4.28.1",
         "chrome-trace-event": "^1.0.2",
-        "enhanced-resolve": "^5.26.0",
-        "es-module-lexer": "^2.1.0",
+        "enhanced-resolve": "^5.27.0",
         "events": "^3.2.0",
         "graceful-fs": "^4.2.11",
         "mime-db": "^1.54.0",
-        "minimizer-webpack-plugin": "^5.13.0",
-        "schema-utils": "^4.8.1",
-        "tapable": "^2.3.0",
-        "watchpack": "^2.6.3",
-        "webpack-sources": "^3.6.0"
+        "minimizer-webpack-plugin": "^5.14.0",
+        "schema-utils": "^4.8.2",
+        "tapable": "^2.3.4",
+        "watchpack": "^2.6.4",
+        "webpack-sources": "^3.7.1"
       },
       "bin": {
         "webpack": "bin/webpack.js"
@@ -15685,9 +15695,9 @@
       }
     },
     "node_modules/webpack-sources": {
-      "version": "3.7.0",
-      "resolved": "https://registry.npmjs.org/webpack-sources/-/webpack-sources-3.7.0.tgz",
-      "integrity": "sha512-PdUhbCycwEgiS1hB/FBDksWKg/ashAIuJKqwdbPn8/dFVgU5LxQiBvG0js6VRRIzPujMrStYCczywp82P0KWng==",
+      "version": "3.7.1",
+      "resolved": "https://registry.npmjs.org/webpack-sources/-/webpack-sources-3.7.1.tgz",
+      "integrity": "sha512-mcxs7A2LsEdwsNqQburqS4QHPR2Ca3NGplUakn6J5GPQvnVZ4oD4IM4FJcT3f8AVN2e2EsjuIVxKj4rorHvyuQ==",
       "dev": true,
       "license": "MIT",
       "engines": {
@@ -15742,9 +15752,9 @@
       }
     },
     "node_modules/webpack/node_modules/schema-utils": {
-      "version": "4.8.3",
-      "resolved": "https://registry.npmjs.org/schema-utils/-/schema-utils-4.8.3.tgz",
-      "integrity": "sha512-qIfo3f+lRNqnMPgpXSKvUhsT3pY5U+ppmgGr4j8LanFP3W/Ze+xj8DY/dPb5qVu3m6qFIMyMWKVRLNKxrNhxWg==",
+      "version": "4.8.5",
+      "resolved": "https://registry.npmjs.org/schema-utils/-/schema-utils-4.8.5.tgz",
+      "integrity": "sha512-K1RRP7aTUAY2lGXNzPwjMK6AMMzbETdpF3pTPMEnH/RrpmPx6K1X47/gSebrV+1I9pRcgpwZwqpYBlyZAsliiw==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
@@ -16295,6 +16305,16 @@
       "dev": true,
       "license": "ISC"
     },
+    "node_modules/zod": {
+      "version": "4.6.7",
+      "resolved": "https://registry.npmjs.org/zod/-/zod-4.6.7.tgz",
+      "integrity": "sha512-g8W2D2kU6a8untc053fX1uVBKzM7yqAxW/3zwk83+6RyF2+SKOuV+c0wBDhUwzV1PaGapmZH+rmcUzPf+3CGwg==",
+      "dev": true,
+      "license": "MIT",
+      "funding": {
+        "url": "https://github.com/sponsors/colinhacks"
+      }
+    },
     "packages/eslint-config-eslint": {
       "version": "14.0.0",
       "license": "MIT",
diff --git a/pkgs/by-name/es/eslint/package.nix b/pkgs/by-name/es/eslint/package.nix
index f571432a3895..ac9fccba7e84 100644
--- a/pkgs/by-name/es/eslint/package.nix
+++ b/pkgs/by-name/es/eslint/package.nix
@@ -7,13 +7,13 @@
 }:
 buildNpmPackage (finalAttrs: {
   pname = "eslint";
-  version = "10.15.0";
+  version = "10.16.0";
 
   src = fetchFromGitHub {
     owner = "eslint";
     repo = "eslint";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-5qBK20PxcS/3we0hAYMmfqZqHRpQBU1vMb+75YdWaR8=";
+    hash = "sha256-sv4IO3Nm2TpBbs7eRhnmdS28BEkcmExH9O8utXqqj30=";
   };
 
   # NOTE: Generating lock-file
@@ -22,7 +22,7 @@ buildNpmPackage (finalAttrs: {
     cp ${./package-lock.json} package-lock.json
   '';
 
-  npmDepsHash = "sha256-viCpDaNzPhBxJEqGbZ5ft9p26uQ1Yw25O02L1C9eUnE=";
+  npmDepsHash = "sha256-pCJSdq0EGSiJxDb4AmL2XAhz0JLkwcyDmGlaYcwYIqs=";
   npmInstallFlags = [ "--omit=dev" ];
 
   dontNpmBuild = true;
