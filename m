From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] logseq-og: rename from logseq; v0.10.15 -> v1.0.0-unstable-2026-05-28
Date: Thu, 30 Jul 2026 12:18:18 +0000
Message-ID: <547381.patch.88869886c15d@nixpkgs.nixlore.dev>
In-Reply-To: <547381@nixpkgs.nixlore.dev>
References: <547381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547381/commits/88869886c15df752ae2a0358f954ab840bfffaea
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Need to use latest master to get Electron update
- Package was renamed upstream, logseq is the "v2" successor but still
  in beta, both are intended to exist concurrently
- Change electron-forge-package-instead-of-make.patch to be
  substituteInPlace
---
 .../lo/logseq-og/bump-better-sqlite3.patch    | 129 ++++++++
 pkgs/by-name/lo/logseq-og/bump-yauzl.patch    |  61 ++++
 .../electron-forge-disable-signing.patch      |  24 ++
 .../lo/logseq-og/hardcode-git-paths.patch     |  98 ++++++
 pkgs/by-name/lo/logseq-og/package.nix         | 308 ++++++++++++++++++
 .../lo/logseq/bump-better-sqlite3.patch       | 129 --------
 pkgs/by-name/lo/logseq/bump-yauzl.patch       |  61 ----
 .../electron-forge-disable-signing.patch      |  24 --
 ...ectron-forge-package-instead-of-make.patch |  13 -
 .../lo/logseq/hardcode-git-paths.patch        |  98 ------
 pkgs/by-name/lo/logseq/package.nix            | 305 -----------------
 pkgs/top-level/aliases.nix                    |   1 +
 12 files changed, 621 insertions(+), 630 deletions(-)
 create mode 100644 pkgs/by-name/lo/logseq-og/bump-better-sqlite3.patch
 create mode 100644 pkgs/by-name/lo/logseq-og/bump-yauzl.patch
 create mode 100644 pkgs/by-name/lo/logseq-og/electron-forge-disable-signing.patch
 create mode 100644 pkgs/by-name/lo/logseq-og/hardcode-git-paths.patch
 create mode 100644 pkgs/by-name/lo/logseq-og/package.nix
 delete mode 100644 pkgs/by-name/lo/logseq/bump-better-sqlite3.patch
 delete mode 100644 pkgs/by-name/lo/logseq/bump-yauzl.patch
 delete mode 100644 pkgs/by-name/lo/logseq/electron-forge-disable-signing.patch
 delete mode 100644 pkgs/by-name/lo/logseq/electron-forge-package-instead-of-make.patch
 delete mode 100644 pkgs/by-name/lo/logseq/hardcode-git-paths.patch
 delete mode 100644 pkgs/by-name/lo/logseq/package.nix

diff --git a/pkgs/by-name/lo/logseq-og/bump-better-sqlite3.patch b/pkgs/by-name/lo/logseq-og/bump-better-sqlite3.patch
new file mode 100644
index 000000000000..782e3c3ff214
--- /dev/null
+++ b/pkgs/by-name/lo/logseq-og/bump-better-sqlite3.patch
@@ -0,0 +1,129 @@
+diff --git a/resources/package.json b/resources/package.json
+index de39ccc..d42b7fb 100644
+--- a/resources/package.json
++++ b/resources/package.json
+@@ -25,7 +25,7 @@
+     "@logseq/rsapi": "0.0.92",
+     "@sentry/electron": "2.5.1",
+     "abort-controller": "3.0.0",
+-    "better-sqlite3": "12.4.1",
++    "better-sqlite3": "12.8.0",
+     "chokidar": "^3.5.1",
+     "command-exists": "1.2.9",
+     "diff-match-patch": "1.0.5",
+diff --git a/static/yarn.lock b/static/yarn.lock
+index 36b4476..4738ef9 100644
+--- a/static/yarn.lock
++++ b/static/yarn.lock
+@@ -1444,11 +1444,6 @@ ansi-regex@^5.0.1:
+   resolved "https://registry.yarnpkg.com/ansi-regex/-/ansi-regex-5.0.1.tgz#082cb2c89c9fe8659a311a53bd6a4dc5301db304"
+   integrity sha512-quJQXlTSUGL2LH9SUXo8VwsY4soanhgo6LNSm84E1LBcE8s3O0wpdiRzyR9z/ZZJMlMWv37qOOb9pdJlMUEKFQ==
+ 
+-ansi-regex@^6.0.1:
+-  version "6.2.2"
+-  resolved "https://registry.yarnpkg.com/ansi-regex/-/ansi-regex-6.2.2.tgz#60216eea464d864597ce2832000738a0589650c1"
+-  integrity sha512-Bq3SmSpyFHaWjPk8If9yc6svM8c56dB5BAtW4Qbw5jHTwwXXcTLoRMkpDJp6VL0XzlWaCHTXrkFURMYmD0sLqg==
+-
+ ansi-styles@^4.0.0, ansi-styles@^4.1.0:
+   version "4.3.0"
+   resolved "https://registry.yarnpkg.com/ansi-styles/-/ansi-styles-4.3.0.tgz#edd803628ae71c04c85ae7a0906edad34b648937"
+@@ -1461,11 +1456,6 @@ ansi-styles@^6.0.0:
+   resolved "https://registry.yarnpkg.com/ansi-styles/-/ansi-styles-6.2.1.tgz#0e62320cf99c21afff3b3012192546aacbfb05c5"
+   integrity sha512-bN798gFfQX+viw3R7yrGWRqnrN2oRkEkUjjl4JNn4E8GxxbjtG3FbrEIIY3l8/hrwUwIeCZvi4QuOTP4MErVug==
+ 
+-ansi-styles@^6.2.1:
+-  version "6.2.3"
+-  resolved "https://registry.yarnpkg.com/ansi-styles/-/ansi-styles-6.2.3.tgz#c044d5dcc521a076413472597a1acb1f103c4041"
+-  integrity sha512-4Dj6M28JB+oAH8kFkTLUo+a2jwOFkuqb3yucU0CANcRRUbxS0cP0nZYCGjcc3BNXwRIsUVmDGgzawme7zvJHvg==
+-
+ anymatch@~3.1.2:
+   version "3.1.3"
+   resolved "https://registry.yarnpkg.com/anymatch/-/anymatch-3.1.3.tgz#790c58b19ba1720a84205b57c618d5ad8524973e"
+@@ -1653,10 +1643,10 @@ baseline-browser-mapping@^2.8.25:
+   resolved "https://registry.yarnpkg.com/baseline-browser-mapping/-/baseline-browser-mapping-2.8.28.tgz#9ef511f5a7c19d74a94cafcbf951608398e9bdb3"
+   integrity sha512-gYjt7OIqdM0PcttNYP2aVrr2G0bMALkBaoehD4BuRGjAOtipg0b6wHg1yNL+s5zSnLZZrGHOw4IrND8CD+3oIQ==
+ 
+-better-sqlite3@12.4.1:
+-  version "12.4.1"
+-  resolved "https://registry.yarnpkg.com/better-sqlite3/-/better-sqlite3-12.4.1.tgz#f78df6c80530d1a0b750b538033e6199b7d30d26"
+-  integrity sha512-3yVdyZhklTiNrtg+4WqHpJpFDd+WHTg2oM7UcR80GqL05AOV0xEJzc6qNvFYoEtE+hRp1n9MpN6/+4yhlGkDXQ==
++better-sqlite3@12.8.0:
++  version "12.8.0"
++  resolved "https://registry.yarnpkg.com/better-sqlite3/-/better-sqlite3-12.8.0.tgz#ec9ccd4a426a35f3b9355c147af6c92a6ddd6862"
++  integrity sha512-RxD2Vd96sQDjQr20kdP+F+dK/1OUNiVOl200vKBZY8u0vTwysfolF6Hq+3ZK2+h8My9YvZhHsF+RSGZW2VYrPQ==
+   dependencies:
+     bindings "^1.5.0"
+     prebuild-install "^7.1.1"
+@@ -3081,11 +3071,6 @@ get-caller-file@^2.0.5:
+   resolved "https://registry.yarnpkg.com/get-caller-file/-/get-caller-file-2.0.5.tgz#4f94412a82db32f36e3b0b9741f8a97feb031f7e"
+   integrity sha512-DyFP3BM/3YHTQOCUL/w0OZHR0lpKeGrxotcHWcqNEdnltqFwXVfhEBQ94eIo34AfQpo0rGki4cyIiftY06h2Fg==
+ 
+-get-east-asian-width@^1.3.0:
+-  version "1.4.0"
+-  resolved "https://registry.yarnpkg.com/get-east-asian-width/-/get-east-asian-width-1.4.0.tgz#9bc4caa131702b4b61729cb7e42735bc550c9ee6"
+-  integrity sha512-QZjmEOC+IT1uk6Rx0sX22V6uHWVwbdbxf1faPqJ1QhLdGgsRGCZoyaQBm/piRdJy/D2um6hM1UP7ZEeQ4EkP+Q==
+-
+ get-folder-size@^2.0.1:
+   version "2.0.1"
+   resolved "https://registry.yarnpkg.com/get-folder-size/-/get-folder-size-2.0.1.tgz#3fe0524dd3bad05257ef1311331417bcd020a497"
+@@ -5201,13 +5186,14 @@ stream-buffers@~2.2.0:
+     is-fullwidth-code-point "^3.0.0"
+     strip-ansi "^6.0.1"
+ 
+-string-width@8.1.0, string-width@^4.1.0, string-width@^4.2.0, string-width@^4.2.3, string-width@^5.0.0, string-width@^5.1.2, string-width@^7.0.0:
+-  version "8.1.0"
+-  resolved "https://registry.yarnpkg.com/string-width/-/string-width-8.1.0.tgz#9e9fb305174947cf45c30529414b5da916e9e8d1"
+-  integrity sha512-Kxl3KJGb/gxkaUMOjRsQ8IrXiGW75O4E3RPjFIINOVH8AMl2SQ/yWdTzWwF3FevIX9LcMAjJW+GRwAlAbTSXdg==
++string-width@4.2.0, string-width@^4.1.0, string-width@^4.2.0, string-width@^4.2.3, string-width@^5.0.0, string-width@^5.1.2:
++  version "4.2.0"
++  resolved "https://registry.yarnpkg.com/string-width/-/string-width-4.2.0.tgz#952182c46cc7b2c313d1596e623992bd163b72b5"
++  integrity sha512-zUz5JD+tgqtuDjMhwIg5uFVV3dtqZ9yQJlZVfq4I01/K5Paj5UHj7VyrQOJvzawSVlKpObApbfD0Ed6yJc+1eg==
+   dependencies:
+-    get-east-asian-width "^1.3.0"
+-    strip-ansi "^7.1.0"
++    emoji-regex "^8.0.0"
++    is-fullwidth-code-point "^3.0.0"
++    strip-ansi "^6.0.0"
+ 
+ string_decoder@^1.1.1:
+   version "1.3.0"
+@@ -5223,12 +5209,12 @@ string_decoder@^1.1.1:
+   dependencies:
+     ansi-regex "^5.0.1"
+ 
+-strip-ansi@7.1.2, strip-ansi@^6.0.0, strip-ansi@^6.0.1, strip-ansi@^7.0.1, strip-ansi@^7.1.0:
+-  version "7.1.2"
+-  resolved "https://registry.yarnpkg.com/strip-ansi/-/strip-ansi-7.1.2.tgz#132875abde678c7ea8d691533f2e7e22bb744dba"
+-  integrity sha512-gmBGslpoQJtgnMAvOVqGZpEz9dyoKTCzy2nfz/n8aIFhN/jCE/rCmcxabB6jOOHV+0WNnylOxaxBQPSvcWklhA==
++strip-ansi@^6.0.0, strip-ansi@^6.0.1, strip-ansi@^7.0.1:
++  version "6.0.1"
++  resolved "https://registry.yarnpkg.com/strip-ansi/-/strip-ansi-6.0.1.tgz#9e26c63d30f53443e9489495b2105d37b67a85d9"
++  integrity sha512-Y38VPSHcqkFrCpFnQ9vuSXmquuv5oXOKpGeT6aGrr3o3Gc9AlVa6JBfUSOCnbxGGZF+/0ooI7KrPuUSztUdU5A==
+   dependencies:
+-    ansi-regex "^6.0.1"
++    ansi-regex "^5.0.1"
+ 
+ strip-bom@^3.0.0:
+   version "3.0.0"
+@@ -5710,14 +5696,14 @@ word-wrap@^1.2.3:
+     string-width "^4.1.0"
+     strip-ansi "^6.0.0"
+ 
+-wrap-ansi@9.0.2, wrap-ansi@^6.2.0, wrap-ansi@^7.0.0, wrap-ansi@^8.0.1, wrap-ansi@^8.1.0:
+-  version "9.0.2"
+-  resolved "https://registry.yarnpkg.com/wrap-ansi/-/wrap-ansi-9.0.2.tgz#956832dea9494306e6d209eb871643bb873d7c98"
+-  integrity sha512-42AtmgqjV+X1VpdOfyTGOYRi0/zsoLqtXQckTmqTeybT+BDIbM/Guxo7x3pE2vtpr1ok6xRqM9OpBe+Jyoqyww==
++wrap-ansi@^6.2.0, wrap-ansi@^7.0.0, wrap-ansi@^8.0.1, wrap-ansi@^8.1.0:
++  version "7.0.0"
++  resolved "https://registry.yarnpkg.com/wrap-ansi/-/wrap-ansi-7.0.0.tgz#67e145cff510a6a6984bdf1152911d69d2eb9e43"
++  integrity sha512-YVGIj2kamLSTxw6NsZjoBxfSwsn0ycdesmc4p+Q21c5zPuZ1pl+NfxVdxPtdHvmNVOQ6XSYG4AUtyt/Fi7D16Q==
+   dependencies:
+-    ansi-styles "^6.2.1"
+-    string-width "^7.0.0"
+-    strip-ansi "^7.1.0"
++    ansi-styles "^4.0.0"
++    string-width "^4.1.0"
++    strip-ansi "^6.0.0"
+ 
+ wrappy@1:
+   version "1.0.2"
diff --git a/pkgs/by-name/lo/logseq-og/bump-yauzl.patch b/pkgs/by-name/lo/logseq-og/bump-yauzl.patch
new file mode 100644
index 000000000000..bbb5118dc3e6
--- /dev/null
+++ b/pkgs/by-name/lo/logseq-og/bump-yauzl.patch
@@ -0,0 +1,61 @@
+diff --git a/resources/package.json b/resources/package.json
+index d42b7fb..6e66826 100644
+--- a/resources/package.json
++++ b/resources/package.json
+@@ -60,6 +60,7 @@
+     "electron-forge-maker-appimage": "https://github.com/logseq/electron-forge-maker-appimage.git"
+   },
+   "resolutions": {
++    "yauzl": "^3.3.1",
+     "**/electron": "38.4.0",
+     "**/node-abi": "4.14.0",
+     "**/node-gyp": "12.0.0",
+diff --git a/static/yarn.lock b/static/yarn.lock
+index 4738ef9..413dcd9 100644
+--- a/static/yarn.lock
++++ b/static/yarn.lock
+@@ -1729,11 +1729,6 @@ browserslist@^4.26.3:
+     node-releases "^2.0.27"
+     update-browserslist-db "^1.1.4"
+ 
+-buffer-crc32@~0.2.3:
+-  version "0.2.13"
+-  resolved "https://registry.yarnpkg.com/buffer-crc32/-/buffer-crc32-0.2.13.tgz#0d333e3f00eac50aa1454abd30ef8c2a5d9a7242"
+-  integrity sha512-VO9Ht/+p3SN7SKWqcrgEzjGbRSJYTx+Q1pTQC0wrWqHx0vpJraQ6GtHx8tvcg1rlK1byhU5gccxgOgj7B0TDkQ==
+-
+ buffer-equal@^1.0.0:
+   version "1.0.1"
+   resolved "https://registry.yarnpkg.com/buffer-equal/-/buffer-equal-1.0.1.tgz#2f7651be5b1b3f057fcd6e7ee16cf34767077d90"
+@@ -2839,13 +2834,6 @@ fastq@^1.17.1, fastq@^1.6.0:
+   dependencies:
+     reusify "^1.0.4"
+ 
+-fd-slicer@~1.1.0:
+-  version "1.1.0"
+-  resolved "https://registry.yarnpkg.com/fd-slicer/-/fd-slicer-1.1.0.tgz#25c7c89cb1f9077f8891bbe61d8f390eae256f1e"
+-  integrity sha512-cE1qsB/VwyQozZ+q1dGxR8LBYNZeofhEdUNGSMbQD3Gw2lAzX9Zb3uIU6Ebc/Fmyjo9AWWfnn0AUCHqtevs/8g==
+-  dependencies:
+-    pend "~1.2.0"
+-
+ fdir@^6.5.0:
+   version "6.5.0"
+   resolved "https://registry.yarnpkg.com/fdir/-/fdir-6.5.0.tgz#ed2ab967a331ade62f18d077dae192684d50d350"
+@@ -5771,13 +5759,12 @@ yargs@^17.0.1, yargs@^17.6.2:
+     y18n "^5.0.5"
+     yargs-parser "^21.1.1"
+ 
+-yauzl@^2.10.0:
+-  version "2.10.0"
+-  resolved "https://registry.yarnpkg.com/yauzl/-/yauzl-2.10.0.tgz#c7eb17c93e112cb1086fa6d8e51fb0667b79a5f9"
+-  integrity sha512-p4a9I6X6nu6IhoGmBqAcbJy1mlC4j27vEPZX9F4L4/vZT3Lyq1VkFHw/V/PUcB9Buo+DG3iHkT0x3Qya58zc3g==
++yauzl@^2.10.0, yauzl@^3.3.1:
++  version "3.4.0"
++  resolved "https://registry.yarnpkg.com/yauzl/-/yauzl-3.4.0.tgz#88b2a21455f37ca7dccf2eeb33bacb4392322719"
++  integrity sha512-jIH9yLR9wqr0wOS0TpBvo/g/2UgZH5qePVbjgRliiF0BYvOZyaBknKsF+x9Iht0O6sqgnB93rCICdOZFecJuDw==
+   dependencies:
+-    buffer-crc32 "~0.2.3"
+-    fd-slicer "~1.1.0"
++    pend "~1.2.0"
+ 
+ yocto-queue@^0.1.0:
+   version "0.1.0"
diff --git a/pkgs/by-name/lo/logseq-og/electron-forge-disable-signing.patch b/pkgs/by-name/lo/logseq-og/electron-forge-disable-signing.patch
new file mode 100644
index 000000000000..8f4d118c93d7
--- /dev/null
+++ b/pkgs/by-name/lo/logseq-og/electron-forge-disable-signing.patch
@@ -0,0 +1,24 @@
+diff --git a/resources/forge.config.js b/resources/forge.config.js
+index 5a349a2..f967102 100644
+--- a/resources/forge.config.js
++++ b/resources/forge.config.js
+@@ -13,19 +13,6 @@ module.exports = {
+         "schemes": "logseq"
+       }
+     ],
+-    osxSign: {
+-      identity: 'Developer ID Application: Tiansheng Qin',
+-      'hardened-runtime': true,
+-      entitlements: 'entitlements.plist',
+-      'entitlements-inherit': 'entitlements.plist',
+-      'signature-flags': 'library'
+-    },
+-    osxNotarize: {
+-      tool: 'notarytool',
+-      appleId: process.env['APPLE_ID'],
+-      appleIdPassword: process.env['APPLE_ID_PASSWORD'],
+-      teamId: process.env['APPLE_TEAM_ID']
+-    },
+   },
+   makers: [
+     {
diff --git a/pkgs/by-name/lo/logseq-og/hardcode-git-paths.patch b/pkgs/by-name/lo/logseq-og/hardcode-git-paths.patch
new file mode 100644
index 000000000000..3de53ab57baa
--- /dev/null
+++ b/pkgs/by-name/lo/logseq-og/hardcode-git-paths.patch
@@ -0,0 +1,98 @@
+diff --git a/bb.edn b/bb.edn
+index 76e1ba1..43d2c73 100644
+--- a/bb.edn
++++ b/bb.edn
+@@ -4,8 +4,7 @@
+   {:mvn/version "0.10.0"}
+   logseq/bb-tasks
+   #_{:local/root "../bb-tasks"}
+-  {:git/url "https://github.com/logseq/bb-tasks"
+-   :git/sha "70d3edeb287f5cec7192e642549a401f7d6d4263"}
++  {:local/root "@bb_tasks_src@"}
+   logseq/graph-parser
+   {:local/root "deps/graph-parser"}
+   org.clj-commons/digest
+diff --git a/deps.edn b/deps.edn
+index 9fb41e5..2b45436 100644
+--- a/deps.edn
++++ b/deps.edn
+@@ -11,8 +11,7 @@
+   cljs-bean/cljs-bean                   {:mvn/version "1.5.0"}
+   prismatic/dommy                       {:mvn/version "1.1.0"}
+   org.clojure/core.match                {:mvn/version "1.0.0"}
+-  com.andrewmcveigh/cljs-time           {:git/url "https://github.com/logseq/cljs-time" ;; fork
+-                                         :sha     "5704fbf48d3478eedcf24d458c8964b3c2fd59a9"}
++  com.andrewmcveigh/cljs-time           {:local/root "@cljs_time_src@"}
+   cljs-drag-n-drop/cljs-drag-n-drop     {:mvn/version "0.1.0"}
+   cljs-http/cljs-http                   {:mvn/version "0.1.46"}
+   org.babashka/sci                      {:mvn/version "0.3.2"}
+diff --git a/deps/common/bb.edn b/deps/common/bb.edn
+index 3188222..1dba8a9 100644
+--- a/deps/common/bb.edn
++++ b/deps/common/bb.edn
+@@ -2,8 +2,7 @@
+  :deps
+  {logseq/bb-tasks
+   #_{:local/root "../../../bb-tasks"}
+-  {:git/url "https://github.com/logseq/bb-tasks"
+-   :git/sha "70d3edeb287f5cec7192e642549a401f7d6d4263"}}
++  {:local/root "@bb_tasks_src@"}}
+ 
+  :pods
+  {clj-kondo/clj-kondo {:version "2023.05.26"}}
+diff --git a/deps/db/bb.edn b/deps/db/bb.edn
+index 2bf0931..e3d5ea8 100644
+--- a/deps/db/bb.edn
++++ b/deps/db/bb.edn
+@@ -3,8 +3,7 @@
+  :deps
+  {logseq/bb-tasks
+   #_{:local/root "../../../bb-tasks"}
+-  {:git/url "https://github.com/logseq/bb-tasks"
+-   :git/sha "70d3edeb287f5cec7192e642549a401f7d6d4263"}}
++  {:local/root "@bb_tasks_src@"}}
+ 
+  :pods
+  {clj-kondo/clj-kondo {:version "2023.05.26"}}
+diff --git a/deps/graph-parser/bb.edn b/deps/graph-parser/bb.edn
+index 5093ff5..9cb7c54 100644
+--- a/deps/graph-parser/bb.edn
++++ b/deps/graph-parser/bb.edn
+@@ -2,8 +2,7 @@
+  :deps
+  {logseq/bb-tasks
+   #_{:local/root "../../../bb-tasks"}
+-  {:git/url "https://github.com/logseq/bb-tasks"
+-   :git/sha "70d3edeb287f5cec7192e642549a401f7d6d4263"}}
++  {:local/root "@bb_tasks_src@"}}
+  
+  :pods
+  {clj-kondo/clj-kondo {:version "2023.05.26"}}
+diff --git a/deps/graph-parser/deps.edn b/deps/graph-parser/deps.edn
+index 4675c30..57abe35 100644
+--- a/deps/graph-parser/deps.edn
++++ b/deps/graph-parser/deps.edn
+@@ -1,8 +1,7 @@
+ {:paths ["src"]
+  :deps
+  ;; External deps should be kept in sync with https://github.com/logseq/nbb-logseq/blob/main/bb.edn
+- {com.andrewmcveigh/cljs-time {:git/url "https://github.com/logseq/cljs-time" ;; fork
+-                               :sha     "5704fbf48d3478eedcf24d458c8964b3c2fd59a9"}
++ {com.andrewmcveigh/cljs-time {:local/root "@cljs_time_src@"}
+   ;; local deps
+   logseq/db                   {:local/root "../db"}
+   logseq/common               {:local/root "../common"}
+diff --git a/deps/publishing/bb.edn b/deps/publishing/bb.edn
+index 878757b..2fce25a 100644
+--- a/deps/publishing/bb.edn
++++ b/deps/publishing/bb.edn
+@@ -2,8 +2,7 @@
+  :deps
+  {logseq/bb-tasks
+   #_{:local/root "../../../bb-tasks"}
+-  {:git/url "https://github.com/logseq/bb-tasks"
+-   :git/sha "70d3edeb287f5cec7192e642549a401f7d6d4263"}}
++  {:local/root "@bb_tasks_src@"}}
+ 
+  :pods
+  {clj-kondo/clj-kondo {:version "2023.05.26"}}
diff --git a/pkgs/by-name/lo/logseq-og/package.nix b/pkgs/by-name/lo/logseq-og/package.nix
new file mode 100644
index 000000000000..48d083c26557
--- /dev/null
+++ b/pkgs/by-name/lo/logseq-og/package.nix
@@ -0,0 +1,308 @@
+{
+  lib,
+  stdenv,
+  clang_20,
+
+  fetchFromGitHub,
+  fetchYarnDeps,
+  replaceVars,
+  writeShellScriptBin,
+
+  copyDesktopItems,
+  cctools,
+  clojure,
+  darwin,
+  makeDesktopItem,
+  makeWrapper,
+  nodejs-slim,
+  removeReferencesTo,
+  yarnBuildHook,
+  yarnConfigHook,
+  xcbuild,
+  zip,
+
+  electron_41,
+  git,
+}:
+
+let
+  electron = electron_41;
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "logseq-og";
+  version = "1.0.0-unstable-2026-05-28";
+
+  src = fetchFromGitHub {
+    owner = "logseq";
+    repo = "og";
+    rev = "6e7afa8eb040686ff057156ee877193b581dd369";
+    hash = "sha256-LJuZDyfGQW28ARn9RTqQ1bRI1htfoqt8zhb6UuJLek0=";
+  };
+
+  patches = [
+    (replaceVars ./hardcode-git-paths.patch {
+      cljs_time_src = fetchFromGitHub {
+        owner = "logseq";
+        repo = "cljs-time";
+        rev = "5704fbf48d3478eedcf24d458c8964b3c2fd59a9";
+        hash = "sha256-IApL+SEm7AhbTN7J/1KiAKTx7rd53hchRh3jmPQ412g=";
+      };
+      bb_tasks_src = fetchFromGitHub {
+        owner = "logseq";
+        repo = "bb-tasks";
+        rev = "70d3edeb287f5cec7192e642549a401f7d6d4263";
+        hash = "sha256-xVJj5XCkqfaNjnhYZkuqTSJN0ry8UVMaN44r9pxggB0=";
+      };
+    })
+
+    # ./electron-forge-disable-signing.patch [FIXME]
+
+    # bumps better-sqlite3 to work with electron 39+
+    # also fixes outdated yarn.lock
+    # ./bump-better-sqlite3.patch [FIXME]
+
+    # zip extraction fails on newer nodejs versions without this fix
+    # ./bump-yauzl.patch [FIXME]
+  ];
+
+  postPatch = ''
+    substituteInPlace resources/package.json --replace-fail '"electron:make": "electron-forge make",' '"electron:make": "electron-forge package",'
+  '';
+
+  mavenRepo = stdenv.mkDerivation {
+    name = "logseq-${finalAttrs.version}-maven-deps";
+    inherit (finalAttrs) src patches;
+
+    nativeBuildInputs = [ clojure ];
+
+    buildPhase = ''
+      runHook preBuild
+
+      export HOME="$(mktemp -d)"
+      mkdir -p "$out"
+
+      # -P       -> resolve all normal deps
+      # -M:alias -> resolve extra-deps of the listed aliases
+      clj -Sdeps "{:mvn/local-repo \"$out\"}" -P -M:cljs
+
+      runHook postBuild
+    '';
+
+    # copied from buildMavenPackage
+    # keep only *.{pom,jar,sha1,nbm} and delete all ephemeral files with lastModified timestamps inside
+    installPhase = ''
+      runHook preInstall
+
+      find $out -type f \( \
+        -name \*.lastUpdated \
+        -o -name resolver-status.properties \
+        -o -name _remote.repositories \) \
+        -delete
+
+      runHook postInstall
+    '';
+
+    dontFixup = true;
+
+    outputHash = "sha256-gcq9zP5AQtpZU7sC9Oq3PkTj6uDo2NSShigkcuglV98=";
+    outputHashMode = "recursive";
+    outputHashAlgo = "sha256";
+  };
+
+  yarnOfflineCacheRoot = fetchYarnDeps {
+    name = "logseq-${finalAttrs.version}-yarn-deps-root";
+    inherit (finalAttrs) src patches;
+    hash = "sha256-dYzozo2wo4lZRi3R7S/f5yqVlLlF/TmrwkD4/xsGQAE=";
+  };
+
+  # ./static and ./resources are combined into ./static by the build process
+  # ./static contains the lockfile and ./resources contains everything else
+  yarnOfflineCacheStaticResources = fetchYarnDeps {
+    name = "logseq-${finalAttrs.version}-yarn-deps-static-resources";
+    inherit (finalAttrs) src patches;
+    postPatch = "cd ./static";
+    hash = "sha256-uQZ07miqXVX1loy3JrA3h64dfEhg5wtLmpzxFgMFVC0=";
+  };
+
+  yarnOfflineCacheAmplify = fetchYarnDeps {
+    name = "logseq-${finalAttrs.version}-yarn-deps-amplify";
+    inherit (finalAttrs) src patches;
+    postPatch = "cd ./packages/amplify";
+    hash = "sha256-IOhSwIf5goXCBDGHCqnsvWLf3EUPqq75xfQg55snIp4=";
+  };
+
+  yarnOfflineCacheTldraw = fetchYarnDeps {
+    name = "logseq-${finalAttrs.version}-yarn-deps-tldraw";
+    inherit (finalAttrs) src patches;
+    postPatch = "cd ./tldraw";
+    hash = "sha256-CtMl3MPlyO5nWfFhCC1SLb/+1HUM3YfFATAPqJg3rUo=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs =
+    let
+      clojureWithCache = writeShellScriptBin "clojure" ''
+        exec ${lib.getExe' clojure "clojure"} -Sdeps '{:mvn/local-repo "${finalAttrs.mavenRepo}"}' "$@"
+      '';
+
+      # the build process runs `git describe --long --always --dirty`
+      fakeGit = writeShellScriptBin "git" ''
+        echo "${finalAttrs.src.rev or finalAttrs.version}@nixpkgs"
+      '';
+    in
+    [
+      clojureWithCache
+      copyDesktopItems
+      fakeGit
+      makeWrapper
+      nodejs-slim
+      nodejs-slim.npm
+      (nodejs-slim.python.withPackages (ps: [ ps.setuptools ]))
+      removeReferencesTo
+      yarnBuildHook
+      yarnConfigHook
+      zip
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      cctools
+      darwin.autoSignDarwinBinariesHook
+      xcbuild
+      clang_20 # newer clang breaks node-addon-api on darwin
+    ];
+
+  # we'll run the hook manually multiple times
+  dontYarnInstallDeps = true;
+
+  env.ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
+
+  postConfigure = ''
+    yarnOfflineCache="$yarnOfflineCacheRoot" yarnConfigHook
+
+    cp resources/package.json static/package.json
+    pushd static
+    yarnOfflineCache="$yarnOfflineCacheStaticResources" yarnConfigHook
+    popd
+
+    pushd packages/amplify
+    yarnOfflineCache="$yarnOfflineCacheAmplify" yarnConfigHook
+    popd
+
+    pushd tldraw
+    cp yarn.lock apps/tldraw-logseq/yarn.lock
+    yarnOfflineCache="$yarnOfflineCacheTldraw" yarnConfigHook
+    pushd apps/tldraw-logseq
+    yarnOfflineCache="$yarnOfflineCacheTldraw" yarnConfigHook
+    popd
+    popd
+
+    # this has to be done after everything is set up, because for some reason
+    # the shebangs somehow get unpatched... I don't know why...
+    patchShebangs node_modules
+    patchShebangs static/node_modules
+    patchShebangs packages/amplify/node_modules
+    patchShebangs tldraw/node_modules
+    patchShebangs tldraw/apps/tldraw-logseq/node_modules
+
+    yarn --offline --cwd tldraw postinstall
+
+    export npm_config_nodedir=${nodejs-slim}
+    pushd packages/amplify
+    npm rebuild --verbose
+    popd
+
+    export npm_config_nodedir=${electron.headers}
+
+    pushd static
+
+    # we want to use our own git, don't try downloading it
+    substituteInPlace node_modules/dugite/package.json \
+      --replace-fail '"postinstall"' '"_postinstall"'
+
+    # this doesn't seem to build with electron.headers
+    rm node_modules/macos-alias/binding.gyp
+
+    # the electron-rebuild command deadlocks for some reason, let's just use normal npm rebuild (since we overrode the nodedir anyways)
+    npm rebuild --verbose
+
+    # remove most references to electron.headers
+    shopt -s globstar
+    rm -r node_modules/**/{*.target.mk,config.gypi,Makefile,Release/.deps}
+    shopt -u globstar
+
+    popd
+
+    cp -r ${electron.dist} electron-dist
+    chmod -R u+w electron-dist
+
+    pushd electron-dist
+    zip -0Xqr ../electron.zip .
+    popd
+
+    rm -r electron-dist
+
+    substituteInPlace static/node_modules/@electron/packager/dist/packager.js \
+      --replace-fail "await this.getElectronZipPath(downloadOpts)" "\"$(pwd)/electron.zip\""
+
+    cp -r static/node_modules resources/node_modules
+  '';
+
+  # electron-forge's console output is squeezed into one narrow column if unset
+  env.CI = "1";
+
+  yarnBuildScript = "release-electron";
+
+  installPhase = ''
+    runHook preInstall
+
+    # remove references to nodejs
+    find static/out/*/resources/app/node_modules -type f -executable -exec remove-references-to -t ${nodejs-slim} '{}' \;
+  ''
+  + lib.optionalString stdenv.hostPlatform.isLinux ''
+    install -Dm644 static/icons/logseq.png "$out/share/icons/hicolor/512x512/apps/logseq.png"
+
+    mkdir -p $out/share/logseq
+    cp -r static/out/*/{locales,resources{,.pak}} $out/share/logseq
+
+    makeWrapper ${lib.getExe electron} $out/bin/logseq \
+        --add-flags $out/share/logseq/resources/app \
+        --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true --wayland-text-input-version=3}}" \
+        --set-default LOCAL_GIT_DIRECTORY ${git} \
+        --inherit-argv0
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    mkdir -p $out/Applications
+    cp -r static/out/*/Logseq.app $out/Applications
+
+    wrapProgram $out/Applications/Logseq.app/Contents/MacOS/Logseq \
+      --set-default LOCAL_GIT_DIRECTORY ${git}
+
+    makeWrapper $out/Applications/Logseq.app/Contents/MacOS/Logseq $out/bin/logseq
+  ''
+  + ''
+    runHook postInstall
+  '';
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "Logseq OG";
+      desktopName = "Logseq OG";
+      exec = "logseq %U";
+      terminal = false;
+      icon = "logseq";
+      startupWMClass = "Logseq";
+      comment = "A privacy-first, open-source platform for knowledge management and collaboration.";
+      mimeTypes = [ "x-scheme-handler/logseq" ];
+      categories = [ "Utility" ];
+    })
+  ];
+
+  meta = {
+    description = "Privacy-first, open-source platform for knowledge management and collaboration";
+    homepage = "https://github.com/logseq/logseq-og";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ tomasajt ];
+    mainProgram = "logseq";
+    platforms = electron.meta.platforms;
+  };
+})
diff --git a/pkgs/by-name/lo/logseq/bump-better-sqlite3.patch b/pkgs/by-name/lo/logseq/bump-better-sqlite3.patch
deleted file mode 100644
index 782e3c3ff214..000000000000
--- a/pkgs/by-name/lo/logseq/bump-better-sqlite3.patch
+++ /dev/null
@@ -1,129 +0,0 @@
-diff --git a/resources/package.json b/resources/package.json
-index de39ccc..d42b7fb 100644
---- a/resources/package.json
-+++ b/resources/package.json
-@@ -25,7 +25,7 @@
-     "@logseq/rsapi": "0.0.92",
-     "@sentry/electron": "2.5.1",
-     "abort-controller": "3.0.0",
--    "better-sqlite3": "12.4.1",
-+    "better-sqlite3": "12.8.0",
-     "chokidar": "^3.5.1",
-     "command-exists": "1.2.9",
-     "diff-match-patch": "1.0.5",
-diff --git a/static/yarn.lock b/static/yarn.lock
-index 36b4476..4738ef9 100644
---- a/static/yarn.lock
-+++ b/static/yarn.lock
-@@ -1444,11 +1444,6 @@ ansi-regex@^5.0.1:
-   resolved "https://registry.yarnpkg.com/ansi-regex/-/ansi-regex-5.0.1.tgz#082cb2c89c9fe8659a311a53bd6a4dc5301db304"
-   integrity sha512-quJQXlTSUGL2LH9SUXo8VwsY4soanhgo6LNSm84E1LBcE8s3O0wpdiRzyR9z/ZZJMlMWv37qOOb9pdJlMUEKFQ==
- 
--ansi-regex@^6.0.1:
--  version "6.2.2"
--  resolved "https://registry.yarnpkg.com/ansi-regex/-/ansi-regex-6.2.2.tgz#60216eea464d864597ce2832000738a0589650c1"
--  integrity sha512-Bq3SmSpyFHaWjPk8If9yc6svM8c56dB5BAtW4Qbw5jHTwwXXcTLoRMkpDJp6VL0XzlWaCHTXrkFURMYmD0sLqg==
--
- ansi-styles@^4.0.0, ansi-styles@^4.1.0:
-   version "4.3.0"
-   resolved "https://registry.yarnpkg.com/ansi-styles/-/ansi-styles-4.3.0.tgz#edd803628ae71c04c85ae7a0906edad34b648937"
-@@ -1461,11 +1456,6 @@ ansi-styles@^6.0.0:
-   resolved "https://registry.yarnpkg.com/ansi-styles/-/ansi-styles-6.2.1.tgz#0e62320cf99c21afff3b3012192546aacbfb05c5"
-   integrity sha512-bN798gFfQX+viw3R7yrGWRqnrN2oRkEkUjjl4JNn4E8GxxbjtG3FbrEIIY3l8/hrwUwIeCZvi4QuOTP4MErVug==
- 
--ansi-styles@^6.2.1:
--  version "6.2.3"
--  resolved "https://registry.yarnpkg.com/ansi-styles/-/ansi-styles-6.2.3.tgz#c044d5dcc521a076413472597a1acb1f103c4041"
--  integrity sha512-4Dj6M28JB+oAH8kFkTLUo+a2jwOFkuqb3yucU0CANcRRUbxS0cP0nZYCGjcc3BNXwRIsUVmDGgzawme7zvJHvg==
--
- anymatch@~3.1.2:
-   version "3.1.3"
-   resolved "https://registry.yarnpkg.com/anymatch/-/anymatch-3.1.3.tgz#790c58b19ba1720a84205b57c618d5ad8524973e"
-@@ -1653,10 +1643,10 @@ baseline-browser-mapping@^2.8.25:
-   resolved "https://registry.yarnpkg.com/baseline-browser-mapping/-/baseline-browser-mapping-2.8.28.tgz#9ef511f5a7c19d74a94cafcbf951608398e9bdb3"
-   integrity sha512-gYjt7OIqdM0PcttNYP2aVrr2G0bMALkBaoehD4BuRGjAOtipg0b6wHg1yNL+s5zSnLZZrGHOw4IrND8CD+3oIQ==
- 
--better-sqlite3@12.4.1:
--  version "12.4.1"
--  resolved "https://registry.yarnpkg.com/better-sqlite3/-/better-sqlite3-12.4.1.tgz#f78df6c80530d1a0b750b538033e6199b7d30d26"
--  integrity sha512-3yVdyZhklTiNrtg+4WqHpJpFDd+WHTg2oM7UcR80GqL05AOV0xEJzc6qNvFYoEtE+hRp1n9MpN6/+4yhlGkDXQ==
-+better-sqlite3@12.8.0:
-+  version "12.8.0"
-+  resolved "https://registry.yarnpkg.com/better-sqlite3/-/better-sqlite3-12.8.0.tgz#ec9ccd4a426a35f3b9355c147af6c92a6ddd6862"
-+  integrity sha512-RxD2Vd96sQDjQr20kdP+F+dK/1OUNiVOl200vKBZY8u0vTwysfolF6Hq+3ZK2+h8My9YvZhHsF+RSGZW2VYrPQ==
-   dependencies:
-     bindings "^1.5.0"
-     prebuild-install "^7.1.1"
-@@ -3081,11 +3071,6 @@ get-caller-file@^2.0.5:
-   resolved "https://registry.yarnpkg.com/get-caller-file/-/get-caller-file-2.0.5.tgz#4f94412a82db32f36e3b0b9741f8a97feb031f7e"
-   integrity sha512-DyFP3BM/3YHTQOCUL/w0OZHR0lpKeGrxotcHWcqNEdnltqFwXVfhEBQ94eIo34AfQpo0rGki4cyIiftY06h2Fg==
- 
--get-east-asian-width@^1.3.0:
--  version "1.4.0"
--  resolved "https://registry.yarnpkg.com/get-east-asian-width/-/get-east-asian-width-1.4.0.tgz#9bc4caa131702b4b61729cb7e42735bc550c9ee6"
--  integrity sha512-QZjmEOC+IT1uk6Rx0sX22V6uHWVwbdbxf1faPqJ1QhLdGgsRGCZoyaQBm/piRdJy/D2um6hM1UP7ZEeQ4EkP+Q==
--
- get-folder-size@^2.0.1:
-   version "2.0.1"
-   resolved "https://registry.yarnpkg.com/get-folder-size/-/get-folder-size-2.0.1.tgz#3fe0524dd3bad05257ef1311331417bcd020a497"
-@@ -5201,13 +5186,14 @@ stream-buffers@~2.2.0:
-     is-fullwidth-code-point "^3.0.0"
-     strip-ansi "^6.0.1"
- 
--string-width@8.1.0, string-width@^4.1.0, string-width@^4.2.0, string-width@^4.2.3, string-width@^5.0.0, string-width@^5.1.2, string-width@^7.0.0:
--  version "8.1.0"
--  resolved "https://registry.yarnpkg.com/string-width/-/string-width-8.1.0.tgz#9e9fb305174947cf45c30529414b5da916e9e8d1"
--  integrity sha512-Kxl3KJGb/gxkaUMOjRsQ8IrXiGW75O4E3RPjFIINOVH8AMl2SQ/yWdTzWwF3FevIX9LcMAjJW+GRwAlAbTSXdg==
-+string-width@4.2.0, string-width@^4.1.0, string-width@^4.2.0, string-width@^4.2.3, string-width@^5.0.0, string-width@^5.1.2:
-+  version "4.2.0"
-+  resolved "https://registry.yarnpkg.com/string-width/-/string-width-4.2.0.tgz#952182c46cc7b2c313d1596e623992bd163b72b5"
-+  integrity sha512-zUz5JD+tgqtuDjMhwIg5uFVV3dtqZ9yQJlZVfq4I01/K5Paj5UHj7VyrQOJvzawSVlKpObApbfD0Ed6yJc+1eg==
-   dependencies:
--    get-east-asian-width "^1.3.0"
--    strip-ansi "^7.1.0"
-+    emoji-regex "^8.0.0"
-+    is-fullwidth-code-point "^3.0.0"
-+    strip-ansi "^6.0.0"
- 
- string_decoder@^1.1.1:
-   version "1.3.0"
-@@ -5223,12 +5209,12 @@ string_decoder@^1.1.1:
-   dependencies:
-     ansi-regex "^5.0.1"
- 
--strip-ansi@7.1.2, strip-ansi@^6.0.0, strip-ansi@^6.0.1, strip-ansi@^7.0.1, strip-ansi@^7.1.0:
--  version "7.1.2"
--  resolved "https://registry.yarnpkg.com/strip-ansi/-/strip-ansi-7.1.2.tgz#132875abde678c7ea8d691533f2e7e22bb744dba"
--  integrity sha512-gmBGslpoQJtgnMAvOVqGZpEz9dyoKTCzy2nfz/n8aIFhN/jCE/rCmcxabB6jOOHV+0WNnylOxaxBQPSvcWklhA==
-+strip-ansi@^6.0.0, strip-ansi@^6.0.1, strip-ansi@^7.0.1:
-+  version "6.0.1"
-+  resolved "https://registry.yarnpkg.com/strip-ansi/-/strip-ansi-6.0.1.tgz#9e26c63d30f53443e9489495b2105d37b67a85d9"
-+  integrity sha512-Y38VPSHcqkFrCpFnQ9vuSXmquuv5oXOKpGeT6aGrr3o3Gc9AlVa6JBfUSOCnbxGGZF+/0ooI7KrPuUSztUdU5A==
-   dependencies:
--    ansi-regex "^6.0.1"
-+    ansi-regex "^5.0.1"
- 
- strip-bom@^3.0.0:
-   version "3.0.0"
-@@ -5710,14 +5696,14 @@ word-wrap@^1.2.3:
-     string-width "^4.1.0"
-     strip-ansi "^6.0.0"
- 
--wrap-ansi@9.0.2, wrap-ansi@^6.2.0, wrap-ansi@^7.0.0, wrap-ansi@^8.0.1, wrap-ansi@^8.1.0:
--  version "9.0.2"
--  resolved "https://registry.yarnpkg.com/wrap-ansi/-/wrap-ansi-9.0.2.tgz#956832dea9494306e6d209eb871643bb873d7c98"
--  integrity sha512-42AtmgqjV+X1VpdOfyTGOYRi0/zsoLqtXQckTmqTeybT+BDIbM/Guxo7x3pE2vtpr1ok6xRqM9OpBe+Jyoqyww==
-+wrap-ansi@^6.2.0, wrap-ansi@^7.0.0, wrap-ansi@^8.0.1, wrap-ansi@^8.1.0:
-+  version "7.0.0"
-+  resolved "https://registry.yarnpkg.com/wrap-ansi/-/wrap-ansi-7.0.0.tgz#67e145cff510a6a6984bdf1152911d69d2eb9e43"
-+  integrity sha512-YVGIj2kamLSTxw6NsZjoBxfSwsn0ycdesmc4p+Q21c5zPuZ1pl+NfxVdxPtdHvmNVOQ6XSYG4AUtyt/Fi7D16Q==
-   dependencies:
--    ansi-styles "^6.2.1"
--    string-width "^7.0.0"
--    strip-ansi "^7.1.0"
-+    ansi-styles "^4.0.0"
-+    string-width "^4.1.0"
-+    strip-ansi "^6.0.0"
- 
- wrappy@1:
-   version "1.0.2"
diff --git a/pkgs/by-name/lo/logseq/bump-yauzl.patch b/pkgs/by-name/lo/logseq/bump-yauzl.patch
deleted file mode 100644
index bbb5118dc3e6..000000000000
--- a/pkgs/by-name/lo/logseq/bump-yauzl.patch
+++ /dev/null
@@ -1,61 +0,0 @@
-diff --git a/resources/package.json b/resources/package.json
-index d42b7fb..6e66826 100644
---- a/resources/package.json
-+++ b/resources/package.json
-@@ -60,6 +60,7 @@
-     "electron-forge-maker-appimage": "https://github.com/logseq/electron-forge-maker-appimage.git"
-   },
-   "resolutions": {
-+    "yauzl": "^3.3.1",
-     "**/electron": "38.4.0",
-     "**/node-abi": "4.14.0",
-     "**/node-gyp": "12.0.0",
-diff --git a/static/yarn.lock b/static/yarn.lock
-index 4738ef9..413dcd9 100644
---- a/static/yarn.lock
-+++ b/static/yarn.lock
-@@ -1729,11 +1729,6 @@ browserslist@^4.26.3:
-     node-releases "^2.0.27"
-     update-browserslist-db "^1.1.4"
- 
--buffer-crc32@~0.2.3:
--  version "0.2.13"
--  resolved "https://registry.yarnpkg.com/buffer-crc32/-/buffer-crc32-0.2.13.tgz#0d333e3f00eac50aa1454abd30ef8c2a5d9a7242"
--  integrity sha512-VO9Ht/+p3SN7SKWqcrgEzjGbRSJYTx+Q1pTQC0wrWqHx0vpJraQ6GtHx8tvcg1rlK1byhU5gccxgOgj7B0TDkQ==
--
- buffer-equal@^1.0.0:
-   version "1.0.1"
-   resolved "https://registry.yarnpkg.com/buffer-equal/-/buffer-equal-1.0.1.tgz#2f7651be5b1b3f057fcd6e7ee16cf34767077d90"
-@@ -2839,13 +2834,6 @@ fastq@^1.17.1, fastq@^1.6.0:
-   dependencies:
-     reusify "^1.0.4"
- 
--fd-slicer@~1.1.0:
--  version "1.1.0"
--  resolved "https://registry.yarnpkg.com/fd-slicer/-/fd-slicer-1.1.0.tgz#25c7c89cb1f9077f8891bbe61d8f390eae256f1e"
--  integrity sha512-cE1qsB/VwyQozZ+q1dGxR8LBYNZeofhEdUNGSMbQD3Gw2lAzX9Zb3uIU6Ebc/Fmyjo9AWWfnn0AUCHqtevs/8g==
--  dependencies:
--    pend "~1.2.0"
--
- fdir@^6.5.0:
-   version "6.5.0"
-   resolved "https://registry.yarnpkg.com/fdir/-/fdir-6.5.0.tgz#ed2ab967a331ade62f18d077dae192684d50d350"
-@@ -5771,13 +5759,12 @@ yargs@^17.0.1, yargs@^17.6.2:
-     y18n "^5.0.5"
-     yargs-parser "^21.1.1"
- 
--yauzl@^2.10.0:
--  version "2.10.0"
--  resolved "https://registry.yarnpkg.com/yauzl/-/yauzl-2.10.0.tgz#c7eb17c93e112cb1086fa6d8e51fb0667b79a5f9"
--  integrity sha512-p4a9I6X6nu6IhoGmBqAcbJy1mlC4j27vEPZX9F4L4/vZT3Lyq1VkFHw/V/PUcB9Buo+DG3iHkT0x3Qya58zc3g==
-+yauzl@^2.10.0, yauzl@^3.3.1:
-+  version "3.4.0"
-+  resolved "https://registry.yarnpkg.com/yauzl/-/yauzl-3.4.0.tgz#88b2a21455f37ca7dccf2eeb33bacb4392322719"
-+  integrity sha512-jIH9yLR9wqr0wOS0TpBvo/g/2UgZH5qePVbjgRliiF0BYvOZyaBknKsF+x9Iht0O6sqgnB93rCICdOZFecJuDw==
-   dependencies:
--    buffer-crc32 "~0.2.3"
--    fd-slicer "~1.1.0"
-+    pend "~1.2.0"
- 
- yocto-queue@^0.1.0:
-   version "0.1.0"
diff --git a/pkgs/by-name/lo/logseq/electron-forge-disable-signing.patch b/pkgs/by-name/lo/logseq/electron-forge-disable-signing.patch
deleted file mode 100644
index 8f4d118c93d7..000000000000
--- a/pkgs/by-name/lo/logseq/electron-forge-disable-signing.patch
+++ /dev/null
@@ -1,24 +0,0 @@
-diff --git a/resources/forge.config.js b/resources/forge.config.js
-index 5a349a2..f967102 100644
---- a/resources/forge.config.js
-+++ b/resources/forge.config.js
-@@ -13,19 +13,6 @@ module.exports = {
-         "schemes": "logseq"
-       }
-     ],
--    osxSign: {
--      identity: 'Developer ID Application: Tiansheng Qin',
--      'hardened-runtime': true,
--      entitlements: 'entitlements.plist',
--      'entitlements-inherit': 'entitlements.plist',
--      'signature-flags': 'library'
--    },
--    osxNotarize: {
--      tool: 'notarytool',
--      appleId: process.env['APPLE_ID'],
--      appleIdPassword: process.env['APPLE_ID_PASSWORD'],
--      teamId: process.env['APPLE_TEAM_ID']
--    },
-   },
-   makers: [
-     {
diff --git a/pkgs/by-name/lo/logseq/electron-forge-package-instead-of-make.patch b/pkgs/by-name/lo/logseq/electron-forge-package-instead-of-make.patch
deleted file mode 100644
index 480fedd2f18e..000000000000
--- a/pkgs/by-name/lo/logseq/electron-forge-package-instead-of-make.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/resources/package.json b/resources/package.json
-index 3445cbb..03927d4 100644
---- a/resources/package.json
-+++ b/resources/package.json
-@@ -10,7 +10,7 @@
-   "scripts": {
-     "electron:dev": "electron-forge start",
-     "electron:debug": "electron-forge start --inspect-electron",
--    "electron:make": "electron-forge make",
-+    "electron:make": "electron-forge package",
-     "electron:make-linux-arm64": "electron-forge make --platform=linux --arch=arm64",
-     "electron:make-macos-arm64": "electron-forge make --platform=darwin --arch=arm64",
-     "electron:publish:github": "electron-forge publish",
diff --git a/pkgs/by-name/lo/logseq/hardcode-git-paths.patch b/pkgs/by-name/lo/logseq/hardcode-git-paths.patch
deleted file mode 100644
index 3de53ab57baa..000000000000
--- a/pkgs/by-name/lo/logseq/hardcode-git-paths.patch
+++ /dev/null
@@ -1,98 +0,0 @@
-diff --git a/bb.edn b/bb.edn
-index 76e1ba1..43d2c73 100644
---- a/bb.edn
-+++ b/bb.edn
-@@ -4,8 +4,7 @@
-   {:mvn/version "0.10.0"}
-   logseq/bb-tasks
-   #_{:local/root "../bb-tasks"}
--  {:git/url "https://github.com/logseq/bb-tasks"
--   :git/sha "70d3edeb287f5cec7192e642549a401f7d6d4263"}
-+  {:local/root "@bb_tasks_src@"}
-   logseq/graph-parser
-   {:local/root "deps/graph-parser"}
-   org.clj-commons/digest
-diff --git a/deps.edn b/deps.edn
-index 9fb41e5..2b45436 100644
---- a/deps.edn
-+++ b/deps.edn
-@@ -11,8 +11,7 @@
-   cljs-bean/cljs-bean                   {:mvn/version "1.5.0"}
-   prismatic/dommy                       {:mvn/version "1.1.0"}
-   org.clojure/core.match                {:mvn/version "1.0.0"}
--  com.andrewmcveigh/cljs-time           {:git/url "https://github.com/logseq/cljs-time" ;; fork
--                                         :sha     "5704fbf48d3478eedcf24d458c8964b3c2fd59a9"}
-+  com.andrewmcveigh/cljs-time           {:local/root "@cljs_time_src@"}
-   cljs-drag-n-drop/cljs-drag-n-drop     {:mvn/version "0.1.0"}
-   cljs-http/cljs-http                   {:mvn/version "0.1.46"}
-   org.babashka/sci                      {:mvn/version "0.3.2"}
-diff --git a/deps/common/bb.edn b/deps/common/bb.edn
-index 3188222..1dba8a9 100644
---- a/deps/common/bb.edn
-+++ b/deps/common/bb.edn
-@@ -2,8 +2,7 @@
-  :deps
-  {logseq/bb-tasks
-   #_{:local/root "../../../bb-tasks"}
--  {:git/url "https://github.com/logseq/bb-tasks"
--   :git/sha "70d3edeb287f5cec7192e642549a401f7d6d4263"}}
-+  {:local/root "@bb_tasks_src@"}}
- 
-  :pods
-  {clj-kondo/clj-kondo {:version "2023.05.26"}}
-diff --git a/deps/db/bb.edn b/deps/db/bb.edn
-index 2bf0931..e3d5ea8 100644
---- a/deps/db/bb.edn
-+++ b/deps/db/bb.edn
-@@ -3,8 +3,7 @@
-  :deps
-  {logseq/bb-tasks
-   #_{:local/root "../../../bb-tasks"}
--  {:git/url "https://github.com/logseq/bb-tasks"
--   :git/sha "70d3edeb287f5cec7192e642549a401f7d6d4263"}}
-+  {:local/root "@bb_tasks_src@"}}
- 
-  :pods
-  {clj-kondo/clj-kondo {:version "2023.05.26"}}
-diff --git a/deps/graph-parser/bb.edn b/deps/graph-parser/bb.edn
-index 5093ff5..9cb7c54 100644
---- a/deps/graph-parser/bb.edn
-+++ b/deps/graph-parser/bb.edn
-@@ -2,8 +2,7 @@
-  :deps
-  {logseq/bb-tasks
-   #_{:local/root "../../../bb-tasks"}
--  {:git/url "https://github.com/logseq/bb-tasks"
--   :git/sha "70d3edeb287f5cec7192e642549a401f7d6d4263"}}
-+  {:local/root "@bb_tasks_src@"}}
-  
-  :pods
-  {clj-kondo/clj-kondo {:version "2023.05.26"}}
-diff --git a/deps/graph-parser/deps.edn b/deps/graph-parser/deps.edn
-index 4675c30..57abe35 100644
---- a/deps/graph-parser/deps.edn
-+++ b/deps/graph-parser/deps.edn
-@@ -1,8 +1,7 @@
- {:paths ["src"]
-  :deps
-  ;; External deps should be kept in sync with https://github.com/logseq/nbb-logseq/blob/main/bb.edn
-- {com.andrewmcveigh/cljs-time {:git/url "https://github.com/logseq/cljs-time" ;; fork
--                               :sha     "5704fbf48d3478eedcf24d458c8964b3c2fd59a9"}
-+ {com.andrewmcveigh/cljs-time {:local/root "@cljs_time_src@"}
-   ;; local deps
-   logseq/db                   {:local/root "../db"}
-   logseq/common               {:local/root "../common"}
-diff --git a/deps/publishing/bb.edn b/deps/publishing/bb.edn
-index 878757b..2fce25a 100644
---- a/deps/publishing/bb.edn
-+++ b/deps/publishing/bb.edn
-@@ -2,8 +2,7 @@
-  :deps
-  {logseq/bb-tasks
-   #_{:local/root "../../../bb-tasks"}
--  {:git/url "https://github.com/logseq/bb-tasks"
--   :git/sha "70d3edeb287f5cec7192e642549a401f7d6d4263"}}
-+  {:local/root "@bb_tasks_src@"}}
- 
-  :pods
-  {clj-kondo/clj-kondo {:version "2023.05.26"}}
diff --git a/pkgs/by-name/lo/logseq/package.nix b/pkgs/by-name/lo/logseq/package.nix
deleted file mode 100644
index 9eff3bf535ee..000000000000
--- a/pkgs/by-name/lo/logseq/package.nix
+++ /dev/null
@@ -1,305 +0,0 @@
-{
-  lib,
-  stdenv,
-  clang_20,
-
-  fetchFromGitHub,
-  fetchYarnDeps,
-  replaceVars,
-  writeShellScriptBin,
-
-  copyDesktopItems,
-  cctools,
-  clojure,
-  darwin,
-  makeDesktopItem,
-  makeWrapper,
-  nodejs-slim,
-  removeReferencesTo,
-  yarnBuildHook,
-  yarnConfigHook,
-  xcbuild,
-  zip,
-
-  electron_39,
-  git,
-}:
-
-let
-  electron = electron_39;
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "logseq";
-  version = "0.10.15";
-
-  src = fetchFromGitHub {
-    owner = "logseq";
-    repo = "logseq";
-    tag = finalAttrs.version;
-    hash = "sha256-knosNA2Gqy10Kr9HWnBdYNlV51zzgFuL8cdioVlAk0Q=";
-  };
-
-  patches = [
-    (replaceVars ./hardcode-git-paths.patch {
-      cljs_time_src = fetchFromGitHub {
-        owner = "logseq";
-        repo = "cljs-time";
-        rev = "5704fbf48d3478eedcf24d458c8964b3c2fd59a9";
-        hash = "sha256-IApL+SEm7AhbTN7J/1KiAKTx7rd53hchRh3jmPQ412g=";
-      };
-      bb_tasks_src = fetchFromGitHub {
-        owner = "logseq";
-        repo = "bb-tasks";
-        rev = "70d3edeb287f5cec7192e642549a401f7d6d4263";
-        hash = "sha256-xVJj5XCkqfaNjnhYZkuqTSJN0ry8UVMaN44r9pxggB0=";
-      };
-    })
-
-    ./electron-forge-package-instead-of-make.patch
-    ./electron-forge-disable-signing.patch
-
-    # bumps better-sqlite3 to work with electron 39+
-    # also fixes outdated yarn.lock
-    ./bump-better-sqlite3.patch
-
-    # zip extraction fails on newer nodejs versions without this fix
-    ./bump-yauzl.patch
-  ];
-
-  mavenRepo = stdenv.mkDerivation {
-    name = "logseq-${finalAttrs.version}-maven-deps";
-    inherit (finalAttrs) src patches;
-
-    nativeBuildInputs = [ clojure ];
-
-    buildPhase = ''
-      runHook preBuild
-
-      export HOME="$(mktemp -d)"
-      mkdir -p "$out"
-
-      # -P       -> resolve all normal deps
-      # -M:alias -> resolve extra-deps of the listed aliases
-      clj -Sdeps "{:mvn/local-repo \"$out\"}" -P -M:cljs
-
-      runHook postBuild
-    '';
-
-    # copied from buildMavenPackage
-    # keep only *.{pom,jar,sha1,nbm} and delete all ephemeral files with lastModified timestamps inside
-    installPhase = ''
-      runHook preInstall
-
-      find $out -type f \( \
-        -name \*.lastUpdated \
-        -o -name resolver-status.properties \
-        -o -name _remote.repositories \) \
-        -delete
-
-      runHook postInstall
-    '';
-
-    dontFixup = true;
-
-    outputHash = "sha256-gcq9zP5AQtpZU7sC9Oq3PkTj6uDo2NSShigkcuglV98=";
-    outputHashMode = "recursive";
-    outputHashAlgo = "sha256";
-  };
-
-  yarnOfflineCacheRoot = fetchYarnDeps {
-    name = "logseq-${finalAttrs.version}-yarn-deps-root";
-    inherit (finalAttrs) src patches;
-    hash = "sha256-xfAJ38shd92KdRfh/P7BH4eolZHQmzl4raoH1aZpGRk=";
-  };
-
-  # ./static and ./resources are combined into ./static by the build process
-  # ./static contains the lockfile and ./resources contains everything else
-  yarnOfflineCacheStaticResources = fetchYarnDeps {
-    name = "logseq-${finalAttrs.version}-yarn-deps-static-resources";
-    inherit (finalAttrs) src patches;
-    postPatch = "cd ./static";
-    hash = "sha256-TFisR5GwcKmuddGhe0i6rAmr2wDWzed/mXnxVGARYK0=";
-  };
-
-  yarnOfflineCacheAmplify = fetchYarnDeps {
-    name = "logseq-${finalAttrs.version}-yarn-deps-amplify";
-    inherit (finalAttrs) src patches;
-    postPatch = "cd ./packages/amplify";
-    hash = "sha256-IOhSwIf5goXCBDGHCqnsvWLf3EUPqq75xfQg55snIp4=";
-  };
-
-  yarnOfflineCacheTldraw = fetchYarnDeps {
-    name = "logseq-${finalAttrs.version}-yarn-deps-tldraw";
-    inherit (finalAttrs) src patches;
-    postPatch = "cd ./tldraw";
-    hash = "sha256-CtMl3MPlyO5nWfFhCC1SLb/+1HUM3YfFATAPqJg3rUo=";
-  };
-
-  strictDeps = true;
-
-  nativeBuildInputs =
-    let
-      clojureWithCache = writeShellScriptBin "clojure" ''
-        exec ${lib.getExe' clojure "clojure"} -Sdeps '{:mvn/local-repo "${finalAttrs.mavenRepo}"}' "$@"
-      '';
-
-      # the build process runs `git describe --long --always --dirty`
-      fakeGit = writeShellScriptBin "git" ''
-        echo "${finalAttrs.src.rev or finalAttrs.version}@nixpkgs"
-      '';
-    in
-    [
-      clojureWithCache
-      copyDesktopItems
-      fakeGit
-      makeWrapper
-      nodejs-slim
-      nodejs-slim.npm
-      (nodejs-slim.python.withPackages (ps: [ ps.setuptools ]))
-      removeReferencesTo
-      yarnBuildHook
-      yarnConfigHook
-      zip
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      cctools
-      darwin.autoSignDarwinBinariesHook
-      xcbuild
-      clang_20 # newer clang breaks node-addon-api on darwin
-    ];
-
-  # we'll run the hook manually multiple times
-  dontYarnInstallDeps = true;
-
-  env.ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
-
-  postConfigure = ''
-    yarnOfflineCache="$yarnOfflineCacheRoot" yarnConfigHook
-
-    cp resources/package.json static/package.json
-    pushd static
-    yarnOfflineCache="$yarnOfflineCacheStaticResources" yarnConfigHook
-    popd
-
-    pushd packages/amplify
-    yarnOfflineCache="$yarnOfflineCacheAmplify" yarnConfigHook
-    popd
-
-    pushd tldraw
-    cp yarn.lock apps/tldraw-logseq/yarn.lock
-    yarnOfflineCache="$yarnOfflineCacheTldraw" yarnConfigHook
-    pushd apps/tldraw-logseq
-    yarnOfflineCache="$yarnOfflineCacheTldraw" yarnConfigHook
-    popd
-    popd
-
-    # this has to be done after everything is set up, because for some reason
-    # the shebangs somehow get unpatched... I don't know why...
-    patchShebangs node_modules
-    patchShebangs static/node_modules
-    patchShebangs packages/amplify/node_modules
-    patchShebangs tldraw/node_modules
-    patchShebangs tldraw/apps/tldraw-logseq/node_modules
-
-    yarn --offline --cwd tldraw postinstall
-
-    export npm_config_nodedir=${nodejs-slim}
-    pushd packages/amplify
-    npm rebuild --verbose
-    popd
-
-    export npm_config_nodedir=${electron.headers}
-
-    pushd static
-
-    # we want to use our own git, don't try downloading it
-    substituteInPlace node_modules/dugite/package.json \
-      --replace-fail '"postinstall"' '"_postinstall"'
-
-    # this doesn't seem to build with electron.headers
-    rm node_modules/macos-alias/binding.gyp
-
-    # the electron-rebuild command deadlocks for some reason, let's just use normal npm rebuild (since we overrode the nodedir anyways)
-    npm rebuild --verbose
-
-    # remove most references to electron.headers
-    shopt -s globstar
-    rm -r node_modules/**/{*.target.mk,config.gypi,Makefile,Release/.deps}
-    shopt -u globstar
-
-    popd
-
-    cp -r ${electron.dist} electron-dist
-    chmod -R u+w electron-dist
-
-    pushd electron-dist
-    zip -0Xqr ../electron.zip .
-    popd
-
-    rm -r electron-dist
-
-    substituteInPlace static/node_modules/@electron/packager/dist/packager.js \
-      --replace-fail "await this.getElectronZipPath(downloadOpts)" "\"$(pwd)/electron.zip\""
-
-    cp -r static/node_modules resources/node_modules
-  '';
-
-  # electron-forge's console output is squeezed into one narrow column if unset
-  env.CI = "1";
-
-  yarnBuildScript = "release-electron";
-
-  installPhase = ''
-    runHook preInstall
-
-    # remove references to nodejs
-    find static/out/*/resources/app/node_modules -type f -executable -exec remove-references-to -t ${nodejs-slim} '{}' \;
-  ''
-  + lib.optionalString stdenv.hostPlatform.isLinux ''
-    install -Dm644 static/icons/logseq.png "$out/share/icons/hicolor/512x512/apps/logseq.png"
-
-    mkdir -p $out/share/logseq
-    cp -r static/out/*/{locales,resources{,.pak}} $out/share/logseq
-
-    makeWrapper ${lib.getExe electron} $out/bin/logseq \
-        --add-flags $out/share/logseq/resources/app \
-        --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true --wayland-text-input-version=3}}" \
-        --set-default LOCAL_GIT_DIRECTORY ${git} \
-        --inherit-argv0
-  ''
-  + lib.optionalString stdenv.hostPlatform.isDarwin ''
-    mkdir -p $out/Applications
-    cp -r static/out/*/Logseq.app $out/Applications
-
-    wrapProgram $out/Applications/Logseq.app/Contents/MacOS/Logseq \
-      --set-default LOCAL_GIT_DIRECTORY ${git}
-
-    makeWrapper $out/Applications/Logseq.app/Contents/MacOS/Logseq $out/bin/logseq
-  ''
-  + ''
-    runHook postInstall
-  '';
-
-  desktopItems = [
-    (makeDesktopItem {
-      name = "Logseq";
-      desktopName = "Logseq";
-      exec = "logseq %U";
-      terminal = false;
-      icon = "logseq";
-      startupWMClass = "Logseq";
-      comment = "A privacy-first, open-source platform for knowledge management and collaboration.";
-      mimeTypes = [ "x-scheme-handler/logseq" ];
-      categories = [ "Utility" ];
-    })
-  ];
-
-  meta = {
-    description = "Privacy-first, open-source platform for knowledge management and collaboration";
-    homepage = "https://github.com/logseq/logseq";
-    license = lib.licenses.agpl3Only;
-    maintainers = with lib.maintainers; [ tomasajt ];
-    mainProgram = "logseq";
-    platforms = electron.meta.platforms;
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index ff1955159be6..48c0cc1a0a11 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1458,6 +1458,7 @@ mapAliases {
   log4j-vuln-scanner = throw "'log4j-vuln-scanner' has been removed, as it was unmaintained upstream and no longer relevant given that the Log4Shell vulnerability has been fixed."; # Added 2025-11-15
   log4jcheck = throw "'log4jcheck' has been removed, as it was unmaintained upstream and no longer relevant given that the Log4Shell vulnerability has been fixed."; # Added 2025-11-15
   log4shell-detector = throw "'log4shell-detector' has been removed, as it was unmaintained upstream and no longer relevant given that the Log4Shell vulnerability has been fixed."; # Added 2025-11-15
+  logseq = warnAlias "'logseq' has been renamed to 'logseq-og'" logseq-og; # Added 2026-07-28
   lowPrio = warnAlias "'lowPrio' has been removed from pkgs, use `lib.lowPrio` instead" lib.lowPrio; # Added 2025-10-30
   LPCNet = throw "'LPCNet' has been renamed to/replaced by 'lpcnet'"; # Converted to throw 2025-10-27
   lttv = throw "'lttv' has been removed, as it is broken and unmaintained. Upstream suggests using 'tracecompass' or 'babeltrace2' instead"; # Added 2026-05-04
