From: "Ayush Thoren" <ayushthoren@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kitty: fix libxkbcommon runtime lookup
Date: Sun, 19 Jul 2026 07:54:05 +0000
Message-ID: <543444.patch.ec5218c4b657@nixpkgs.nixlore.dev>
In-Reply-To: <543444@nixpkgs.nixlore.dev>
References: <543444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543444/commits/ec5218c4b6574091ed3e29e5858d57ae6d924542
X-GitHub-Login: ayushthoren
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ki/kitty/libxkbcommon-runtime-path.patch  | 23 +++++++++++++++++++
 pkgs/by-name/ki/kitty/package.nix             |  4 ++++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/by-name/ki/kitty/libxkbcommon-runtime-path.patch

diff --git a/pkgs/by-name/ki/kitty/libxkbcommon-runtime-path.patch b/pkgs/by-name/ki/kitty/libxkbcommon-runtime-path.patch
new file mode 100644
index 000000000000..aa7c5cedaeb1
--- /dev/null
+++ b/pkgs/by-name/ki/kitty/libxkbcommon-runtime-path.patch
@@ -0,0 +1,23 @@
+diff --git a/kitty/key_names.py b/kitty/key_names.py
+index 1c4ce3487..00d767d45 100644
+--- a/kitty/key_names.py
++++ b/kitty/key_names.py
+@@ -59,17 +59,7 @@ if is_macos:
+ else:
+     def load_libxkb_lookup() -> LookupFunc:
+         import ctypes
+-        for suffix in ('.0', ''):
+-            with suppress(Exception):
+-                lib = ctypes.CDLL(f'libxkbcommon.so{suffix}')
+-                break
+-        else:
+-            from ctypes.util import find_library
+-            lname = find_library('xkbcommon')
+-            if lname is None:
+-                raise RuntimeError('Failed to find libxkbcommon')
+-            lib = ctypes.CDLL(lname)
+-
++        lib = ctypes.CDLL('@libxkbcommon@')
+         f = lib.xkb_keysym_from_name
+         f.argtypes = [ctypes.c_char_p, ctypes.c_int]
+         f.restype = ctypes.c_int
diff --git a/pkgs/by-name/ki/kitty/package.nix b/pkgs/by-name/ki/kitty/package.nix
index 9795d74cdc06..4313c751def6 100644
--- a/pkgs/by-name/ki/kitty/package.nix
+++ b/pkgs/by-name/ki/kitty/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  replaceVars,
   python3Packages,
   libunistring,
   harfbuzz,
@@ -146,6 +147,9 @@ buildPythonApplication rec {
     # OSError: master_fd is in error condition
     ./disable-test_ssh_bootstrap_with_different_launchers.patch
 
+    (replaceVars ./libxkbcommon-runtime-path.patch {
+      libxkbcommon = "${lib.getLib libxkbcommon}/lib/libxkbcommon.so.0";
+    })
   ];
 
   hardeningDisable = [
