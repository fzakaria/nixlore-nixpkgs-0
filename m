From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] cheating-daddy: fix build with newer nodejs versions by bumping yauzl
Date: Mon, 29 Jun 2026 15:11:59 +0000
Message-ID: <536698.patch.248458fa2464@nixpkgs.nixlore.dev>
In-Reply-To: <536698@nixpkgs.nixlore.dev>
References: <536698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536698/commits/248458fa246474eb10bcc2f200386f68ac5412d6
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c7386cb78434dc08ab4c83c662be0b484fd89f4c)
---
 .../ch/cheating-daddy/bump-yauzl.patch        | 73 +++++++++++++++++++
 pkgs/by-name/ch/cheating-daddy/package.nix    |  7 +-
 2 files changed, 79 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/ch/cheating-daddy/bump-yauzl.patch

diff --git a/pkgs/by-name/ch/cheating-daddy/bump-yauzl.patch b/pkgs/by-name/ch/cheating-daddy/bump-yauzl.patch
new file mode 100644
index 000000000000..e9f951489e86
--- /dev/null
+++ b/pkgs/by-name/ch/cheating-daddy/bump-yauzl.patch
@@ -0,0 +1,73 @@
+diff --git a/package-lock.json b/package-lock.json
+index 044aa5b..45ebc08 100644
+--- a/package-lock.json
++++ b/package-lock.json
+@@ -2390,16 +2390,6 @@
+                 "ieee754": "^1.1.13"
+             }
+         },
+-        "node_modules/buffer-crc32": {
+-            "version": "0.2.13",
+-            "resolved": "https://registry.npmjs.org/buffer-crc32/-/buffer-crc32-0.2.13.tgz",
+-            "integrity": "sha512-VO9Ht/+p3SN7SKWqcrgEzjGbRSJYTx+Q1pTQC0wrWqHx0vpJraQ6GtHx8tvcg1rlK1byhU5gccxgOgj7B0TDkQ==",
+-            "dev": true,
+-            "license": "MIT",
+-            "engines": {
+-                "node": "*"
+-            }
+-        },
+         "node_modules/buffer-equal-constant-time": {
+             "version": "1.0.1",
+             "resolved": "https://registry.npmjs.org/buffer-equal-constant-time/-/buffer-equal-constant-time-1.0.1.tgz",
+@@ -4372,16 +4362,6 @@
+                 "reusify": "^1.0.4"
+             }
+         },
+-        "node_modules/fd-slicer": {
+-            "version": "1.1.0",
+-            "resolved": "https://registry.npmjs.org/fd-slicer/-/fd-slicer-1.1.0.tgz",
+-            "integrity": "sha512-cE1qsB/VwyQozZ+q1dGxR8LBYNZeofhEdUNGSMbQD3Gw2lAzX9Zb3uIU6Ebc/Fmyjo9AWWfnn0AUCHqtevs/8g==",
+-            "dev": true,
+-            "license": "MIT",
+-            "dependencies": {
+-                "pend": "~1.2.0"
+-            }
+-        },
+         "node_modules/filename-reserved-regex": {
+             "version": "2.0.0",
+             "resolved": "https://registry.npmjs.org/filename-reserved-regex/-/filename-reserved-regex-2.0.0.tgz",
+@@ -8633,14 +8613,16 @@
+             }
+         },
+         "node_modules/yauzl": {
+-            "version": "2.10.0",
+-            "resolved": "https://registry.npmjs.org/yauzl/-/yauzl-2.10.0.tgz",
+-            "integrity": "sha512-p4a9I6X6nu6IhoGmBqAcbJy1mlC4j27vEPZX9F4L4/vZT3Lyq1VkFHw/V/PUcB9Buo+DG3iHkT0x3Qya58zc3g==",
++            "version": "3.4.0",
++            "resolved": "https://registry.npmjs.org/yauzl/-/yauzl-3.4.0.tgz",
++            "integrity": "sha512-jIH9yLR9wqr0wOS0TpBvo/g/2UgZH5qePVbjgRliiF0BYvOZyaBknKsF+x9Iht0O6sqgnB93rCICdOZFecJuDw==",
+             "dev": true,
+             "license": "MIT",
+             "dependencies": {
+-                "buffer-crc32": "~0.2.3",
+-                "fd-slicer": "~1.1.0"
++                "pend": "~1.2.0"
++            },
++            "engines": {
++                "node": ">=12"
+             }
+         },
+         "node_modules/yocto-queue": {
+diff --git a/package.json b/package.json
+index 369f312..51b8563 100644
+--- a/package.json
++++ b/package.json
+@@ -42,5 +42,8 @@
+         "@electron/fuses": "^1.8.0",
+         "@reforged/maker-appimage": "^5.0.0",
+         "electron": "^30.0.5"
++    },
++    "overrides": {
++        "yauzl": "^3.3.1"
+     }
+ }
diff --git a/pkgs/by-name/ch/cheating-daddy/package.nix b/pkgs/by-name/ch/cheating-daddy/package.nix
index 0cbace76118f..eaebe9439954 100644
--- a/pkgs/by-name/ch/cheating-daddy/package.nix
+++ b/pkgs/by-name/ch/cheating-daddy/package.nix
@@ -22,7 +22,12 @@ buildNpmPackage (finalAttrs: {
     hash = "sha256-/xH3tBnZAnDr/EbewtJc0WpBirW1Obn6tka7NP0ovAc=";
   };
 
-  npmDepsHash = "sha256-xoZ/qz7fGw858GsITkx/ag0FeeL4zcXh32qwb+OTLbg=";
+  patches = [
+    # zip extraction fails on newer nodejs versions without this fix
+    ./bump-yauzl.patch
+  ];
+
+  npmDepsHash = "sha256-p26yEuIiK7baeAxf06E+cmuzl45NS2WOmWNeFfTplQA=";
 
   nativeBuildInputs = [
     copyDesktopItems
