From: "Guillaume Girol" <symphorien+git@xlumurb.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zap-chip: 2026.02.26 -> 2026.05.21
Date: Sat, 30 May 2026 20:53:33 +0000
Message-ID: <526127.patch.880a1ba0187a@nixpkgs.nixlore.dev>
In-Reply-To: <526127@nixpkgs.nixlore.dev>
References: <526127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526127/commits/880a1ba0187a2616ce1664da6ed6149cbcf498a0
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/za/zap-chip/package.nix          |  7 ++-
 .../za/zap-chip/universal-npm-lock.patch      | 56 ++++++++++---------
 2 files changed, 33 insertions(+), 30 deletions(-)

diff --git a/pkgs/by-name/za/zap-chip/package.nix b/pkgs/by-name/za/zap-chip/package.nix
index 6602468b5aa9..5ac7bcc71a92 100644
--- a/pkgs/by-name/za/zap-chip/package.nix
+++ b/pkgs/by-name/za/zap-chip/package.nix
@@ -9,16 +9,16 @@
 
 buildNpmPackage rec {
   pname = "zap-chip";
-  version = "2026.02.26";
+  version = "2026.05.21";
 
   src = fetchFromGitHub {
     owner = "project-chip";
     repo = "zap";
     rev = "v${version}";
-    hash = "sha256-iAubYY/gFVjqNGnI8PIv3twc5j/8a46ycAiaZ7nw1VY=";
+    hash = "sha256-rX8WTaQQbVWlabMEvv5SCalxy0XmB5jFpCk1uQCbunM=";
   };
 
-  npmDepsHash = "sha256-SIworjSX2SLiNA2Oshvem0mOW795WkbHWP8WFD9yp8g=";
+  npmDepsHash = "sha256-R95ljHvKPGyJh3tlWI1feo9HVE7abPLVLzScqReJBPw=";
 
   env.ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
   env.CYPRESS_INSTALL_BINARY = "0";
@@ -27,6 +27,7 @@ buildNpmPackage rec {
     # The release's package-lock.json file is not universal. It misses
     # architecture-related packages, caused by an NPM bug. Add these to the
     # lock otherwise `npm ci` complains.
+    # Regenerate the patch by `npm install --package-lock-only`
     # https://github.com/npm/cli/issues/8805
     ./universal-npm-lock.patch
     # the build system creates a file `.version.json` from a git command
diff --git a/pkgs/by-name/za/zap-chip/universal-npm-lock.patch b/pkgs/by-name/za/zap-chip/universal-npm-lock.patch
index ef97b5372d22..595e990acdef 100644
--- a/pkgs/by-name/za/zap-chip/universal-npm-lock.patch
+++ b/pkgs/by-name/za/zap-chip/universal-npm-lock.patch
@@ -1,33 +1,8 @@
 diff --git a/package-lock.json b/package-lock.json
-index 3034c5e47fdd..b6cf9a9995b9 100644
+index cb7db10b..10a4b683 100644
 --- a/package-lock.json
 +++ b/package-lock.json
-@@ -81,20 +81,20 @@
-         "eslint-plugin-vue": "^9.27.0",
-         "eslint-webpack-plugin": "^4.2.0",
-         "folder-hash": "^4.0.1",
--        "husky": "^9.1.7",
-+        "husky": "9.1.7",
-         "is-reachable": "^5.2.1",
-         "jest": "^29.2.2",
-         "jest-junit": "^16.0.0",
-         "jest-sonar-reporter": "^2.0.0",
--        "jsdoc": "^4.0.5",
-+        "jsdoc": "4.0.5",
-         "jsdoc-to-markdown": "^8.0.3",
-         "license-checker": "^25.0.1",
-         "node-7z": "^3.0.0",
-         "node-gyp": "^10.2.0",
-         "nodejs-file-downloader": "^4.9.3",
-         "octokit": "^1.7.2",
--        "prettier": "^3.6.2",
--        "pretty-quick": "^4.2.2",
-+        "prettier": "3.6.2",
-+        "pretty-quick": "4.2.2",
-         "sonar-scanner": "^3.1.0",
-         "test-utils": "^1.1.1",
-         "typescript": "4.6",
-@@ -6071,6 +6071,246 @@
+@@ -6116,6 +6116,273 @@
          }
        }
      },
@@ -99,6 +74,9 @@ index 3034c5e47fdd..b6cf9a9995b9 100644
 +        "arm"
 +      ],
 +      "dev": true,
++      "libc": [
++        "glibc"
++      ],
 +      "license": "MIT",
 +      "optional": true,
 +      "os": [
@@ -114,6 +92,9 @@ index 3034c5e47fdd..b6cf9a9995b9 100644
 +        "arm"
 +      ],
 +      "dev": true,
++      "libc": [
++        "musl"
++      ],
 +      "license": "MIT",
 +      "optional": true,
 +      "os": [
@@ -129,6 +110,9 @@ index 3034c5e47fdd..b6cf9a9995b9 100644
 +        "arm64"
 +      ],
 +      "dev": true,
++      "libc": [
++        "glibc"
++      ],
 +      "license": "MIT",
 +      "optional": true,
 +      "os": [
@@ -144,6 +128,9 @@ index 3034c5e47fdd..b6cf9a9995b9 100644
 +        "arm64"
 +      ],
 +      "dev": true,
++      "libc": [
++        "musl"
++      ],
 +      "license": "MIT",
 +      "optional": true,
 +      "os": [
@@ -159,6 +146,9 @@ index 3034c5e47fdd..b6cf9a9995b9 100644
 +        "ppc64"
 +      ],
 +      "dev": true,
++      "libc": [
++        "glibc"
++      ],
 +      "license": "MIT",
 +      "optional": true,
 +      "os": [
@@ -174,6 +164,9 @@ index 3034c5e47fdd..b6cf9a9995b9 100644
 +        "riscv64"
 +      ],
 +      "dev": true,
++      "libc": [
++        "glibc"
++      ],
 +      "license": "MIT",
 +      "optional": true,
 +      "os": [
@@ -189,6 +182,9 @@ index 3034c5e47fdd..b6cf9a9995b9 100644
 +        "s390x"
 +      ],
 +      "dev": true,
++      "libc": [
++        "glibc"
++      ],
 +      "license": "MIT",
 +      "optional": true,
 +      "os": [
@@ -204,6 +200,9 @@ index 3034c5e47fdd..b6cf9a9995b9 100644
 +        "x64"
 +      ],
 +      "dev": true,
++      "libc": [
++        "glibc"
++      ],
 +      "license": "MIT",
 +      "optional": true,
 +      "os": [
@@ -219,6 +218,9 @@ index 3034c5e47fdd..b6cf9a9995b9 100644
 +        "x64"
 +      ],
 +      "dev": true,
++      "libc": [
++        "musl"
++      ],
 +      "license": "MIT",
 +      "optional": true,
 +      "os": [
