From: "Silvan Mosberger" <silvan.mosberger@moduscreate.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gjs: Skip umlaut test that fails on ZFS
Date: Tue, 22 Jul 2025 22:11:45 +0000
Message-ID: <427579.patch.15772822901d@nixpkgs.nixlore.dev>
In-Reply-To: <427579@nixpkgs.nixlore.dev>
References: <427579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427579/commits/15772822901d7bceaaeea7e3c38920d092726c73
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gj/gjs/disable-umlaut-test.patch | 13 +++++++++++++
 pkgs/by-name/gj/gjs/package.nix               |  6 ++++++
 2 files changed, 19 insertions(+)
 create mode 100644 pkgs/by-name/gj/gjs/disable-umlaut-test.patch

diff --git a/pkgs/by-name/gj/gjs/disable-umlaut-test.patch b/pkgs/by-name/gj/gjs/disable-umlaut-test.patch
new file mode 100644
index 000000000000..b4f4be0f16aa
--- /dev/null
+++ b/pkgs/by-name/gj/gjs/disable-umlaut-test.patch
@@ -0,0 +1,13 @@
+diff --git a/installed-tests/js/testGIMarshalling.js b/installed-tests/js/testGIMarshalling.js
+index b94aa7c8..8f79fe71 100644
+--- a/installed-tests/js/testGIMarshalling.js
++++ b/installed-tests/js/testGIMarshalling.js
+@@ -2931,7 +2931,7 @@ describe('Filename tests', function () {
+     });
+ 
+     it('various types of path existing', function () {
+-        const paths = ['foo-2', 'öäü-3'];
++        const paths = ['foo-2'];
+         for (const path of paths) {
+             const file = workdir.get_child(path);
+             const stream = file.create(Gio.FileCreateFlags.NONE, null);
diff --git a/pkgs/by-name/gj/gjs/package.nix b/pkgs/by-name/gj/gjs/package.nix
index 5c38bc00413f..073749bb218f 100644
--- a/pkgs/by-name/gj/gjs/package.nix
+++ b/pkgs/by-name/gj/gjs/package.nix
@@ -64,6 +64,12 @@ stdenv.mkDerivation (finalAttrs: {
     # Disable introspection test in installed tests
     # (minijasmine:1317): GLib-GIO-WARNING **: 17:33:39.556: Error creating IO channel for /proc/self/mountinfo: No such file or directory (g-io-error-quark, 1)
     ./disable-introspection-test.patch
+
+    # The reason is unclear, but a test that creates a file named "öäü-3" fails only on ZFS filesystems:
+    # 24/78 gjs:JS / GIMarshalling  FAIL  0.59s  726/727 subtests passed
+    # not ok 796 Filename tests various types of path existing
+    # Message: Error opening file “/build/.UGHEA3/öäü-3”: Invalid or incomplete multibyte or wide character in /build/gjs-1.84.2/build/../installed-tests/js/testGIMarshalling.js (line 2937)
+    ./disable-umlaut-test.patch
   ];
 
   nativeBuildInputs =
