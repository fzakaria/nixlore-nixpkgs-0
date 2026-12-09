From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dataform: 3.1.8 -> 3.2.1
Date: Wed, 09 Dec 2026 16:02:50 +0000
Message-ID: <599897.patch.d229c14dea51@nixpkgs.nixlore.dev>
In-Reply-To: <599897@nixpkgs.nixlore.dev>
References: <599897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599897/commits/d229c14dea511e0bace8930ab6235f69d033a95b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/dataform/package-lock.json | 496 ++++++++-------------
 pkgs/by-name/da/dataform/package.nix       |   6 +-
 2 files changed, 192 insertions(+), 310 deletions(-)

diff --git a/pkgs/by-name/da/dataform/package-lock.json b/pkgs/by-name/da/dataform/package-lock.json
index 63de23d8c551..c368f72cafda 100644
--- a/pkgs/by-name/da/dataform/package-lock.json
+++ b/pkgs/by-name/da/dataform/package-lock.json
@@ -1,89 +1,93 @@
 {
     "name": "@dataform/cli",
-    "version": "3.1.8",
+    "version": "3.2.1",
     "lockfileVersion": 3,
     "requires": true,
     "packages": {
         "": {
             "name": "@dataform/cli",
-            "version": "3.1.8",
+            "version": "3.2.1",
             "license": "Apache-2.0",
             "dependencies": {
-                "@google-cloud/bigquery": "~8.3.0",
-                "@google-cloud/lineage": "^2.1.1",
+                "@google-cloud/bigquery": "^9.6.1",
+                "@google-cloud/dataplex": "^6.3.0",
+                "@google-cloud/lineage": "^3.2.0",
                 "chokidar": "^4.0.3",
-                "fs-extra": "^9.0.0",
-                "glob": "14.0.3",
-                "google-auth-library": "~10.5.0",
+                "fs-extra": "^9.1.0",
+                "glob": "14.0.6",
+                "google-auth-library": "^11.3.4",
                 "google-sql-syntax-ts": "^1.0.3",
-                "ignore": "^7.0.8",
+                "ignore": "^7.0.14",
                 "js-beautify": "1.15.4",
                 "js-yaml": "^4.3.2",
                 "long": "^4.0.0",
-                "moo": "^0.5.0",
-                "object-sizeof": "^1.6.1",
-                "parse-duration": "2.1.6",
+                "moo": "^0.5.3",
+                "object-sizeof": "^1.6.3",
+                "parse-duration": "2.1.11",
                 "promise-pool-executor": "^1.1.1",
-                "protobufjs": "^7.6.5",
+                "protobufjs": "^7.6.6",
                 "readline-sync": "^1.4.9",
-                "semver": "^7.5.2",
+                "semver": "^7.8.6",
                 "tmp": "^0.2.7",
-                "typeid-js": "0.3.0",
+                "typeid-js": "0.7.0",
                 "untildify": "^4.0.0",
-                "yargs": "^16.2.0"
+                "yargs": "^16.2.2"
             },
             "bin": {
                 "dataform": "bundle.js"
+            },
+            "engines": {
+                "node": ">=22.12.0"
             }
         },
         "node_modules/@google-cloud/bigquery": {
-            "version": "8.3.1",
-            "resolved": "https://registry.npmjs.org/@google-cloud/bigquery/-/bigquery-8.3.1.tgz",
-            "integrity": "sha512-F4g9oMgI3EB5Uo+6npRHDSWn1HkVko8GebG1tJtzasn/gknAEFeobQzuLeGYC6SJ92RVdaBpGVisw86P70RrHQ==",
+            "version": "9.7.0",
+            "resolved": "https://registry.npmjs.org/@google-cloud/bigquery/-/bigquery-9.7.0.tgz",
+            "integrity": "sha512-jkXeM6mB7GHLzvlgKMOxzsFbRGIGbla+RNbCwb5qX4ehUif8MrumhdS0djC9W6EAvug3/aySPXrfdRm3GjGaLA==",
             "license": "Apache-2.0",
             "dependencies": {
-                "@google-cloud/common": "^6.0.0",
-                "@google-cloud/paginator": "^6.0.0",
-                "@google-cloud/precise-date": "^5.0.0",
-                "@google-cloud/promisify": "^5.0.0",
+                "@google-cloud/common": "^8.2.2",
+                "@google-cloud/paginator": "^7.2.0",
+                "@google-cloud/precise-date": "^6.2.0",
+                "@google-cloud/promisify": "^6.2.0",
+                "apache-arrow": "^21.0.0",
                 "arrify": "^3.0.0",
                 "big.js": "^7.0.0",
                 "duplexify": "^4.1.3",
                 "extend": "^3.0.2",
                 "stream-events": "^1.0.5",
-                "teeny-request": "^10.0.0"
+                "teeny-request": "^11.1.1"
             },
             "engines": {
-                "node": ">=18"
+                "node": ">=22"
+            },
+            "peerDependencies": {
+                "@google-cloud/bigquery-storage": "^6.3.0"
+            },
+            "peerDependenciesMeta": {
+                "@google-cloud/bigquery-storage": {
+                    "optional": true
+                }
             }
         },
         "node_modules/@google-cloud/common": {
-            "version": "6.1.0",
-            "resolved": "https://registry.npmjs.org/@google-cloud/common/-/common-6.1.0.tgz",
-            "integrity": "sha512-Ohjxjvusr65+SiEVBrilpyn1ir9CM8ZqWjcf7bA8ph1GCunxI6bbwtcl7iGl67A7Lr4Nz7WpNzITNETwggc7pw==",
+            "version": "8.3.0",
+            "resolved": "https://registry.npmjs.org/@google-cloud/common/-/common-8.3.0.tgz",
+            "integrity": "sha512-fbFjxHgMrQpf/7uAoQkefEsUz4FSfF+QDJJFslz3lW41a0bcPJLTVTnVKUMqdZdmBUv3pkSx0L8Ps/js5HHK2Q==",
             "license": "Apache-2.0",
             "dependencies": {
-                "@google-cloud/projectify": "^4.0.0",
-                "@google-cloud/promisify": "^4.0.0",
+                "@google-cloud/projectify": "^6.2.0",
+                "@google-cloud/promisify": "^6.2.0",
                 "arrify": "^2.0.0",
                 "duplexify": "^4.1.3",
                 "extend": "^3.0.2",
-                "google-auth-library": "^10.6.2",
+                "google-auth-library": "^11.3.1",
                 "html-entities": "^2.5.2",
-                "retry-request": "^8.0.0",
-                "teeny-request": "^10.0.0"
+                "retry-request": "^9.1.0",
+                "teeny-request": "^11.1.1"
             },
             "engines": {
-                "node": ">=18"
-            }
-        },
-        "node_modules/@google-cloud/common/node_modules/@google-cloud/promisify": {
-            "version": "4.1.0",
-            "resolved": "https://registry.npmjs.org/@google-cloud/promisify/-/promisify-4.1.0.tgz",
-            "integrity": "sha512-G/FQx5cE/+DqBbOpA5jKsegGwdPniU6PuIEMt+qxWgFxvxuFOzVmp6zYchtYuwAWV5/8Dgs0yAmjvNZv3uXLQg==",
-            "license": "Apache-2.0",
-            "engines": {
-                "node": ">=18"
+                "node": ">=22"
             }
         },
         "node_modules/@google-cloud/common/node_modules/arrify": {
@@ -95,95 +99,67 @@
                 "node": ">=8"
             }
         },
-        "node_modules/@google-cloud/common/node_modules/gcp-metadata": {
-            "version": "8.1.2",
-            "resolved": "https://registry.npmjs.org/gcp-metadata/-/gcp-metadata-8.1.2.tgz",
-            "integrity": "sha512-zV/5HKTfCeKWnxG0Dmrw51hEWFGfcF2xiXqcA3+J90WDuP0SvoiSO5ORvcBsifmx/FoIjgQN3oNOGaQ5PhLFkg==",
-            "license": "Apache-2.0",
-            "dependencies": {
-                "gaxios": "^7.0.0",
-                "google-logging-utils": "^1.0.0",
-                "json-bigint": "^1.0.0"
-            },
-            "engines": {
-                "node": ">=18"
-            }
-        },
-        "node_modules/@google-cloud/common/node_modules/google-auth-library": {
-            "version": "10.9.1",
-            "resolved": "https://registry.npmjs.org/google-auth-library/-/google-auth-library-10.9.1.tgz",
-            "integrity": "sha512-i1ydyHrqcIxXkWh/uBmVkzCvIuq5yiK2ATndIe5XxKholrG/MTYP9xGYka4sQhrbIAgGjL2B6NOE7rFaiF3fXw==",
+        "node_modules/@google-cloud/dataplex": {
+            "version": "6.4.0",
+            "resolved": "https://registry.npmjs.org/@google-cloud/dataplex/-/dataplex-6.4.0.tgz",
+            "integrity": "sha512-D5YNUyidrTG3RQTZN5+vpVY0S7GcjiwsO7TtF58TFNLR6WOD+IsPyLrudyoNK3NHhZXzwvTpmyggQrkADwR1Jw==",
             "license": "Apache-2.0",
             "dependencies": {
-                "base64-js": "^1.3.0",
-                "ecdsa-sig-formatter": "^1.0.11",
-                "gaxios": "^7.1.4",
-                "gcp-metadata": "8.1.2",
-                "google-logging-utils": "1.1.3",
-                "jws": "^4.0.0"
+                "google-gax": "^6.0.0"
             },
             "engines": {
-                "node": ">=18"
-            }
-        },
-        "node_modules/@google-cloud/common/node_modules/google-logging-utils": {
-            "version": "1.1.3",
-            "resolved": "https://registry.npmjs.org/google-logging-utils/-/google-logging-utils-1.1.3.tgz",
-            "integrity": "sha512-eAmLkjDjAFCVXg7A1unxHsLf961m6y17QFqXqAXGj/gVkKFrEICfStRfwUlGNfeCEjNRa32JEWOUTlYXPyyKvA==",
-            "license": "Apache-2.0",
-            "engines": {
-                "node": ">=14"
+                "node": ">=22"
             }
         },
         "node_modules/@google-cloud/lineage": {
-            "version": "2.2.0",
-            "resolved": "https://registry.npmjs.org/@google-cloud/lineage/-/lineage-2.2.0.tgz",
-            "integrity": "sha512-23OKa0KnVViiTzARNIApxz8MYopYianMdVCA3eZUUDV/D2xDS9/j5izxQBn3x27sOK2Z/sKDeUi3ikn7ShFgOA==",
+            "version": "3.3.0",
+            "resolved": "https://registry.npmjs.org/@google-cloud/lineage/-/lineage-3.3.0.tgz",
+            "integrity": "sha512-8QrkfUbM0aiDT2QjNiyjYx8dF20aJXMSBaSz/BC4QsSBEWyAAEzVA3mVyWrOVKdNfBOzRUUowDsZs0g0OJPeYA==",
             "license": "Apache-2.0",
             "dependencies": {
-                "google-gax": "^5.0.0"
+                "google-gax": "^6.0.0"
             },
             "engines": {
-                "node": ">=18"
+                "node": ">=22"
             }
         },
         "node_modules/@google-cloud/paginator": {
-            "version": "6.1.0",
-            "resolved": "https://registry.npmjs.org/@google-cloud/paginator/-/paginator-6.1.0.tgz",
-            "integrity": "sha512-9bxQ/QNhcq5c6ra75khWjA5Q9UHWp0vQnhwesmqPpLLF5PxmxCIsadIA5ssLxKted4/iZ2RlRPkW/E8p68W8cg==",
+            "version": "7.3.0",
+            "resolved": "https://registry.npmjs.org/@google-cloud/paginator/-/paginator-7.3.0.tgz",
+            "integrity": "sha512-S4b7aboiB8lVZezHQp/ub32A3vzJo6h4TzR0pjliMM/qYHMqzAoZtlS8q5nrJ0R6b9kXvlf4TjQXM7O+HY4IkA==",
             "license": "Apache-2.0",
             "dependencies": {
                 "extend": "^3.0.2"
             },
             "engines": {
-                "node": ">=18"
+                "node": ">=22"
             }
         },
         "node_modules/@google-cloud/precise-date": {
-            "version": "5.2.0",
-            "resolved": "https://registry.npmjs.org/@google-cloud/precise-date/-/precise-date-5.2.0.tgz",
-            "integrity": "sha512-ckZ1elVT/JXbO4kxltiT8tumYnTXGIY7OFrDMAJyVWAte/rUYiCuH1YbaKLQrZpYDp522xgTfPqqW/VxfXFdgA==",
+            "version": "6.3.0",
+            "resolved": "https://registry.npmjs.org/@google-cloud/precise-date/-/precise-date-6.3.0.tgz",
+            "integrity": "sha512-UDG6glphvr4e6ObLwPj8bxNzCjSwr5COgqefUtfaOJfTP+TXryB75dVRzdF3w2sz4/4jQA+PUibjqnjNcNGhow==",
             "license": "Apache-2.0",
             "engines": {
-                "node": ">=18"
+                "node": ">=22"
             }
         },
         "node_modules/@google-cloud/projectify": {
-            "version": "4.0.0",
-            "resolved": "https://registry.npmjs.org/@google-cloud/projectify/-/projectify-4.0.0.tgz",
-            "integrity": "sha512-MmaX6HeSvyPbWGwFq7mXdo0uQZLGBYCwziiLIGq5JVX+/bdI3SAq6bP98trV5eTWfLuvsMcIC1YJOF2vfteLFA==",
+            "version": "6.3.0",
+            "resolved": "https://registry.npmjs.org/@google-cloud/projectify/-/projectify-6.3.0.tgz",
+            "integrity": "sha512-yGBb1kp2w2vA21rpX55BXWc3lL7f2sv3YyZ2EAZqIrFxtRNKtVo6MJET52NVmcQ5wAb07kQ9LGPC7qVx4nnzjA==",
             "license": "Apache-2.0",
             "engines": {
-                "node": ">=14.0.0"
+                "node": ">=22"
             }
         },
         "node_modules/@google-cloud/promisify": {
-            "version": "5.1.0",
-            "resolved": "https://registry.npmjs.org/@google-cloud/promisify/-/promisify-5.1.0.tgz",
-            "integrity": "sha512-/j9zzWDxsgKg0hMuFBmLGI8ES9xj4DjXvQnDCKl0w5ed7WE3CGsgHmUoC35rvfBXshSW+5StQGnCUD+RBqITKA==",
+            "version": "6.3.0",
+            "resolved": "https://registry.npmjs.org/@google-cloud/promisify/-/promisify-6.3.0.tgz",
+            "integrity": "sha512-+csTjAjHkn2Tk9ljobAob4yJZ3NH6uJOFW4jfKWRu2KoA2w9Kxziay9AkrHf3tA7Wik1qOwjA75oVRmvsUKifQ==",
             "license": "Apache-2.0",
             "engines": {
-                "node": ">=18"
+                "node": ">=22"
             }
         },
         "node_modules/@grpc/grpc-js": {
@@ -382,6 +358,15 @@
             "integrity": "sha512-XuySG1E38YScSJoMlqovLru4KTUNSjgVTIjyh7qMX6aNN5HY5Ct5LhRJdxO79JtTzKfzV/bnWpz+zquYrISsvw==",
             "license": "MIT"
         },
+        "node_modules/@opentelemetry/api": {
+            "version": "1.10.0",
+            "resolved": "https://registry.npmjs.org/@opentelemetry/api/-/api-1.10.0.tgz",
+            "integrity": "sha512-lMkyes8iHrG+mk6WH7X70MdCLI2RS0FwNBY1PyQ8UemaijE2m5mv5A0Niy3HtbYTFrgkUEQjFMXmSAk2hQDuPQ==",
+            "license": "Apache-2.0",
+            "engines": {
+                "node": ">=8.0.0"
+            }
+        },
         "node_modules/@pkgjs/parseargs": {
             "version": "0.11.0",
             "resolved": "https://registry.npmjs.org/@pkgjs/parseargs/-/parseargs-0.11.0.tgz",
@@ -450,12 +435,12 @@
             "license": "BSD-3-Clause"
         },
         "node_modules/@types/node": {
-            "version": "26.6.11",
-            "resolved": "https://registry.npmjs.org/@types/node/-/node-26.6.11.tgz",
-            "integrity": "sha512-uUyQ2XLEz+EXh34lmS3GhKrkqn/8FU7KUiKRpk347At2bmnMVWss45yz8b4FG/tUtmV1tV/+TVkITItPROyeeQ==",
+            "version": "25.9.12",
+            "resolved": "https://registry.npmjs.org/@types/node/-/node-25.9.12.tgz",
+            "integrity": "sha512-49uWGmIcvfuuEnFIm83Pn7MGcDvdY8UQ3v3DF4O0ouWbElWTaT/HudacSntQwFrnLAgiMoKtXEVV5dFC+DZ2cQ==",
             "license": "MIT",
             "dependencies": {
-                "undici-types": "~8.9.0"
+                "undici-types": ">=7.24.0 <7.24.7"
             }
         },
         "node_modules/abbrev": {
@@ -500,6 +485,21 @@
                 "url": "https://github.com/chalk/ansi-styles?sponsor=1"
             }
         },
+        "node_modules/apache-arrow": {
+            "version": "21.2.0",
+            "resolved": "https://registry.npmjs.org/apache-arrow/-/apache-arrow-21.2.0.tgz",
+            "integrity": "sha512-Hxe6Agq26gQOM954qpzYSllJBPJl+e16U5CkfuMUhLrNba+5nKkttIVlflaovN6oaTratqMGAO8H5u/aNhmHWQ==",
+            "license": "Apache-2.0",
+            "dependencies": {
+                "@types/node": "^25.2.0",
+                "flatbuffers": "^25.1.24",
+                "json-with-bigint": "^3.5.3",
+                "tslib": "^2.6.2"
+            },
+            "bin": {
+                "arrow2csv": "bin/arrow2csv.js"
+            }
+        },
         "node_modules/argparse": {
             "version": "2.0.1",
             "resolved": "https://registry.npmjs.org/argparse/-/argparse-2.0.1.tgz",
@@ -579,9 +579,9 @@
             }
         },
         "node_modules/brace-expansion": {
-            "version": "5.1.0",
-            "resolved": "https://registry.npmjs.org/brace-expansion/-/brace-expansion-5.1.0.tgz",
-            "integrity": "sha512-aa11Dv491GKnYqxaul3aRJ0szew7yMJMfZPnqD44NjGrZXoj62l41OEDDpdpC4eE2P88vBFfLuSyRhpG91NUvg==",
+            "version": "5.1.4",
+            "resolved": "https://registry.npmjs.org/brace-expansion/-/brace-expansion-5.1.4.tgz",
+            "integrity": "sha512-67xbBmHsLUybwUsV3GakzDq/IcaE7bdwqj3BVasf47RkxthHS8jWUTDVydoODGiIUJbsgqDlII9SAIA83YlfHQ==",
             "license": "MIT",
             "dependencies": {
                 "balanced-match": "^4.0.2"
@@ -851,6 +851,12 @@
                 "node": "^12.20 || >= 14.13"
             }
         },
+        "node_modules/flatbuffers": {
+            "version": "25.9.23",
+            "resolved": "https://registry.npmjs.org/flatbuffers/-/flatbuffers-25.9.23.tgz",
+            "integrity": "sha512-MI1qs7Lo4Syw0EOzUl0xjs2lsoeqFku44KpngfIduHBYvzm8h2+7K8YMQh1JtVVVrUvhLpNwqVi4DERegUJhPQ==",
+            "license": "Apache-2.0"
+        },
         "node_modules/foreground-child": {
             "version": "3.3.1",
             "resolved": "https://registry.npmjs.org/foreground-child/-/foreground-child-3.3.1.tgz",
@@ -895,9 +901,9 @@
             }
         },
         "node_modules/gaxios": {
-            "version": "7.3.1",
-            "resolved": "https://registry.npmjs.org/gaxios/-/gaxios-7.3.1.tgz",
-            "integrity": "sha512-kB3rzJV7d9juLZh8/56QTXCwQfxyhdOMdyYk1HdQKFtF8TJTDTZQJtixWIwXdE9Jji91mC41DUNpjleo4L4eAQ==",
+            "version": "8.4.0",
+            "resolved": "https://registry.npmjs.org/gaxios/-/gaxios-8.4.0.tgz",
+            "integrity": "sha512-O9Ayh2q7xUkvanXvKfR8E1b1wb9wWTLygHCbzcowF8qtZhrB41GJ2CVr8gM95TJ2QAhjvZc3q6SfBisA8GKQdQ==",
             "license": "Apache-2.0",
             "dependencies": {
                 "extend": "^3.0.2",
@@ -905,45 +911,21 @@
                 "node-fetch": "^3.3.2"
             },
             "engines": {
-                "node": ">=18"
+                "node": ">=22"
             }
         },
         "node_modules/gcp-metadata": {
-            "version": "8.1.4",
-            "resolved": "https://registry.npmjs.org/gcp-metadata/-/gcp-metadata-8.1.4.tgz",
-            "integrity": "sha512-iJ9KMsiu+xKtNRX0PmGLSaIU3bUBAyzWTyqKemKPzNPsmmsBCQYmlNg+brEbES7IHSXtdVwzBPzx1vz3FAaipw==",
+            "version": "9.3.0",
+            "resolved": "https://registry.npmjs.org/gcp-metadata/-/gcp-metadata-9.3.0.tgz",
+            "integrity": "sha512-yhdCX17vSQOSwHPsKgTeY/4D/FnD1xgA2tUJ+tvyIlmQUd09xd/2Mt9uot2/QTWc8qlahH0Gjm79nrj1at25AQ==",
             "license": "Apache-2.0",
             "dependencies": {
-                "gaxios": "7.1.3",
-                "google-logging-utils": "1.1.3",
+                "gaxios": "^8.3.1",
+                "google-logging-utils": "^2.1.0",
                 "json-bigint": "^1.0.0"
             },
             "engines": {
-                "node": ">=18"
-            }
-        },
-        "node_modules/gcp-metadata/node_modules/gaxios": {
-            "version": "7.1.3",
-            "resolved": "https://registry.npmjs.org/gaxios/-/gaxios-7.1.3.tgz",
-            "integrity": "sha512-YGGyuEdVIjqxkxVH1pUTMY/XtmmsApXrCVv5EU25iX6inEPbV+VakJfLealkBtJN69AQmh1eGOdCl9Sm1UP6XQ==",
-            "license": "Apache-2.0",
-            "dependencies": {
-                "extend": "^3.0.2",
-                "https-proxy-agent": "^7.0.1",
-                "node-fetch": "^3.3.2",
-                "rimraf": "^5.0.1"
-            },
-            "engines": {
-                "node": ">=18"
-            }
-        },
-        "node_modules/gcp-metadata/node_modules/google-logging-utils": {
-            "version": "1.1.3",
-            "resolved": "https://registry.npmjs.org/google-logging-utils/-/google-logging-utils-1.1.3.tgz",
-            "integrity": "sha512-eAmLkjDjAFCVXg7A1unxHsLf961m6y17QFqXqAXGj/gVkKFrEICfStRfwUlGNfeCEjNRa32JEWOUTlYXPyyKvA==",
-            "license": "Apache-2.0",
-            "engines": {
-                "node": ">=14"
+                "node": ">=22"
             }
         },
         "node_modules/get-caller-file": {
@@ -956,12 +938,12 @@
             }
         },
         "node_modules/glob": {
-            "version": "14.0.3",
-            "resolved": "https://registry.npmjs.org/glob/-/glob-14.0.3.tgz",
-            "integrity": "sha512-A1vjIwC3qpdCso45Iw127gnp7sPhqgY8lUQhDrArIs+GbmfaaVPFuoyy7WyLT9EPZCRZ7j7aLdwUhQmHWesEow==",
+            "version": "14.0.6",
+            "resolved": "https://registry.npmjs.org/glob/-/glob-14.0.6.tgz",
+            "integrity": "sha512-OwXjVP2svY5EyLY75Vek96C8qK43gqrt4xsZ+qSILdnaEiJPXkd62mcfUSNx/TQErQRdu5uM5kF67sfONragKw==",
             "license": "BlueOak-1.0.0",
             "dependencies": {
-                "minimatch": "^11.0.2",
+                "minimatch": "^11.0.5",
                 "minipass": "^7.1.3",
                 "path-scurry": "^3.0.0"
             },
@@ -973,61 +955,51 @@
             }
         },
         "node_modules/google-auth-library": {
-            "version": "10.5.0",
-            "resolved": "https://registry.npmjs.org/google-auth-library/-/google-auth-library-10.5.0.tgz",
-            "integrity": "sha512-7ABviyMOlX5hIVD60YOfHw4/CxOfBhyduaYB+wbFWCWoni4N7SLcV46hrVRktuBbZjFC9ONyqamZITN7q3n32w==",
+            "version": "11.4.0",
+            "resolved": "https://registry.npmjs.org/google-auth-library/-/google-auth-library-11.4.0.tgz",
+            "integrity": "sha512-srwp45k3yG3hyZhE/RphOhRyFO5bEW7uSKtDfJ8qBL76bgP7gRO16rFbXAF1yzltPPaPLzSG+irOCrtnMONiQg==",
             "license": "Apache-2.0",
             "dependencies": {
                 "base64-js": "^1.3.0",
                 "ecdsa-sig-formatter": "^1.0.11",
-                "gaxios": "^7.0.0",
-                "gcp-metadata": "^8.0.0",
-                "google-logging-utils": "^1.0.0",
-                "gtoken": "^8.0.0",
+                "gaxios": "^8.3.1",
+                "gcp-metadata": "^9.2.1",
+                "google-logging-utils": "^2.1.0",
                 "jws": "^4.0.0"
             },
             "engines": {
-                "node": ">=18"
+                "node": ">=22"
             }
         },
         "node_modules/google-gax": {
-            "version": "5.0.8",
-            "resolved": "https://registry.npmjs.org/google-gax/-/google-gax-5.0.8.tgz",
-            "integrity": "sha512-M4vpZcXQIC1gqIVGQ7eaU3jXQA6zecStyTXu514TYfThlgSurYJOxHZo9fzU6hAgwPWvuEynAVHWyaIk80VeEA==",
+            "version": "6.18.0",
+            "resolved": "https://registry.npmjs.org/google-gax/-/google-gax-6.18.0.tgz",
+            "integrity": "sha512-gv5OTOQ0RDINe2RaXLzYjssxi8C7HmrP+lDOZUFYEr9bXtz5NKF/HprcvjgYQRxxj9C9BA6Gk41eryZQHlcVig==",
             "license": "Apache-2.0",
             "dependencies": {
                 "@grpc/grpc-js": "^1.12.6",
                 "@grpc/proto-loader": "^0.8.0",
+                "@opentelemetry/api": "^1.9.0",
                 "duplexify": "^4.1.3",
-                "google-auth-library": "10.5.0",
-                "google-logging-utils": "1.1.3",
+                "google-auth-library": "^11.3.1",
+                "google-logging-utils": "^2.3.0",
                 "node-fetch": "^3.3.2",
                 "object-hash": "^3.0.0",
-                "proto3-json-serializer": "3.0.4",
+                "proto3-json-serializer": "^4.1.0",
                 "protobufjs": "^7.5.4",
-                "retry-request": "^8.0.2",
-                "rimraf": "^5.0.1"
+                "retry-request": "^9.1.0"
             },
             "engines": {
-                "node": ">=18"
-            }
-        },
-        "node_modules/google-gax/node_modules/google-logging-utils": {
-            "version": "1.1.3",
-            "resolved": "https://registry.npmjs.org/google-logging-utils/-/google-logging-utils-1.1.3.tgz",
-            "integrity": "sha512-eAmLkjDjAFCVXg7A1unxHsLf961m6y17QFqXqAXGj/gVkKFrEICfStRfwUlGNfeCEjNRa32JEWOUTlYXPyyKvA==",
-            "license": "Apache-2.0",
-            "engines": {
-                "node": ">=14"
+                "node": ">=22"
             }
         },
         "node_modules/google-logging-utils": {
-            "version": "1.2.0",
-            "resolved": "https://registry.npmjs.org/google-logging-utils/-/google-logging-utils-1.2.0.tgz",
-            "integrity": "sha512-WE9av4wKDZgRjBwgVUabocx8T6/7o3Ca1Fat46FXDhXVAFibzNadedcOXrdgd1Kzmk8tsk/9ZH89Wyf/SqeZ3A==",
+            "version": "2.4.0",
+            "resolved": "https://registry.npmjs.org/google-logging-utils/-/google-logging-utils-2.4.0.tgz",
+            "integrity": "sha512-4HXp/fPuY9ikEz1oCZeYe8fPGvOo0jF9uB2SSSWsDCzHRUeZhTjmpHOHxxeH4V2LnKUFDeHmjYnmvQo+94XpMg==",
             "license": "Apache-2.0",
             "engines": {
-                "node": ">=18"
+                "node": ">=22"
             }
         },
         "node_modules/google-sql-syntax-ts": {
@@ -1048,19 +1020,6 @@
             "integrity": "sha512-iuyGF2E4oafQfPsRrG2wtY2ILupMhvtdrhzrxB+0VcjsPpSPttpfYdjnGFGsTi5MaJFjI1jOKHPQ6UTbTj9TAw==",
             "license": "BlueOak-1.0.0"
         },
-        "node_modules/gtoken": {
-            "version": "8.0.0",
-            "resolved": "https://registry.npmjs.org/gtoken/-/gtoken-8.0.0.tgz",
-            "integrity": "sha512-+CqsMbHPiSTdtSO14O51eMNlrp9N79gmeqmXeouJOhfucAedHw9noVe/n5uJk3tbKE6a+6ZCQg3RPhVhHByAIw==",
-            "license": "MIT",
-            "dependencies": {
-                "gaxios": "^7.0.0",
-                "jws": "^4.0.0"
-            },
-            "engines": {
-                "node": ">=18"
-            }
-        },
         "node_modules/html-entities": {
             "version": "2.6.0",
             "resolved": "https://registry.npmjs.org/html-entities/-/html-entities-2.6.0.tgz",
@@ -1275,9 +1234,9 @@
             "license": "MIT"
         },
         "node_modules/js-yaml": {
-            "version": "4.3.2",
-            "resolved": "https://registry.npmjs.org/js-yaml/-/js-yaml-4.3.2.tgz",
-            "integrity": "sha512-SFNOvSJ+Dgf/9An904Yx+CgSlIPCkIpao4qo51lpee25TIRejdH3rhR4EZMGoNx3/TP3O+wzWuiTFl4sqbltzA==",
+            "version": "4.3.3",
+            "resolved": "https://registry.npmjs.org/js-yaml/-/js-yaml-4.3.3.tgz",
+            "integrity": "sha512-Ba8qCsNXxvfnGJyExbqwstn5IFwq8XC2HkzWmJasttDy0B+wDPhZ6CfwcSpSUcgjChic8VBPQG0yumFhofT0rQ==",
             "funding": [
                 {
                     "type": "github",
@@ -1305,6 +1264,12 @@
                 "bignumber.js": "^9.0.0"
             }
         },
+        "node_modules/json-with-bigint": {
+            "version": "3.5.13",
+            "resolved": "https://registry.npmjs.org/json-with-bigint/-/json-with-bigint-3.5.13.tgz",
+            "integrity": "sha512-kNq8c0VHwiWTX8JjrEWtav+XbzVp4Du/Oiv5gYoz43fU9f42FNi8JXpNnqC+FHfu54VSxsfrJ+1ObKcQ2r5DGQ==",
+            "license": "MIT"
+        },
         "node_modules/jsonfile": {
             "version": "6.2.1",
             "resolved": "https://registry.npmjs.org/jsonfile/-/jsonfile-6.2.1.tgz",
@@ -1360,9 +1325,9 @@
             }
         },
         "node_modules/minimatch": {
-            "version": "11.0.9",
-            "resolved": "https://registry.npmjs.org/minimatch/-/minimatch-11.0.9.tgz",
-            "integrity": "sha512-KCFkfyjqerNlSstjlhIGNXIKZGA/6O4V4RlhZ+Dsr621SPPw0mzlypE9D9ZOoPiVefHID+j7/XuMMlqfD/F60Q==",
+            "version": "11.0.12",
+            "resolved": "https://registry.npmjs.org/minimatch/-/minimatch-11.0.12.tgz",
+            "integrity": "sha512-dGyog28vhmnAFXZovYZ1g2HRZoWBXiVSkNSttBGkPU/1u33JN7ZX/iY+xsXbrDcTkkFfeG9kLrJ89IuHZvoxRg==",
             "license": "BlueOak-1.0.0",
             "dependencies": {
                 "@isaacs/nonrecursive-glob-match": "^1.1.0",
@@ -1504,9 +1469,9 @@
             "license": "BlueOak-1.0.0"
         },
         "node_modules/parse-duration": {
-            "version": "2.1.6",
-            "resolved": "https://registry.npmjs.org/parse-duration/-/parse-duration-2.1.6.tgz",
-            "integrity": "sha512-1/A2Exg3NcJGcYdgV/dn4frR7vO2hOW/ohQ4KIgbT4W3raVcpYSszPWiL6I6cKufi4jQM5NbGRXLBj8AoLM4iQ==",
+            "version": "2.1.11",
+            "resolved": "https://registry.npmjs.org/parse-duration/-/parse-duration-2.1.11.tgz",
+            "integrity": "sha512-Z1Njr25ZXSDXdN6u5s2rtnn4khB/Yc+/p0kWhJFnvCWJhDsf5hAv7AO0xMa/nF7uafwwi2JxIp6TGx9CTX4diQ==",
             "license": "MIT"
         },
         "node_modules/path-key": {
@@ -1586,15 +1551,15 @@
             "license": "ISC"
         },
         "node_modules/proto3-json-serializer": {
-            "version": "3.0.4",
-            "resolved": "https://registry.npmjs.org/proto3-json-serializer/-/proto3-json-serializer-3.0.4.tgz",
-            "integrity": "sha512-E1sbAYg3aEbXrq0n1ojJkRHQJGE1kaE/O6GLA94y8rnJBfgvOPTOd1b9hOceQK1FFZI9qMh1vBERCyO2ifubcw==",
+            "version": "4.2.0",
+            "resolved": "https://registry.npmjs.org/proto3-json-serializer/-/proto3-json-serializer-4.2.0.tgz",
+            "integrity": "sha512-G4strHXxdX9HD/EQ+heyJD/mrm3IUObeWZJ2sltAPcM/ojnoBt6GCsLSiA/TMoJ2BnTSdP4tXcXb1b3ZKOBKrw==",
             "license": "Apache-2.0",
             "dependencies": {
-                "protobufjs": "^7.4.0"
+                "protobufjs": "^7.5.4"
             },
             "engines": {
-                "node": ">=18"
+                "node": ">=22"
             }
         },
         "node_modules/protobufjs": {
@@ -1672,104 +1637,15 @@
             }
         },
         "node_modules/retry-request": {
-            "version": "8.0.4",
-            "resolved": "https://registry.npmjs.org/retry-request/-/retry-request-8.0.4.tgz",
-            "integrity": "sha512-pI6/7eabUYkZxamkOq0g0uMxKLLGnjzhefY+vL8bVXag5rto4OU2YBTPytWLuHH7aEKD6fn7kJycQfid0Mwnkw==",
+            "version": "9.2.0",
+            "resolved": "https://registry.npmjs.org/retry-request/-/retry-request-9.2.0.tgz",
+            "integrity": "sha512-gphbNorT8tyQEXrnXCBSr2dvTc32J4gzor0xF1Wvm1apV4sMdi4UlXLBqUpIJrdqY6oQdddO29rXevPcS5OQJA==",
             "license": "MIT",
             "dependencies": {
-                "extend": "^3.0.2",
-                "teeny-request": "^10.0.0"
-            },
-            "engines": {
-                "node": ">=18"
-            }
-        },
-        "node_modules/rimraf": {
-            "version": "5.0.10",
-            "resolved": "https://registry.npmjs.org/rimraf/-/rimraf-5.0.10.tgz",
-            "integrity": "sha512-l0OE8wL34P4nJH/H2ffoaniAokM2qSmrtXHmlpvYr5AVVX8msAyW0l8NVJFDxlSK4u3Uh/f41cQheDVdnYijwQ==",
-            "license": "ISC",
-            "dependencies": {
-                "glob": "^10.3.7"
-            },
-            "bin": {
-                "rimraf": "dist/esm/bin.mjs"
-            },
-            "funding": {
-                "url": "https://github.com/sponsors/isaacs"
-            }
-        },
-        "node_modules/rimraf/node_modules/balanced-match": {
-            "version": "1.0.2",
-            "resolved": "https://registry.npmjs.org/balanced-match/-/balanced-match-1.0.2.tgz",
-            "integrity": "sha512-3oSeUO0TMV67hN1AmbXsK4yaqU7tjiHlbxRDZOpH0KW9+CeX4bRAaX0Anxt0tx2MrpRpWwQaPwIlISEJhYU5Pw==",
-            "license": "MIT"
-        },
-        "node_modules/rimraf/node_modules/brace-expansion": {
-            "version": "2.1.8",
-            "resolved": "https://registry.npmjs.org/brace-expansion/-/brace-expansion-2.1.8.tgz",
-            "integrity": "sha512-BnlDzDYQoplTsZSvPi86CNzmbcb07X8ufR8fk1zivaiEJlXJkiq1MQyDCVmlWcsWbj6aWXqHnrwwevbrm/Saig==",
-            "license": "MIT",
-            "dependencies": {
-                "balanced-match": "^1.0.0"
-            }
-        },
-        "node_modules/rimraf/node_modules/glob": {
-            "version": "10.5.0",
-            "resolved": "https://registry.npmjs.org/glob/-/glob-10.5.0.tgz",
-            "integrity": "sha512-DfXN8DfhJ7NH3Oe7cFmu3NCu1wKbkReJ8TorzSAFbSKrlNaQSKfIzqYqVY8zlbs2NLBbWpRiU52GX2PbaBVNkg==",
-            "deprecated": "Old versions of glob are not supported, and contain widely publicized security vulnerabilities, which have been fixed in the current version. Please update. Support for old versions may be purchased (at exorbitant rates) by contacting i@izs.me",
-            "license": "ISC",
-            "dependencies": {
-                "foreground-child": "^3.1.0",
-                "jackspeak": "^3.1.2",
-                "minimatch": "^9.0.4",
-                "minipass": "^7.1.2",
-                "package-json-from-dist": "^1.0.0",
-                "path-scurry": "^1.11.1"
-            },
-            "bin": {
-                "glob": "dist/esm/bin.mjs"
-            },
-            "funding": {
-                "url": "https://github.com/sponsors/isaacs"
-            }
-        },
-        "node_modules/rimraf/node_modules/lru-cache": {
-            "version": "10.4.3",
-            "resolved": "https://registry.npmjs.org/lru-cache/-/lru-cache-10.4.3.tgz",
-            "integrity": "sha512-JNAzZcXrCt42VGLuYz0zfAzDfAvJWW6AfYlDBQyDV5DClI2m5sAmK+OIO7s59XfsRsWHp02jAJrRadPRGTt6SQ==",
-            "license": "ISC"
-        },
-        "node_modules/rimraf/node_modules/minimatch": {
-            "version": "9.0.9",
-            "resolved": "https://registry.npmjs.org/minimatch/-/minimatch-9.0.9.tgz",
-            "integrity": "sha512-OBwBN9AL4dqmETlpS2zasx+vTeWclWzkblfZk7KTA5j3jeOONz/tRCnZomUyvNg83wL5Zv9Ss6HMJXAgL8R2Yg==",
-            "license": "ISC",
-            "dependencies": {
-                "brace-expansion": "^2.0.2"
-            },
-            "engines": {
-                "node": ">=16 || 14 >=14.17"
-            },
-            "funding": {
-                "url": "https://github.com/sponsors/isaacs"
-            }
-        },
-        "node_modules/rimraf/node_modules/path-scurry": {
-            "version": "1.11.1",
-            "resolved": "https://registry.npmjs.org/path-scurry/-/path-scurry-1.11.1.tgz",
-            "integrity": "sha512-Xa4Nw17FS9ApQFJ9umLiJS4orGjm7ZzwUrwamcGQuHSzDyth9boKDaycYdDcZDuqYATXw4HFXgaqWTctW/v1HA==",
-            "license": "BlueOak-1.0.0",
-            "dependencies": {
-                "lru-cache": "^10.2.0",
-                "minipass": "^5.0.0 || ^6.0.2 || ^7.0.0"
+                "extend": "^3.0.2"
             },
             "engines": {
-                "node": ">=16 || 14 >=14.18"
-            },
-            "funding": {
-                "url": "https://github.com/sponsors/isaacs"
+                "node": ">=22"
             }
         },
         "node_modules/safe-buffer": {
@@ -1922,9 +1798,9 @@
             "license": "MIT"
         },
         "node_modules/teeny-request": {
-            "version": "10.1.4",
-            "resolved": "https://registry.npmjs.org/teeny-request/-/teeny-request-10.1.4.tgz",
-            "integrity": "sha512-R1Cg4Vu0UULeDfHL/kjABLaTW++9yD/B6n2g48y5dJ04hsEaxcfmAqbNDzNsbqAYJyIpZafjklLG9YxRu9uzOg==",
+            "version": "11.2.0",
+            "resolved": "https://registry.npmjs.org/teeny-request/-/teeny-request-11.2.0.tgz",
+            "integrity": "sha512-glDsg4aE/uyeayHc13Jlh0LJJpzSYwUczwSkV4ePU1gjAts87ERCckoDzeTRa4icrmqZf2pCHufjsQt42y1gfg==",
             "license": "Apache-2.0",
             "dependencies": {
                 "http-proxy-agent": "^7.0.0",
@@ -1933,7 +1809,7 @@
                 "stream-events": "^1.0.5"
             },
             "engines": {
-                "node": ">=18"
+                "node": ">=22"
             }
         },
         "node_modules/tmp": {
@@ -1945,19 +1821,25 @@
                 "node": ">=14.14"
             }
         },
+        "node_modules/tslib": {
+            "version": "2.9.1",
+            "resolved": "https://registry.npmjs.org/tslib/-/tslib-2.9.1.tgz",
+            "integrity": "sha512-a4Ux9VKuIMHsOS7ENbEq6hK2ZGYIT27Rtl0E4eD9KqwxhKiQeMZE/9xb3IdYwWaSOyIBQLExhQgXDTYoiCxnWA==",
+            "license": "0BSD"
+        },
         "node_modules/typeid-js": {
-            "version": "0.3.0",
-            "resolved": "https://registry.npmjs.org/typeid-js/-/typeid-js-0.3.0.tgz",
-            "integrity": "sha512-A1EmvIWG6xwYRfHuYUjPltHqteZ1EiDG+HOmbIYXeHUVztmnGrPIfU9KIK1QC30x59ko0r4JsMlwzsALCyiB3Q==",
+            "version": "0.7.0",
+            "resolved": "https://registry.npmjs.org/typeid-js/-/typeid-js-0.7.0.tgz",
+            "integrity": "sha512-eNkOAh7Z7SIGwgdg2BM5n79QhJqHMNMm6kWYJAsIf3OqBLDEO5UeNLknBXh9+U6zel1zC5z2l0cwCswIy+GWyw==",
             "license": "Apache-2.0",
             "dependencies": {
-                "uuidv7": "^0.4.4"
+                "uuidv7": "^0.6.2"
             }
         },
         "node_modules/undici-types": {
-            "version": "8.9.0",
-            "resolved": "https://registry.npmjs.org/undici-types/-/undici-types-8.9.0.tgz",
-            "integrity": "sha512-KTDyRTYX8sWmKXAikPHHSyc63CRPETMctyjKFupcC6OBLXT3xsN0e9aF7m+mIXutFWpUXuedtowG7iLOzp0kQg==",
+            "version": "7.24.6",
+            "resolved": "https://registry.npmjs.org/undici-types/-/undici-types-7.24.6.tgz",
+            "integrity": "sha512-WRNW+sJgj5OBN4/0JpHFqtqzhpbnV0GuB+OozA9gCL7a993SmU+1JBZCzLNxYsbMfIeDL+lTsphD5jN5N+n0zg==",
             "license": "MIT"
         },
         "node_modules/universalify": {
@@ -1985,9 +1867,9 @@
             "license": "MIT"
         },
         "node_modules/uuidv7": {
-            "version": "0.4.4",
-            "resolved": "https://registry.npmjs.org/uuidv7/-/uuidv7-0.4.4.tgz",
-            "integrity": "sha512-jjRGChg03uGp9f6wQYSO8qXkweJwRbA5WRuEQE8xLIiehIzIIi23qZSzsyvZPCPoFqkeLtZuz7Plt1LGukAInA==",
+            "version": "0.6.3",
+            "resolved": "https://registry.npmjs.org/uuidv7/-/uuidv7-0.6.3.tgz",
+            "integrity": "sha512-zV3eW2NlXTsun/aJ7AixxZjH/byQcH/r3J99MI0dDEkU2cJIBJxhEWUHDTpOaLPRNhebPZoeHuykYREkI9HafA==",
             "license": "Apache-2.0",
             "bin": {
                 "uuidv7": "cli.js"
diff --git a/pkgs/by-name/da/dataform/package.nix b/pkgs/by-name/da/dataform/package.nix
index 832a9bca198c..5cb0fb85171e 100644
--- a/pkgs/by-name/da/dataform/package.nix
+++ b/pkgs/by-name/da/dataform/package.nix
@@ -13,7 +13,7 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "dataform";
-  version = "3.1.8";
+  version = "3.2.1";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -22,7 +22,7 @@ buildNpmPackage (finalAttrs: {
 
   src = fetchurl {
     url = "https://registry.npmjs.org/@dataform/cli/-/cli-${finalAttrs.version}.tgz";
-    hash = "sha256-8jE6IDflPNWHYlbEX10JmtpQ5AaDBxglndOET3DhyQg=";
+    hash = "sha256-loVeETw4U6WkDWgf/w8pPTdnrxI9YNpz/l8uHi8JsY0=";
   };
 
   # Inject the locally committed lockfile into the extracted source
@@ -30,7 +30,7 @@ buildNpmPackage (finalAttrs: {
     cp ${./package-lock.json} package-lock.json
   '';
 
-  npmDepsHash = "sha256-BBp/z/8p7cSn6V1HEMqrjKFaTlBY4rKk/BFbFY8md54=";
+  npmDepsHash = "sha256-hasxbdJ01Uoz+sTE5b/lY9I3OhZqDPBbBjgWlyRCfew=";
 
   dontNpmBuild = true;
 
