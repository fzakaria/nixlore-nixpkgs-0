From: "Josep Bigorra" <jjbigorra@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] guile-dbd-postgresql: init at 2.1.8
Date: Thu, 22 Oct 2026 13:46:28 +0000
Message-ID: <577390.patch.2f272ae0745e@nixpkgs.nixlore.dev>
In-Reply-To: <577390@nixpkgs.nixlore.dev>
References: <577390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577390/commits/2f272ae0745e04157decb67621064e578bdbe0e2
X-GitHub-Login: jjba23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PostgreSQL driver for GNU Guile's database interface.
---
 .../gu/guile-dbd-postgresql/package.nix       | 59 +++++++++++++++++++
 1 file changed, 59 insertions(+)
 create mode 100644 pkgs/by-name/gu/guile-dbd-postgresql/package.nix

diff --git a/pkgs/by-name/gu/guile-dbd-postgresql/package.nix b/pkgs/by-name/gu/guile-dbd-postgresql/package.nix
new file mode 100644
index 000000000000..f5520167f523
--- /dev/null
+++ b/pkgs/by-name/gu/guile-dbd-postgresql/package.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoreconfHook,
+  guile,
+  guile-dbi,
+  libtool,
+  perl,
+  pkg-config,
+  postgresql,
+  texinfo,
+  zlib,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "guile-dbd-postgresql";
+  version = "2.1.8";
+
+  src = fetchFromGitHub {
+    owner = "opencog";
+    repo = "guile-dbi";
+    tag = "guile-dbi-${finalAttrs.version}";
+    hash = "sha256-nB6q/BPRIvzP83dJWnn7Bq6zZCNQ3pJ20MDEJZAkdYg=";
+  };
+
+  sourceRoot = "source/guile-dbd-postgresql";
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    autoreconfHook
+    guile
+    libtool
+    perl
+    pkg-config
+    texinfo
+  ];
+  buildInputs = [
+    guile
+    guile-dbi
+    postgresql
+    zlib
+  ];
+
+  postPatch = ''
+    # PostgreSQL installs libpq's headers at the top of its include directory.
+    substituteInPlace src/guile-dbd-postgresql.c \
+      --replace-fail 'postgresql/libpq-fe.h' 'libpq-fe.h'
+  '';
+
+  meta = {
+    homepage = "https://github.com/opencog/guile-dbi";
+    description = "PostgreSQL driver for GNU Guile's database interface";
+    license = lib.licenses.gpl2Plus;
+    maintainers = [ lib.maintainers.jjba23 ];
+    platforms = guile.meta.platforms;
+  };
+})
