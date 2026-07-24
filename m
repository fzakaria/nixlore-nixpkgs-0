From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/28] nodejs_24: preserve filename assertions on UTF-8-only filesystems
Date: Fri, 24 Jul 2026 02:02:43 +0000
Message-ID: <545092.patch.fc3a8aa3134d@nixpkgs.nixlore.dev>
In-Reply-To: <545092@nixpkgs.nixlore.dev>
References: <545092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545092/commits/fc3a8aa3134dcaf37034c81cc94282e0bf5fb9f9
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Retain the pure URL assertions and skip the filesystem portion when creating the non-UTF-8 filename fails with EILSEQ.

Assisted-by: Codex
---
 .../web/nodejs/non-utf8-filenames.patch       | 41 +++++++++++++++++++
 pkgs/development/web/nodejs/v24.nix           |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/web/nodejs/non-utf8-filenames.patch

diff --git a/pkgs/development/web/nodejs/non-utf8-filenames.patch b/pkgs/development/web/nodejs/non-utf8-filenames.patch
new file mode 100644
index 000000000000..8dd589bcc2e2
--- /dev/null
+++ b/pkgs/development/web/nodejs/non-utf8-filenames.patch
@@ -0,0 +1,41 @@
+--- a/test/parallel/test-fileurltopathbuffer.js
++++ b/test/parallel/test-fileurltopathbuffer.js
+@@ -55,15 +55,24 @@
+   name: 'URIError',
+ });
+ 
+-writeFileSync(testPathBuffer, 'test');
+-assert.ok(existsSync(testPathBuffer));
+-
+ // Using fileURLToPath fails because the URL contains non-Unicode
+ // percent-encoded characters.
+ assert.throws(() => existsSync(fileURLToPath(testPath)), {
+   name: 'URIError',
+ });
+ 
++assert.deepStrictEqual(fileURLToPathBuffer(testPath), testPathBuffer);
++
++try {
++  writeFileSync(testPathBuffer, 'test');
++} catch (e) {
++  if (e.code === 'EILSEQ') {
++    common.skip('Filesystem does not support non-UTF8 filenames');
++  }
++  throw e;
++}
++assert.ok(existsSync(testPathBuffer));
++
+ // This variation succeeds because the URL is converted to a buffer
+ // without trying to interpret the percent-encoded characters.
+ assert.ok(existsSync(fileURLToPathBuffer(testPath)));
+--- a/test/parallel/test-fs-readdir-ucs2.js
++++ b/test/parallel/test-fs-readdir-ucs2.js
+@@ -18,7 +18,7 @@
+ try {
+   fs.closeSync(fs.openSync(fullpath, 'w+'));
+ } catch (e) {
+-  if (e.code === 'EINVAL')
++  if (e.code === 'EINVAL' || e.code === 'EILSEQ')
+     common.skip('test requires filesystem that supports UCS2');
+   throw e;
+ }
diff --git a/pkgs/development/web/nodejs/v24.nix b/pkgs/development/web/nodejs/v24.nix
index 5bacd4f2428f..759628b81ba2 100644
--- a/pkgs/development/web/nodejs/v24.nix
+++ b/pkgs/development/web/nodejs/v24.nix
@@ -49,6 +49,8 @@ buildNodejs {
       ./use-correct-env-in-tests.patch
       ./bin-sh-node-run-v22.patch
       ./use-nix-codesign.patch
+      # Preserve URL conversion checks on filesystems that reject non-UTF8 names.
+      ./non-utf8-filenames.patch
     ]
     ++ gypPatches
     ++ lib.optionals (!stdenv.buildPlatform.isDarwin) [
