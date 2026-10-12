From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] mupdf: bypass autovenv call / don't run pip at build time
Date: Mon, 12 Oct 2026 19:31:20 +0000
Message-ID: <573327.patch.53821f805766@nixpkgs.nixlore.dev>
In-Reply-To: <573327@nixpkgs.nixlore.dev>
References: <573327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573327/commits/53821f80576617517bc8932bc1224c913185bc02
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/mupdf/disable-autovenv.patch | 28 ++++++++++++++++++++
 pkgs/by-name/mu/mupdf/package.nix            |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/mu/mupdf/disable-autovenv.patch

diff --git a/pkgs/by-name/mu/mupdf/disable-autovenv.patch b/pkgs/by-name/mu/mupdf/disable-autovenv.patch
new file mode 100644
index 000000000000..3f8542a94f54
--- /dev/null
+++ b/pkgs/by-name/mu/mupdf/disable-autovenv.patch
@@ -0,0 +1,28 @@
+--- a/scripts/wrap/__main__.py
++++ b/scripts/wrap/__main__.py
+@@ -918,24 +918,7 @@ import sysconfig
+ import tempfile
+ import textwrap
+ 
+-sys.path.insert(0, os.path.normpath(f'{__file__}/../..'))
+-try:
+-    import autovenv
+-finally:
+-    del sys.path[0]
+-
+-autovenv.enter()
+-
+-# Install/import pipcl. We don't pass 'pipcl' to above call to autovenv.enter()
+-# because this would do `pip install pipcl`, which seems to fail if we are
+-# being run via `pip install`. It looks like `pip install` deliberately does
+-# not install pip in a build venv.
+-#
+-try:
+-    import pipcl
+-except ImportError:
+-    subprocess.run(f'pip install --upgrade pipcl', shell=1, check=1)
+-    import pipcl
++import pipcl
+ 
+ if platform.system() == 'Windows':
+     '''
diff --git a/pkgs/by-name/mu/mupdf/package.nix b/pkgs/by-name/mu/mupdf/package.nix
index 575dbee9a0a6..3fa91223ddb6 100644
--- a/pkgs/by-name/mu/mupdf/package.nix
+++ b/pkgs/by-name/mu/mupdf/package.nix
@@ -84,6 +84,8 @@ stdenv.mkDerivation rec {
     # Upstream C++ wrap script only defines fixed-sized integers on macOS but
     # this is required on aarch64-linux too.
     ./fix-cpp-build.patch
+    # 1.28.5 dropped pipcl.py and now tries to install it with pip.
+    ./disable-autovenv.patch
   ];
 
   postPatch = ''
