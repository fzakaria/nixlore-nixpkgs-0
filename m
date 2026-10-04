From: "staticdev" <staticdev-support@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aurral: 2.9.1 -> 2.10.0
Date: Sun, 04 Oct 2026 21:23:18 +0000
Message-ID: <570290.patch.3a8444ad9cfd@nixpkgs.nixlore.dev>
In-Reply-To: <570290@nixpkgs.nixlore.dev>
References: <570290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570290/commits/3a8444ad9cfd33fa09f8ba8f6a125218a60a4917
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0d2e39cbaf944281134c517e8b034c4baf74cc7c)
---
 pkgs/by-name/au/aurral/package.json.patch |  2 +-
 pkgs/by-name/au/aurral/package.nix        | 30 ++++++++++++++++-------
 2 files changed, 22 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/au/aurral/package.json.patch b/pkgs/by-name/au/aurral/package.json.patch
index 2ce732affad2..b8944adccce7 100644
--- a/pkgs/by-name/au/aurral/package.json.patch
+++ b/pkgs/by-name/au/aurral/package.json.patch
@@ -7,7 +7,7 @@ index 5e1328e5..0f289597 100644
    "private": true,
    "type": "module",
 -  "engines": {
--    "node": "22.23.x"
+-    "node": "26.8.x"
 -  },
 +  "files": ["backend/*", "frontend/dist/*", "lib/*"],
    "workspaces": [
diff --git a/pkgs/by-name/au/aurral/package.nix b/pkgs/by-name/au/aurral/package.nix
index b2780300bcf2..ceb17c9bf615 100644
--- a/pkgs/by-name/au/aurral/package.nix
+++ b/pkgs/by-name/au/aurral/package.nix
@@ -5,6 +5,7 @@
   gitMinimal,
   nix-update-script,
   nodejs_26,
+  python3,
   sqlite,
   ffmpeg,
   yt-dlp,
@@ -16,9 +17,12 @@
   nixosTests,
 }:
 
+let
+  matcherPython = python3.withPackages (ps: [ ps.beets ]);
+in
 buildNpmPackage (finalAttrs: {
   pname = "aurral";
-  version = "2.9.1";
+  version = "2.10.0";
 
   __structuredAttrs = true;
 
@@ -26,27 +30,34 @@ buildNpmPackage (finalAttrs: {
     owner = "lklynet";
     repo = "aurral";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-HiOcDvp+ZZozWPEoou0UJFsZAoql89q2WVZaj7fgVrs=";
+    hash = "sha256-PNTcFtP9ajEBi3X7oofdsm5K0bN9T4MlMYA0+srFqgs=";
   };
 
   # Specifies files to package leveraging npm & nix hooks. Not used by upstream.
-  # Remove engine constraint not matching upstream dockerfile.
   patches = [
     ./package.json.patch
   ];
 
-  # https://github.com/lklynet/aurral/pull/873
+  # patch needed for upstream test issues and pinned Beets version that is being deprecated see https://github.com/lklynet/aurral/pull/937
+  # TODO: remove recovery test patch after merging https://github.com/lklynet/aurral/pull/951
   postPatch = ''
-    # Keep automatic ports above Fetch's highest blocked port (10080).
-    substituteInPlace .tests/helpers/backendTestHarness.js \
-      --replace-fail '4100 + Math.floor(Math.random() * 1000)' \
-      '11000 + Math.floor(Math.random() * 1000)'
+    substituteInPlace backend/services/trackMatching/beetsClient.js \
+      --replace-fail 'const PINNED_BEETS_VERSION = "2.14.0";' \
+      'const PINNED_BEETS_VERSION = "${python3.pkgs.beets.version}";'
+    substituteInPlace .tests/track-matching/beets-client.test.js \
+      --replace-fail 'assert.equal(status.error.required, "2.14.0");' \
+      'assert.equal(status.error.required, "${python3.pkgs.beets.version}");'
+    substituteInPlace .tests/honker/background-worker-recovery.test.js \
+      --replace-fail '  assert.equal(registry?.inFlightActive, undefined);' \
+      '  assert.equal(registry?.inFlightActive, undefined); queue.cancel(jobId);'
   '';
 
-  npmDepsHash = "sha256-NVz5eqDDtMBKiTDl3aX0pHBYGTcYal8lmCf8mbKu31I=";
+  npmDepsFetcherVersion = 2;
+  npmDepsHash = "sha256-8GmWzjja+SYIkJa+VqkA0nmY10B/bjq7i2RR8qZBofo=";
 
   nodejs = nodejs_26;
 
+  env.AURRAL_MATCHER_PYTHON = "${matcherPython}/bin/python";
   env.VITE_APP_VERSION = finalAttrs.version;
   env.LD_LIBRARY_PATH = lib.makeLibraryPath [ sqlite ];
   env.FONTCONFIG_FILE = makeFontsConf {
@@ -103,6 +114,7 @@ buildNpmPackage (finalAttrs: {
       ]
     }\''${PATH:+:}\$PATH
     export FONTCONFIG_FILE=${finalAttrs.env.FONTCONFIG_FILE}
+    export AURRAL_MATCHER_PYTHON=${matcherPython}/bin/python
     export APP_VERSION=${finalAttrs.version}
     export NODE_ENV=production
     case "\$1" in
