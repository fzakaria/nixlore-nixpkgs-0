From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/12] libtextstyle: init at 1.0
Date: Sun, 27 Sep 2026 13:11:12 +0000
Message-ID: <567488.patch.45b9d0812fcb@nixpkgs.nixlore.dev>
In-Reply-To: <567488@nixpkgs.nixlore.dev>
References: <567488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567488/commits/45b9d0812fcb2c529a674d803e470c8efdab1df3
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Extracted out of gettext.
---
 pkgs/by-name/li/libtextstyle/package.nix | 65 ++++++++++++++++++++++++
 1 file changed, 65 insertions(+)
 create mode 100644 pkgs/by-name/li/libtextstyle/package.nix

diff --git a/pkgs/by-name/li/libtextstyle/package.nix b/pkgs/by-name/li/libtextstyle/package.nix
new file mode 100644
index 000000000000..7dc8289b3410
--- /dev/null
+++ b/pkgs/by-name/li/libtextstyle/package.nix
@@ -0,0 +1,65 @@
+{
+  fetchurl,
+  lib,
+  stdenv,
+  updateAutotoolsGnuConfigScriptsHook,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libtextstyle";
+  version = "1.0";
+
+  outputs = [
+    "out"
+    "doc"
+    "info"
+  ];
+
+  src = fetchurl {
+    url = "mirror://gnu/gettext/gettext-${finalAttrs.version}.tar.gz";
+    hash = "sha256-hdmbecmBpASHTALgNCF2z3XHaY4rUf5BAxz2Um2XTxo=";
+  };
+
+  nativeBuildInputs = [
+    updateAutotoolsGnuConfigScriptsHook
+  ];
+
+  strictDeps = true;
+
+  __structuredAttrs = true;
+
+  configureFlags = lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
+    # On cross building, gettext supposes that the wchar.h from libc
+    # does not fulfill gettext needs, so it tries to work with its
+    # own wchar.h file, which does not cope well with the system's
+    # wchar.h and stddef.h (gcc-4.3 - glibc-2.9)
+    "gl_cv_func_wcwidth_works=yes"
+  ];
+
+  postPatch =
+    lib.optionalString stdenv.hostPlatform.isMinGW ''
+      sed -i "s/@GNULIB_CLOSE@/1/" */*/unistd.in.h
+    ''
+    + ''
+      cd libtextstyle
+    '';
+
+  meta = {
+    description = "Text styling library";
+
+    longDescription = ''
+      This library provides an easy way to add styling to programs that
+      produce output to a console or terminal emulator window.
+
+      libtextstyle is for you if your application produces text that is more
+      readable when it is accompanied with styling information, such as color,
+      font attributes (weight, posture), or underlining.
+    '';
+
+    homepage = "https://www.gnu.org/software/gettext/";
+
+    maintainers = with lib.maintainers; [ ];
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.all;
+  };
+})
