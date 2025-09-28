From: "Stefano Mazzucco" <stefano@curso.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] docutils: fix false positive test failure
Date: Sun, 28 Sep 2025 08:17:03 +0000
Message-ID: <446852.patch.4fa472393267@nixpkgs.nixlore.dev>
In-Reply-To: <446852@nixpkgs.nixlore.dev>
References: <446852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446852/commits/4fa4723932674bd1320a5311856d724208174d42
X-GitHub-Login: stefano-m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently the version of PIL shipped with nixpkgs at the moment (11.2.1)
reverts back to the old behaviour of not reporting the absolute path, but the
docutils tests expect an absolute path and
test/test_writers/test_html5_polyglot_parts.py fails.

Adding a patch to remove the offending lines.
---
 .../development/python-modules/docutils/default.nix |  4 ++++
 .../docutils/test_html5_polyglot_parts.patch        | 13 +++++++++++++
 2 files changed, 17 insertions(+)
 create mode 100644 pkgs/development/python-modules/docutils/test_html5_polyglot_parts.patch

diff --git a/pkgs/development/python-modules/docutils/default.nix b/pkgs/development/python-modules/docutils/default.nix
index dcad1fd2e75a..2a29beff1fd6 100644
--- a/pkgs/development/python-modules/docutils/default.nix
+++ b/pkgs/development/python-modules/docutils/default.nix
@@ -37,6 +37,10 @@ let
       ${python.interpreter} test/alltests.py
     '';
 
+    patches = [
+      ./test_html5_polyglot_parts.patch # fix false positive failure
+    ];
+
     # Create symlinks lacking a ".py" suffix, many programs depend on these names
     postFixup = ''
       for f in $out/bin/*.py; do
diff --git a/pkgs/development/python-modules/docutils/test_html5_polyglot_parts.patch b/pkgs/development/python-modules/docutils/test_html5_polyglot_parts.patch
new file mode 100644
index 000000000000..4e56b5001d78
--- /dev/null
+++ b/pkgs/development/python-modules/docutils/test_html5_polyglot_parts.patch
@@ -0,0 +1,13 @@
+--- a/test/test_writers/test_html5_polyglot_parts.py
++++ b/test/test_writers/test_html5_polyglot_parts.py
+@@ -43,10 +43,6 @@
+     REQUIRES_PIL = ''
+     ONLY_LOCAL = 'Can only read local images.'
+     DUMMY_PNG_NOT_FOUND = "[Errno 2] No such file or directory: 'dummy.png'"
+-    # Pillow reports the absolute path since version 10.3.0 (cf. [bugs: 485])
+-    if (tuple(int(i) for i in PIL.__version__.split('.')) >= (10, 3)):
+-        DUMMY_PNG_NOT_FOUND = ("[Errno 2] No such file or directory: '%s'"
+-                               % Path('dummy.png').resolve())
+     SCALING_OUTPUT = 'style="width: 32.0px; height: 32.0px;" '
+     NO_PIL_SYSTEM_MESSAGE = ''
+ else:
