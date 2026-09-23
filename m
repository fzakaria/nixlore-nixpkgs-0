From: "Sarun Intaralawan" <sarunint@sarunint.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rstudio: 2026.04.0+526 -> 2026.09.0+174
Date: Wed, 23 Sep 2026 13:18:24 +0000
Message-ID: <566191.patch.7c5db7d00484@nixpkgs.nixlore.dev>
In-Reply-To: <566191@nixpkgs.nixlore.dev>
References: <566191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566191/commits/7c5db7d00484b0c62b69db420d120f6637311cf2
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit fa5c1aa8e346850dc33d16db9d7746fbeb8af752)
---
 pkgs/by-name/rs/rstudio/bump-yauzl.patch      |  73 ---
 .../rs/rstudio/dont-yarn-install.patch        |  10 +-
 pkgs/by-name/rs/rstudio/electron-41.patch     | 525 ------------------
 pkgs/by-name/rs/rstudio/fix-darwin.patch      |  65 ++-
 pkgs/by-name/rs/rstudio/package.nix           |  49 +-
 5 files changed, 65 insertions(+), 657 deletions(-)
 delete mode 100644 pkgs/by-name/rs/rstudio/bump-yauzl.patch
 delete mode 100644 pkgs/by-name/rs/rstudio/electron-41.patch

diff --git a/pkgs/by-name/rs/rstudio/bump-yauzl.patch b/pkgs/by-name/rs/rstudio/bump-yauzl.patch
deleted file mode 100644
index 26a7e6a775a0..000000000000
--- a/pkgs/by-name/rs/rstudio/bump-yauzl.patch
+++ /dev/null
@@ -1,73 +0,0 @@
-diff --git a/src/node/desktop/package-lock.json b/src/node/desktop/package-lock.json
-index c78746a..93d15e5 100644
---- a/src/node/desktop/package-lock.json
-+++ b/src/node/desktop/package-lock.json
-@@ -4372,16 +4372,6 @@
-         "ieee754": "^1.2.1"
-       }
-     },
--    "node_modules/buffer-crc32": {
--      "version": "0.2.13",
--      "resolved": "https://registry.npmjs.org/buffer-crc32/-/buffer-crc32-0.2.13.tgz",
--      "integrity": "sha512-VO9Ht/+p3SN7SKWqcrgEzjGbRSJYTx+Q1pTQC0wrWqHx0vpJraQ6GtHx8tvcg1rlK1byhU5gccxgOgj7B0TDkQ==",
--      "dev": true,
--      "license": "MIT",
--      "engines": {
--        "node": "*"
--      }
--    },
-     "node_modules/buffer-from": {
-       "version": "1.1.2",
-       "resolved": "https://registry.npmjs.org/buffer-from/-/buffer-from-1.1.2.tgz",
-@@ -6777,16 +6767,6 @@
-         "node": ">=0.8.0"
-       }
-     },
--    "node_modules/fd-slicer": {
--      "version": "1.1.0",
--      "resolved": "https://registry.npmjs.org/fd-slicer/-/fd-slicer-1.1.0.tgz",
--      "integrity": "sha512-cE1qsB/VwyQozZ+q1dGxR8LBYNZeofhEdUNGSMbQD3Gw2lAzX9Zb3uIU6Ebc/Fmyjo9AWWfnn0AUCHqtevs/8g==",
--      "dev": true,
--      "license": "MIT",
--      "dependencies": {
--        "pend": "~1.2.0"
--      }
--    },
-     "node_modules/fecha": {
-       "version": "4.2.3",
-       "resolved": "https://registry.npmjs.org/fecha/-/fecha-4.2.3.tgz",
-@@ -14054,14 +14034,16 @@
-       }
-     },
-     "node_modules/yauzl": {
--      "version": "2.10.0",
--      "resolved": "https://registry.npmjs.org/yauzl/-/yauzl-2.10.0.tgz",
--      "integrity": "sha512-p4a9I6X6nu6IhoGmBqAcbJy1mlC4j27vEPZX9F4L4/vZT3Lyq1VkFHw/V/PUcB9Buo+DG3iHkT0x3Qya58zc3g==",
-+      "version": "3.4.0",
-+      "resolved": "https://registry.npmjs.org/yauzl/-/yauzl-3.4.0.tgz",
-+      "integrity": "sha512-jIH9yLR9wqr0wOS0TpBvo/g/2UgZH5qePVbjgRliiF0BYvOZyaBknKsF+x9Iht0O6sqgnB93rCICdOZFecJuDw==",
-       "dev": true,
-       "license": "MIT",
-       "dependencies": {
--        "buffer-crc32": "~0.2.3",
--        "fd-slicer": "~1.1.0"
-+        "pend": "~1.2.0"
-+      },
-+      "engines": {
-+        "node": ">=12"
-       }
-     },
-     "node_modules/yn": {
-diff --git a/src/node/desktop/package.json b/src/node/desktop/package.json
-index 613361f..c18514f 100644
---- a/src/node/desktop/package.json
-+++ b/src/node/desktop/package.json
-@@ -85,5 +85,8 @@
-     "vue": "3.5.29",
-     "winston": "3.19.0",
-     "winston-syslog": "2.7.1"
-+  },
-+  "overrides": {
-+    "yauzl": "^3.3.1"
-   }
- }
diff --git a/pkgs/by-name/rs/rstudio/dont-yarn-install.patch b/pkgs/by-name/rs/rstudio/dont-yarn-install.patch
index bbb98b414e40..19b6d6e1c312 100644
--- a/pkgs/by-name/rs/rstudio/dont-yarn-install.patch
+++ b/pkgs/by-name/rs/rstudio/dont-yarn-install.patch
@@ -1,8 +1,8 @@
 diff --git a/src/gwt/build.xml b/src/gwt/build.xml
-index abf850ee3d..3e3d5fea57 100644
+index 71c1a56edf..244f1aec9b 100644
 --- a/src/gwt/build.xml
 +++ b/src/gwt/build.xml
-@@ -267,13 +267,6 @@
+@@ -306,13 +306,6 @@
        <echo message="panmirror minify: ${panmirror.minify}"/>
  
        <mkdir dir="${panmirror.build.dir}"/>
@@ -13,6 +13,6 @@ index abf850ee3d..3e3d5fea57 100644
 -            <arg value="240000"/>
 -         </exec>
 -      </retry>
-       <exec executable="${yarn.bin}" dir="${panmirror.dir}" resolveexecutable="true" failonerror="true">
-          <arg value="build"/>
-          <arg value="--minify"/>
+       <!-- vite needs more than node's default heap (~2GB on CI runners) to
+            render the panmirror bundle + sourcemap since pinyin 4.x added
+            several MB of dictionary data (quarto-dev/quarto#1057). preserve
diff --git a/pkgs/by-name/rs/rstudio/electron-41.patch b/pkgs/by-name/rs/rstudio/electron-41.patch
deleted file mode 100644
index 76c951b7f2fa..000000000000
--- a/pkgs/by-name/rs/rstudio/electron-41.patch
+++ /dev/null
@@ -1,525 +0,0 @@
-diff --git a/src/node/desktop/package-lock.json b/src/node/desktop/package-lock.json
-index c78746a..4186648 100644
---- a/src/node/desktop/package-lock.json
-+++ b/src/node/desktop/package-lock.json
-@@ -10,7 +10,7 @@
-       "hasInstallScript": true,
-       "license": "AGPL-3.0-only",
-       "dependencies": {
--        "@electron/fuses": "2.0.0",
-+        "@electron/fuses": "2.1.1",
-         "@vueuse/core": "13.6.0",
-         "crc": "4.3.2",
-         "electron-store": "11.0.2",
-@@ -30,7 +30,7 @@
-       "devDependencies": {
-         "@electron-forge/cli": "7.11.1",
-         "@electron-forge/plugin-webpack": "7.11.1",
--        "@electron/packager": "19.0.5",
-+        "@electron/packager": "20.0.0",
-         "@eslint/eslintrc": "3.3.4",
-         "@eslint/js": "10.0.1",
-         "@types/chai": "5.2.3",
-@@ -48,7 +48,7 @@
-         "chai": "6.2.2",
-         "copy-webpack-plugin": "14.0.0",
-         "css-loader": "7.1.4",
--        "electron": "39.8.7",
-+        "electron": "41.3.0",
-         "electron-mocha": "13.1.0",
-         "eslint": "10.0.0",
-         "fork-ts-checker-webpack-plugin": "9.1.0",
-@@ -57,7 +57,7 @@
-         "json-schema-to-typescript": "15.0.4",
-         "lint-staged": "16.2.7",
-         "mocha": "11.7.5",
--        "nan": "2.25.0",
-+        "nan": "2.26.2",
-         "node-loader": "2.1.0",
-         "prettier": "3.8.1",
-         "process": "0.11.10",
-@@ -1220,9 +1220,9 @@
-       }
-     },
-     "node_modules/@electron/fuses": {
--      "version": "2.0.0",
--      "resolved": "https://registry.npmjs.org/@electron/fuses/-/fuses-2.0.0.tgz",
--      "integrity": "sha512-lyb1zK3YHeWUjaz7yiK0GnxSPduwASKMyiDbCtbn3spP6EEt+UWtktggWehG0icFrXAk3GwvcJ4nCrJO0N9IhQ==",
-+      "version": "2.1.1",
-+      "resolved": "https://registry.npmjs.org/@electron/fuses/-/fuses-2.1.1.tgz",
-+      "integrity": "sha512-38ho27/mtUV/LpsZ1LCDJUomKBBSUZDk/qBH4FNNtoN5fmnkmWDcIp5pm1Kv3InqhRjKZKs7Jzx+wWZNMArHrA==",
-       "license": "MIT",
-       "bin": {
-         "electron-fuses": "dist/bin.js"
-@@ -1409,14 +1409,14 @@
-       }
-     },
-     "node_modules/@electron/packager": {
--      "version": "19.0.5",
--      "resolved": "https://registry.npmjs.org/@electron/packager/-/packager-19.0.5.tgz",
--      "integrity": "sha512-HSWJp5ZTYkavzoLViPBK8sUaINrHbhHMueMrYpQea5DkzOplxYCgAKmy+FKsBk7WUm6iYZZ0gJe8f8nIEScqJQ==",
-+      "version": "20.0.0",
-+      "resolved": "https://registry.npmjs.org/@electron/packager/-/packager-20.0.0.tgz",
-+      "integrity": "sha512-kl4c4LcsrQflg0wAi3mqpmmZFRdTYoZFLZPBP9YeEIvWwQR1NmkZphwT7558UeLOdhr6Ac5l83r8W69KaJBedg==",
-       "dev": true,
-       "license": "BSD-2-Clause",
-       "dependencies": {
-         "@electron/asar": "^4.0.1",
--        "@electron/get": "^4.0.2",
-+        "@electron/get": "^5.0.0",
-         "@electron/notarize": "^3.1.0",
-         "@electron/osx-sign": "^2.2.0",
-         "@electron/universal": "^3.0.1",
-@@ -1426,13 +1426,11 @@
-         "extract-zip": "^2.0.1",
-         "filenamify": "^6.0.0",
-         "galactus": "^2.0.2",
--        "get-package-info": "^1.0.0",
-         "graceful-fs": "^4.2.11",
-         "junk": "^4.0.1",
-         "parse-author": "^2.0.0",
-         "plist": "^3.1.0",
-         "resedit": "^2.0.3",
--        "resolve": "^1.22.10",
-         "semver": "^7.7.2",
-         "yargs-parser": "^22.0.0"
-       },
-@@ -1447,15 +1445,14 @@
-       }
-     },
-     "node_modules/@electron/packager/node_modules/@electron/get": {
--      "version": "4.0.2",
--      "resolved": "https://registry.npmjs.org/@electron/get/-/get-4.0.2.tgz",
--      "integrity": "sha512-n9fRt/nzzOOZdDtTP3kT6GVdo0ro9FgMKCoS520kQMIiKBhpGmPny6yK/lER3tOCKr+wLYW1O25D9oI6ZinwCA==",
-+      "version": "5.0.0",
-+      "resolved": "https://registry.npmjs.org/@electron/get/-/get-5.0.0.tgz",
-+      "integrity": "sha512-pjoBpru1KdEtcExBnuHAP1cAc/5faoedw0hzJkL3o4/IJp7HNF1+fbrdxT3gMYRX2oJfvnA/WXeCTVQpYYxyJA==",
-       "dev": true,
-       "license": "MIT",
-       "dependencies": {
-         "debug": "^4.1.1",
-         "env-paths": "^3.0.0",
--        "got": "^14.4.5",
-         "graceful-fs": "^4.2.11",
-         "progress": "^2.0.3",
-         "semver": "^7.6.3",
-@@ -1465,65 +1462,7 @@
-         "node": ">=22.12.0"
-       },
-       "optionalDependencies": {
--        "global-agent": "^3.0.0"
--      }
--    },
--    "node_modules/@electron/packager/node_modules/@sindresorhus/is": {
--      "version": "7.2.0",
--      "resolved": "https://registry.npmjs.org/@sindresorhus/is/-/is-7.2.0.tgz",
--      "integrity": "sha512-P1Cz1dWaFfR4IR+U13mqqiGsLFf1KbayybWwdd2vfctdV6hDpUkgCY0nKOLLTMSoRd/jJNjtbqzf13K8DCCXQw==",
--      "dev": true,
--      "license": "MIT",
--      "engines": {
--        "node": ">=18"
--      },
--      "funding": {
--        "url": "https://github.com/sindresorhus/is?sponsor=1"
--      }
--    },
--    "node_modules/@electron/packager/node_modules/cacheable-lookup": {
--      "version": "7.0.0",
--      "resolved": "https://registry.npmjs.org/cacheable-lookup/-/cacheable-lookup-7.0.0.tgz",
--      "integrity": "sha512-+qJyx4xiKra8mZrcwhjMRMUhD5NR1R8esPkzIYxX96JiecFoxAXFuz/GpR3+ev4PE1WamHip78wV0vcmPQtp8w==",
--      "dev": true,
--      "license": "MIT",
--      "engines": {
--        "node": ">=14.16"
--      }
--    },
--    "node_modules/@electron/packager/node_modules/cacheable-request": {
--      "version": "13.0.18",
--      "resolved": "https://registry.npmjs.org/cacheable-request/-/cacheable-request-13.0.18.tgz",
--      "integrity": "sha512-rFWadDRKJs3s2eYdXlGggnBZKG7MTblkFBB0YllFds+UYnfogDp2wcR6JN97FhRkHTvq59n2vhNoHNZn29dh/Q==",
--      "dev": true,
--      "license": "MIT",
--      "dependencies": {
--        "@types/http-cache-semantics": "^4.0.4",
--        "get-stream": "^9.0.1",
--        "http-cache-semantics": "^4.2.0",
--        "keyv": "^5.5.5",
--        "mimic-response": "^4.0.0",
--        "normalize-url": "^8.1.1",
--        "responselike": "^4.0.2"
--      },
--      "engines": {
--        "node": ">=18"
--      }
--    },
--    "node_modules/@electron/packager/node_modules/decompress-response": {
--      "version": "10.0.0",
--      "resolved": "https://registry.npmjs.org/decompress-response/-/decompress-response-10.0.0.tgz",
--      "integrity": "sha512-oj7KWToJuuxlPr7VV0vabvxEIiqNMo+q0NueIiL3XhtwC6FVOX7Hr1c0C4eD0bmf7Zr+S/dSf2xvkH3Ad6sU3Q==",
--      "dev": true,
--      "license": "MIT",
--      "dependencies": {
--        "mimic-response": "^4.0.0"
--      },
--      "engines": {
--        "node": ">=20"
--      },
--      "funding": {
--        "url": "https://github.com/sponsors/sindresorhus"
-+        "undici": "^7.24.4"
-       }
-     },
-     "node_modules/@electron/packager/node_modules/env-paths": {
-@@ -1568,165 +1507,6 @@
-         "url": "https://github.com/sponsors/sindresorhus"
-       }
-     },
--    "node_modules/@electron/packager/node_modules/get-stream": {
--      "version": "9.0.1",
--      "resolved": "https://registry.npmjs.org/get-stream/-/get-stream-9.0.1.tgz",
--      "integrity": "sha512-kVCxPF3vQM/N0B1PmoqVUqgHP+EeVjmZSQn+1oCRPxd2P21P2F19lIgbR3HBosbB1PUhOAoctJnfEn2GbN2eZA==",
--      "dev": true,
--      "license": "MIT",
--      "dependencies": {
--        "@sec-ant/readable-stream": "^0.4.1",
--        "is-stream": "^4.0.1"
--      },
--      "engines": {
--        "node": ">=18"
--      },
--      "funding": {
--        "url": "https://github.com/sponsors/sindresorhus"
--      }
--    },
--    "node_modules/@electron/packager/node_modules/got": {
--      "version": "14.6.6",
--      "resolved": "https://registry.npmjs.org/got/-/got-14.6.6.tgz",
--      "integrity": "sha512-QLV1qeYSo5l13mQzWgP/y0LbMr5Plr5fJilgAIwgnwseproEbtNym8xpLsDzeZ6MWXgNE6kdWGBjdh3zT/Qerg==",
--      "dev": true,
--      "license": "MIT",
--      "dependencies": {
--        "@sindresorhus/is": "^7.0.1",
--        "byte-counter": "^0.1.0",
--        "cacheable-lookup": "^7.0.0",
--        "cacheable-request": "^13.0.12",
--        "decompress-response": "^10.0.0",
--        "form-data-encoder": "^4.0.2",
--        "http2-wrapper": "^2.2.1",
--        "keyv": "^5.5.3",
--        "lowercase-keys": "^3.0.0",
--        "p-cancelable": "^4.0.1",
--        "responselike": "^4.0.2",
--        "type-fest": "^4.26.1"
--      },
--      "engines": {
--        "node": ">=20"
--      },
--      "funding": {
--        "url": "https://github.com/sindresorhus/got?sponsor=1"
--      }
--    },
--    "node_modules/@electron/packager/node_modules/http2-wrapper": {
--      "version": "2.2.1",
--      "resolved": "https://registry.npmjs.org/http2-wrapper/-/http2-wrapper-2.2.1.tgz",
--      "integrity": "sha512-V5nVw1PAOgfI3Lmeaj2Exmeg7fenjhRUgz1lPSezy1CuhPYbgQtbQj4jZfEAEMlaL+vupsvhjqCyjzob0yxsmQ==",
--      "dev": true,
--      "license": "MIT",
--      "dependencies": {
--        "quick-lru": "^5.1.1",
--        "resolve-alpn": "^1.2.0"
--      },
--      "engines": {
--        "node": ">=10.19.0"
--      }
--    },
--    "node_modules/@electron/packager/node_modules/is-stream": {
--      "version": "4.0.1",
--      "resolved": "https://registry.npmjs.org/is-stream/-/is-stream-4.0.1.tgz",
--      "integrity": "sha512-Dnz92NInDqYckGEUJv689RbRiTSEHCQ7wOVeALbkOz999YpqT46yMRIGtSNl2iCL1waAZSx40+h59NV/EwzV/A==",
--      "dev": true,
--      "license": "MIT",
--      "engines": {
--        "node": ">=18"
--      },
--      "funding": {
--        "url": "https://github.com/sponsors/sindresorhus"
--      }
--    },
--    "node_modules/@electron/packager/node_modules/keyv": {
--      "version": "5.6.0",
--      "resolved": "https://registry.npmjs.org/keyv/-/keyv-5.6.0.tgz",
--      "integrity": "sha512-CYDD3SOtsHtyXeEORYRx2qBtpDJFjRTGXUtmNEMGyzYOKj1TE3tycdlho7kA1Ufx9OYWZzg52QFBGALTirzDSw==",
--      "dev": true,
--      "license": "MIT",
--      "dependencies": {
--        "@keyv/serialize": "^1.1.1"
--      }
--    },
--    "node_modules/@electron/packager/node_modules/lowercase-keys": {
--      "version": "3.0.0",
--      "resolved": "https://registry.npmjs.org/lowercase-keys/-/lowercase-keys-3.0.0.tgz",
--      "integrity": "sha512-ozCC6gdQ+glXOQsveKD0YsDy8DSQFjDTz4zyzEHNV5+JP5D62LmfDZ6o1cycFx9ouG940M5dE8C8CTewdj2YWQ==",
--      "dev": true,
--      "license": "MIT",
--      "engines": {
--        "node": "^12.20.0 || ^14.13.1 || >=16.0.0"
--      },
--      "funding": {
--        "url": "https://github.com/sponsors/sindresorhus"
--      }
--    },
--    "node_modules/@electron/packager/node_modules/mimic-response": {
--      "version": "4.0.0",
--      "resolved": "https://registry.npmjs.org/mimic-response/-/mimic-response-4.0.0.tgz",
--      "integrity": "sha512-e5ISH9xMYU0DzrT+jl8q2ze9D6eWBto+I8CNpe+VI+K2J/F/k3PdkdTdz4wvGVH4NTpo+NRYTVIuMQEMMcsLqg==",
--      "dev": true,
--      "license": "MIT",
--      "engines": {
--        "node": "^12.20.0 || ^14.13.1 || >=16.0.0"
--      },
--      "funding": {
--        "url": "https://github.com/sponsors/sindresorhus"
--      }
--    },
--    "node_modules/@electron/packager/node_modules/normalize-url": {
--      "version": "8.1.1",
--      "resolved": "https://registry.npmjs.org/normalize-url/-/normalize-url-8.1.1.tgz",
--      "integrity": "sha512-JYc0DPlpGWB40kH5g07gGTrYuMqV653k3uBKY6uITPWds3M0ov3GaWGp9lbE3Bzngx8+XkfzgvASb9vk9JDFXQ==",
--      "dev": true,
--      "license": "MIT",
--      "engines": {
--        "node": ">=14.16"
--      },
--      "funding": {
--        "url": "https://github.com/sponsors/sindresorhus"
--      }
--    },
--    "node_modules/@electron/packager/node_modules/p-cancelable": {
--      "version": "4.0.1",
--      "resolved": "https://registry.npmjs.org/p-cancelable/-/p-cancelable-4.0.1.tgz",
--      "integrity": "sha512-wBowNApzd45EIKdO1LaU+LrMBwAcjfPaYtVzV3lmfM3gf8Z4CHZsiIqlM8TZZ8okYvh5A1cP6gTfCRQtwUpaUg==",
--      "dev": true,
--      "license": "MIT",
--      "engines": {
--        "node": ">=14.16"
--      }
--    },
--    "node_modules/@electron/packager/node_modules/responselike": {
--      "version": "4.0.2",
--      "resolved": "https://registry.npmjs.org/responselike/-/responselike-4.0.2.tgz",
--      "integrity": "sha512-cGk8IbWEAnaCpdAt1BHzJ3Ahz5ewDJa0KseTsE3qIRMJ3C698W8psM7byCeWVpd/Ha7FUYzuRVzXoKoM6nRUbA==",
--      "dev": true,
--      "license": "MIT",
--      "dependencies": {
--        "lowercase-keys": "^3.0.0"
--      },
--      "engines": {
--        "node": ">=20"
--      },
--      "funding": {
--        "url": "https://github.com/sponsors/sindresorhus"
--      }
--    },
--    "node_modules/@electron/packager/node_modules/type-fest": {
--      "version": "4.41.0",
--      "resolved": "https://registry.npmjs.org/type-fest/-/type-fest-4.41.0.tgz",
--      "integrity": "sha512-TeTSQ6H5YHvpqVwBRcnLDCBnDOHWYu7IvGbHT6N8AOymcr9PJGjc1GTtiWZTYg0NCgYwvnYWEkVChQAr9bjfwA==",
--      "dev": true,
--      "license": "(MIT OR CC0-1.0)",
--      "engines": {
--        "node": ">=16"
--      },
--      "funding": {
--        "url": "https://github.com/sponsors/sindresorhus"
--      }
--    },
-     "node_modules/@electron/rebuild": {
-       "version": "3.7.2",
-       "resolved": "https://registry.npmjs.org/@electron/rebuild/-/rebuild-3.7.2.tgz",
-@@ -2384,13 +2164,6 @@
-       "dev": true,
-       "license": "MIT"
-     },
--    "node_modules/@keyv/serialize": {
--      "version": "1.1.1",
--      "resolved": "https://registry.npmjs.org/@keyv/serialize/-/serialize-1.1.1.tgz",
--      "integrity": "sha512-dXn3FZhPv0US+7dtJsIi2R+c7qWYiReoEh5zUntWCf4oSpMNib8FDhSoed6m3QyZdx5hK7iLFkYk3rNxwt8vTA==",
--      "dev": true,
--      "license": "MIT"
--    },
-     "node_modules/@leichtgewicht/ip-codec": {
-       "version": "2.0.5",
-       "resolved": "https://registry.npmjs.org/@leichtgewicht/ip-codec/-/ip-codec-2.0.5.tgz",
-@@ -2606,13 +2379,6 @@
-         "node": ">=14"
-       }
-     },
--    "node_modules/@sec-ant/readable-stream": {
--      "version": "0.4.1",
--      "resolved": "https://registry.npmjs.org/@sec-ant/readable-stream/-/readable-stream-0.4.1.tgz",
--      "integrity": "sha512-831qok9r2t8AlxLko40y2ebgSDhenenCatLVeW/uBtnHPyhHOvG0C7TvfgecV+wHzIm5KUICgzmVpWS+IMEAeg==",
--      "dev": true,
--      "license": "MIT"
--    },
-     "node_modules/@sindresorhus/is": {
-       "version": "4.6.0",
-       "resolved": "https://registry.npmjs.org/@sindresorhus/is/-/is-4.6.0.tgz",
-@@ -4389,19 +4155,6 @@
-       "dev": true,
-       "license": "MIT"
-     },
--    "node_modules/byte-counter": {
--      "version": "0.1.0",
--      "resolved": "https://registry.npmjs.org/byte-counter/-/byte-counter-0.1.0.tgz",
--      "integrity": "sha512-jheRLVMeUKrDBjVw2O5+k4EvR4t9wtxHL+bo/LxfkxsVeuGMy3a5SEGgXdAFA4FSzTrU8rQXQIrsZ3oBq5a0pQ==",
--      "dev": true,
--      "license": "MIT",
--      "engines": {
--        "node": ">=20"
--      },
--      "funding": {
--        "url": "https://github.com/sponsors/sindresorhus"
--      }
--    },
-     "node_modules/bytes": {
-       "version": "3.1.2",
-       "resolved": "https://registry.npmjs.org/bytes/-/bytes-3.1.2.tgz",
-@@ -5797,15 +5550,15 @@
-       "license": "MIT"
-     },
-     "node_modules/electron": {
--      "version": "39.8.7",
--      "resolved": "https://registry.npmjs.org/electron/-/electron-39.8.7.tgz",
--      "integrity": "sha512-B3TmzbUEeIvrhJ0QcoFp8/tgnVA3vsm0wkdYWzC22hsk9zTVqkzyrrz40cjd0nMTTIrGWxxfDO2tdQTCMe9Bjw==",
-+      "version": "41.3.0",
-+      "resolved": "https://registry.npmjs.org/electron/-/electron-41.3.0.tgz",
-+      "integrity": "sha512-2Q5aeocmFdeheZGDUTrAvSR3t+n0c3d104AJWWEnt7syJU0tE4VdibMYaPtQ47QuXSoUf0/xSsfUUvu/uSXIfg==",
-       "dev": true,
-       "hasInstallScript": true,
-       "license": "MIT",
-       "dependencies": {
-         "@electron/get": "^2.0.0",
--        "@types/node": "^22.7.7",
-+        "@types/node": "^24.9.0",
-         "extract-zip": "^2.0.1"
-       },
-       "bin": {
-@@ -5932,13 +5685,13 @@
-       }
-     },
-     "node_modules/electron/node_modules/@types/node": {
--      "version": "22.19.11",
--      "resolved": "https://registry.npmjs.org/@types/node/-/node-22.19.11.tgz",
--      "integrity": "sha512-BH7YwL6rA93ReqeQS1c4bsPpcfOmJasG+Fkr6Y59q83f9M1WcBRHR2vM+P9eOisYRcN3ujQoiZY8uk5W+1WL8w==",
-+      "version": "24.12.4",
-+      "resolved": "https://registry.npmjs.org/@types/node/-/node-24.12.4.tgz",
-+      "integrity": "sha512-GUUEShf+PBCGW2KaXwcIt3Yk+e3pkKwWKb9GSyM9WQVE+ep2jzmHdGsHzu4wgcZy5fN9FBdVzjpBQsYlpfpgLA==",
-       "dev": true,
-       "license": "MIT",
-       "dependencies": {
--        "undici-types": "~6.21.0"
-+        "undici-types": "~7.16.0"
-       }
-     },
-     "node_modules/electron/node_modules/fs-extra": {
-@@ -5977,9 +5730,9 @@
-       }
-     },
-     "node_modules/electron/node_modules/undici-types": {
--      "version": "6.21.0",
--      "resolved": "https://registry.npmjs.org/undici-types/-/undici-types-6.21.0.tgz",
--      "integrity": "sha512-iwDZqg0QAGrg9Rav5H4n0M64c3mkR59cJ6wQp+7C4nI0gsmExaedaYLNO44eT4AtBBwjbTiGPMlt2Md0T9H9JQ==",
-+      "version": "7.16.0",
-+      "resolved": "https://registry.npmjs.org/undici-types/-/undici-types-7.16.0.tgz",
-+      "integrity": "sha512-Zz+aZWSj8LE6zoxD+xrjh4VfkIG8Ya6LvYkZqtUQGJPZjYl53ypCaUwWqo7eI0x66KBGeRo+mlBEkMSeSZ38Nw==",
-       "dev": true,
-       "license": "MIT"
-     },
-@@ -7073,16 +6826,6 @@
-         "url": "https://opencollective.com/webpack"
-       }
-     },
--    "node_modules/form-data-encoder": {
--      "version": "4.1.0",
--      "resolved": "https://registry.npmjs.org/form-data-encoder/-/form-data-encoder-4.1.0.tgz",
--      "integrity": "sha512-G6NsmEW15s0Uw9XnCg+33H3ViYRyiM0hMrMhhqQOR8NFc5GhYrI+6I3u7OTw7b91J2g8rtvMBZJDbcGb2YUniw==",
--      "dev": true,
--      "license": "MIT",
--      "engines": {
--        "node": ">= 18"
--      }
--    },
-     "node_modules/forwarded": {
-       "version": "0.2.0",
-       "resolved": "https://registry.npmjs.org/forwarded/-/forwarded-0.2.0.tgz",
-@@ -9948,9 +9691,9 @@
-       }
-     },
-     "node_modules/nan": {
--      "version": "2.25.0",
--      "resolved": "https://registry.npmjs.org/nan/-/nan-2.25.0.tgz",
--      "integrity": "sha512-0M90Ag7Xn5KMLLZ7zliPWP3rT90P6PN+IzVFS0VqmnPktBk3700xUVv8Ikm9EUaUE5SDWdp/BIxdENzVznpm1g==",
-+      "version": "2.26.2",
-+      "resolved": "https://registry.npmjs.org/nan/-/nan-2.26.2.tgz",
-+      "integrity": "sha512-0tTvBTYkt3tdGw22nrAy50x7gpbGCCFH3AFcyS5WiUu7Eu4vWlri1woE6qHBSfy11vksDqkiwjOnlR7WV8G1Hw==",
-       "devOptional": true,
-       "license": "MIT"
-     },
-@@ -13055,6 +12798,17 @@
-         "url": "https://github.com/sponsors/sindresorhus"
-       }
-     },
-+    "node_modules/undici": {
-+      "version": "7.25.0",
-+      "resolved": "https://registry.npmjs.org/undici/-/undici-7.25.0.tgz",
-+      "integrity": "sha512-xXnp4kTyor2Zq+J1FfPI6Eq3ew5h6Vl0F/8d9XU5zZQf1tX9s2Su1/3PiMmUANFULpmksxkClamIZcaUqryHsQ==",
-+      "dev": true,
-+      "license": "MIT",
-+      "optional": true,
-+      "engines": {
-+        "node": ">=20.18.1"
-+      }
-+    },
-     "node_modules/undici-types": {
-       "version": "7.18.2",
-       "resolved": "https://registry.npmjs.org/undici-types/-/undici-types-7.18.2.tgz",
-diff --git a/src/node/desktop/package.json b/src/node/desktop/package.json
-index 613361f..b75506a 100644
---- a/src/node/desktop/package.json
-+++ b/src/node/desktop/package.json
-@@ -29,7 +29,7 @@
-   "devDependencies": {
-     "@electron-forge/cli": "7.11.1",
-     "@electron-forge/plugin-webpack": "7.11.1",
--    "@electron/packager": "19.0.5",
-+    "@electron/packager": "20.0.0",
-     "@eslint/eslintrc": "3.3.4",
-     "@eslint/js": "10.0.1",
-     "@types/chai": "5.2.3",
-@@ -47,7 +47,7 @@
-     "chai": "6.2.2",
-     "copy-webpack-plugin": "14.0.0",
-     "css-loader": "7.1.4",
--    "electron": "39.8.7",
-+    "electron": "41.3.0",
-     "electron-mocha": "13.1.0",
-     "eslint": "10.0.0",
-     "fork-ts-checker-webpack-plugin": "9.1.0",
-@@ -56,7 +56,7 @@
-     "json-schema-to-typescript": "15.0.4",
-     "lint-staged": "16.2.7",
-     "mocha": "11.7.5",
--    "nan": "2.25.0",
-+    "nan": "2.26.2",
-     "node-loader": "2.1.0",
-     "prettier": "3.8.1",
-     "process": "0.11.10",
-@@ -69,7 +69,7 @@
-     "webpack": "5.105.4"
-   },
-   "dependencies": {
--    "@electron/fuses": "2.0.0",
-+    "@electron/fuses": "2.1.1",
-     "@vueuse/core": "13.6.0",
-     "crc": "4.3.2",
-     "electron-store": "11.0.2",
diff --git a/pkgs/by-name/rs/rstudio/fix-darwin.patch b/pkgs/by-name/rs/rstudio/fix-darwin.patch
index 0d940d4044f7..511b1d83d0f1 100644
--- a/pkgs/by-name/rs/rstudio/fix-darwin.patch
+++ b/pkgs/by-name/rs/rstudio/fix-darwin.patch
@@ -1,8 +1,8 @@
 diff --git a/cmake/globals.cmake b/cmake/globals.cmake
-index 3601ee4..5090f32 100644
+index 9c0a29a7b0..ef90865461 100644
 --- a/cmake/globals.cmake
 +++ b/cmake/globals.cmake
-@@ -340,6 +340,7 @@ if (APPLE)
+@@ -504,6 +504,7 @@ if (APPLE)
        set(RSTUDIO_INSTALL_SUPPORTING RStudio.app/Contents/Resources/app)
        # handles Quarto share when not stored alongside bin
        set(RSTUDIO_INSTALL_RESOURCES RStudio.app/Contents/Resources)
@@ -10,7 +10,7 @@ index 3601ee4..5090f32 100644
     else()
        set(RSTUDIO_INSTALL_BIN        RStudio.app/Contents/MacOS)
        set(RSTUDIO_INSTALL_SUPPORTING RStudio.app/Contents/Resources)
-@@ -470,44 +471,6 @@ macro(add_stripped_executable _target)
+@@ -634,44 +635,6 @@ macro(add_stripped_executable _target)
     define_source_file_names("${_target}")
  endmacro(add_stripped_executable)
  
@@ -53,13 +53,13 @@ index 3601ee4..5090f32 100644
 -
 -endif()
  
- # If enabled, use caching for the build
- if(SCCACHE_ENABLED)
+ # If enabled, use caching for the build.
+ # Accept both -DSCCACHE_ENABLED=1 (CMake variable) and the SCCACHE_ENABLED
 diff --git a/src/cpp/CMakeLists.txt b/src/cpp/CMakeLists.txt
-index 62688dd..f909f8d 100644
+index 3f8eb50dd8..754f58a6aa 100644
 --- a/src/cpp/CMakeLists.txt
 +++ b/src/cpp/CMakeLists.txt
-@@ -167,7 +167,7 @@ endif()
+@@ -173,7 +173,7 @@ endif()
  # determine whether we should statically link boost. we always do this
  # unless we are building a non-packaged build on linux (in which case
  # boost dynamic libraries are presumed to be installed on the system ldpath)
@@ -68,7 +68,7 @@ index 62688dd..f909f8d 100644
     set(Boost_USE_STATIC_LIBS ON)
  endif()
  
-@@ -304,7 +304,7 @@ endif()
+@@ -326,7 +326,7 @@ endif()
  
  # find SOCI libraries
  if(UNIX)
@@ -78,10 +78,10 @@ index 62688dd..f909f8d 100644
        find_library(SOCI_SQLITE_LIB NAMES "libsoci_sqlite3.a" "soci_sqlite3" REQUIRED)
        if(RSTUDIO_PRO_BUILD)
 diff --git a/src/cpp/session/postback/CMakeLists.txt b/src/cpp/session/postback/CMakeLists.txt
-index 7bba997..4ef0abf 100644
+index 276020929c..dc441d95b8 100644
 --- a/src/cpp/session/postback/CMakeLists.txt
 +++ b/src/cpp/session/postback/CMakeLists.txt
-@@ -36,6 +36,7 @@ add_stripped_executable(rpostback ${POSTBACK_SOURCE_FILES} ${POSTBACK_HEADER_FIL
+@@ -52,6 +52,7 @@ add_stripped_executable(rpostback ${POSTBACK_SOURCE_FILES} ${POSTBACK_HEADER_FIL
  # set link dependencies
  target_link_libraries(rpostback
     rstudio-core
@@ -90,22 +90,28 @@ index 7bba997..4ef0abf 100644
  
  if (RSTUDIO_SERVER)
 diff --git a/src/node/CMakeNodeTools.txt b/src/node/CMakeNodeTools.txt
-index fb3f394..3595f87 100644
+index 54b39d454b..09d27b3024 100644
 --- a/src/node/CMakeNodeTools.txt
 +++ b/src/node/CMakeNodeTools.txt
-@@ -27,17 +27,7 @@ endif()
- 
- # set cmake env vars for node (NODEJS) and node tools, like YARN, and NPM
+@@ -35,23 +35,7 @@ if(RSTUDIO_GIT_MAIN_WORKTREE)
+    set(RSTUDIO_WORKTREE_NODE_DIR "${RSTUDIO_GIT_MAIN_WORKTREE}/dependencies/common/node/${RSTUDIO_NODE_VERSION}")
+ endif()
  
 -if(APPLE AND UNAME_M STREQUAL arm64)
 -
--   # make sure we're using arm64 binaries of node / npm for arm64 builds
--   set(NODEJS 
--      "${CMAKE_CURRENT_LIST_DIR}/../../dependencies/common/node/${RSTUDIO_NODE_VERSION}-arm64/bin/node")
--   set(NPM 
--      "${CMAKE_CURRENT_LIST_DIR}/../../dependencies/common/node/${RSTUDIO_NODE_VERSION}-arm64/bin/npm")
--   set(NPX 
--      "${CMAKE_CURRENT_LIST_DIR}/../../dependencies/common/node/${RSTUDIO_NODE_VERSION}-arm64/bin/npx")
+-   # make sure we're using arm64 binaries of node / npm for arm64 builds; search
+-   # this checkout first, then the primary worktree. Use find_program (like the
+-   # else branch) so a missing path leaves the var empty and trips the clear
+-   # "not found" error below rather than passing a bogus path on to first use.
+-   set(RSTUDIO_NODE_ARM64_PATHS
+-      "${CMAKE_CURRENT_LIST_DIR}/../../dependencies/common/node/${RSTUDIO_NODE_VERSION}-arm64")
+-   if(RSTUDIO_WORKTREE_NODE_DIR)
+-      list(APPEND RSTUDIO_NODE_ARM64_PATHS "${RSTUDIO_WORKTREE_NODE_DIR}-arm64")
+-   endif()
+-
+-   find_program(NODEJS NAMES node NO_DEFAULT_PATH PATH_SUFFIXES "bin" PATHS ${RSTUDIO_NODE_ARM64_PATHS})
+-   find_program(NPM    NAMES npm  NO_DEFAULT_PATH PATH_SUFFIXES "bin" PATHS ${RSTUDIO_NODE_ARM64_PATHS})
+-   find_program(NPX    NAMES npx  NO_DEFAULT_PATH PATH_SUFFIXES "bin" PATHS ${RSTUDIO_NODE_ARM64_PATHS})
 -
 -else()
 +if(true)
@@ -113,10 +119,10 @@ index fb3f394..3595f87 100644
     # Detect node.js, npm, and npx; use versions supplied by the dependency scripts
     find_program(NODEJS
 diff --git a/src/node/desktop/CMakeLists.txt b/src/node/desktop/CMakeLists.txt
-index bccf5b3..0cc798a 100644
+index 7917f0b59e..4a7388af9c 100644
 --- a/src/node/desktop/CMakeLists.txt
 +++ b/src/node/desktop/CMakeLists.txt
-@@ -236,16 +236,21 @@ if(WIN32)
+@@ -320,16 +320,21 @@ if(WIN32)
     install(FILES ${VCRUNTIME_X86_FILES} DESTINATION "${RSTUDIO_INSTALL_BIN}/x86")
     install(FILES ${VCRUNTIME_X64_FILES} DESTINATION "${RSTUDIO_INSTALL_BIN}")
  
@@ -142,10 +148,10 @@ index bccf5b3..0cc798a 100644
        OWNER_READ OWNER_WRITE OWNER_EXECUTE
        GROUP_READ GROUP_EXECUTE
 diff --git a/src/node/desktop/src/main/session-launcher.ts b/src/node/desktop/src/main/session-launcher.ts
-index d84de20..efef843 100644
+index 2555f39bb6..d4c1b9dd2c 100644
 --- a/src/node/desktop/src/main/session-launcher.ts
 +++ b/src/node/desktop/src/main/session-launcher.ts
-@@ -85,29 +85,9 @@ function launchProcess(absPath: FilePath, argList: string[]): ChildProcess {
+@@ -96,29 +96,9 @@ function launchProcess(absPath: FilePath, argList: string[]): ChildProcess {
      // DYLD_INSERT_LIBRARIES to inject the library we wish to use
      const rHome = new FilePath(getenv('R_HOME'));
      const rLib = rHome.completePath('lib/libR.dylib');
@@ -178,7 +184,7 @@ index d84de20..efef843 100644
    }
  
    const rsessionOptions = new LogOptions('rsession');
-@@ -563,22 +543,6 @@ export class SessionLauncher {
+@@ -664,21 +644,6 @@ export class SessionLauncher {
        }
      }
  
@@ -197,7 +203,6 @@ index d84de20..efef843 100644
 -        logger().logDebug(`R is x86_64; using ${this.sessionPath}`);
 -      }
 -    }
--
-     // if we're running automation tests, set that up now
-     if (app.commandLine.hasSwitch('run-automation')) {
-       argList.push('--run-automation');
+ 
+     // if we're an automation agent, forward that to the R session
+     if (isAutomated()) {
diff --git a/pkgs/by-name/rs/rstudio/package.nix b/pkgs/by-name/rs/rstudio/package.nix
index c0f40c003651..2c9a1fd878b6 100644
--- a/pkgs/by-name/rs/rstudio/package.nix
+++ b/pkgs/by-name/rs/rstudio/package.nix
@@ -25,8 +25,8 @@
   yarnConfigHook,
   zip,
 
-  boost190,
-  electron_41,
+  boost191,
+  electron_42,
   fontconfig,
   gnumake,
   hunspellDicts,
@@ -45,27 +45,33 @@
 }:
 
 let
-  electron = electron_41;
-  boost = boost190;
+  electron = electron_42;
+  boost = boost191;
 
-  mathJaxSrc = fetchzip {
-    url = "https://s3.amazonaws.com/rstudio-buildtools/mathjax-27.zip";
-    hash = "sha256-J7SZK/9q3HcXTD7WFHxvh++ttuCd89Vc4SEBrUEU0AI=";
+  mathJax27Src = fetchzip {
+    url = "https://s3.amazonaws.com/rstudio-buildtools/mathjax-2.7.9.zip";
+    hash = "sha256-eQY8Q7ty7OcCs9E2hLsZjX5GncodGdEIbdUYDdKy9Ds=";
+  };
+
+  mathJax4Src = fetchzip {
+    url = "https://s3.amazonaws.com/rstudio-buildtools/mathjax-4.1.3.zip";
+    hash = "sha256-DCfc3H09FXuihKca62oZM6z1nsW8+6kMvad1HBBJI3A=";
   };
 
   # Note: we could build this from source, but let's just do what upstream does for now
   gwt = fetchzip {
-    url = "https://rstudio-buildtools.s3.us-east-1.amazonaws.com/gwt/gwt-2.12.2.tar.gz";
+    url = "https://rstudio-buildtools.s3.us-east-1.amazonaws.com/gwt/gwt-2.12.2-autumn-hawkbit.tar.gz";
     stripRoot = false;
-    hash = "sha256-DgcCiheYeP7sISduz6E3WhTty2nSs14k2OYIG93KmkY=";
+    hash = "sha256-eRmdDiAjMz/nvQCXmRwGAt6HC3Nr5KACsxahS1cLpHA=";
   };
 
   quartoSrc = fetchFromGitHub {
     owner = "quarto-dev";
     repo = "quarto";
     # Note: rev should ideally be the last commit of the release/rstudio-[codename] branch
-    rev = "8c1669f3095c5afee6bcd98a659d51a43300bda9";
-    hash = "sha256-01urKiFz5iDtW8r+w7zwUDXUOKZIOhi/ip329RsuQ+Q=";
+    # Last updated: 2026-09-11 to release/rstudio-autumn-hawkbit branch
+    rev = "828ae28e53b796fb95a33bd7f3c7c109e0709649";
+    hash = "sha256-xkNCbGrMUSkPBSkMqjOz2jljw71TyPThUfd79XYM+WE=";
   };
 
   hunspellDictionaries = lib.filter lib.isDerivation (lib.unique (lib.attrValues hunspellDicts));
@@ -87,13 +93,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "rstudio";
-  version = "2026.04.0+526";
+  version = "2026.09.0+174";
 
   src = fetchFromGitHub {
     owner = "rstudio";
     repo = "rstudio";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-6oHH3C3/MGFSOuI+FvyrLyOKRyy455Wkr75ZL8ZeiWg=";
+    hash = "sha256-67HT2JT0kPXqzCfcgtfRZZ/zM35ZWULb0ooCjagzr3w=";
   };
 
   # sources fetched into _deps via cmake's FetchContent
@@ -125,7 +131,7 @@ stdenv.mkDerivation (finalAttrs: {
     dontBuild = true;
     dontFixup = true;
 
-    outputHash = "sha256-XzSDU4GVY6OrIFG4qCWUF94nV6fcz9zyFSlSvttVrYw=";
+    outputHash = "sha256-GZgQQAmU5YeH3IQhmFUD4zU/IlA6Qau/7j7b76gXYtQ=";
     outputHashAlgo = "sha256";
     outputHashMode = "recursive";
   };
@@ -201,12 +207,6 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   patches = [
-    # Partly taken from https://github.com/rstudio/rstudio/pull/17470
-    ./electron-41.patch
-
-    # zip extraction fails on newer nodejs versions without this fix
-    ./bump-yauzl.patch
-
     # Hack RStudio to only use the input R and provided libclang.
     (replaceVars ./r-location.patch {
       R = lib.getBin R;
@@ -241,7 +241,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   yarnOfflineCache = fetchYarnDeps {
     src = quartoSrc;
-    hash = "sha256-XRxClyAaz3ja+Tr97aoqVxKhWOxezZ6OmEPGILdeOww=";
+    hash = "sha256-4mPc2gNlXTvAWLdWViceTPk5lizKST7iBMZ42ZcrEZA=";
   };
 
   dontYarnInstallDeps = true; # will call manually in preConfigure
@@ -257,7 +257,7 @@ stdenv.mkDerivation (finalAttrs: {
     name = "rstudio-${finalAttrs.version}-npm-deps";
     inherit (finalAttrs) src patches;
     postPatch = "cd ${finalAttrs.npmRoot}";
-    hash = "sha256-rdtnQKaOUp9jfWRA4BuEOyJn8emimiy+Kvxu1939H30=";
+    hash = "sha256-8tPmNqcte0Pxhxp/PSx6vaZihXMZvPHRBX4428H3N/Q=";
   };
 
   preConfigure = ''
@@ -289,12 +289,13 @@ stdenv.mkDerivation (finalAttrs: {
     ln -s ${quartoWrapper} dependencies/quarto
 
     # version in dependencies/common/install-mathjax
-    ln -s ${mathJaxSrc} dependencies/mathjax-27
+    ln -s ${mathJax27Src} dependencies/mathjax-27
+    ln -s ${mathJax4Src} dependencies/mathjax-4
 
     # node used by cmake and node used for distribution
     # version in cmake/globals.cmake
     RSTUDIO_NODE_VERSION="22.22.2"
-    RSTUDIO_INSTALLED_NODE_VERSION="22.22.2"
+    RSTUDIO_INSTALLED_NODE_VERSION="22.23.2"
 
     mkdir -p dependencies/common/node
     ln -s ${nodejs} dependencies/common/node/$RSTUDIO_NODE_VERSION
