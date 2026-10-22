From: "Josep Bigorra" <jjbigorra@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] guile-dbi: init at 2.1.8
Date: Thu, 22 Oct 2026 13:46:19 +0000
Message-ID: <577386.patch.db94ab2f3c4c@nixpkgs.nixlore.dev>
In-Reply-To: <577386@nixpkgs.nixlore.dev>
References: <577386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577386/commits/db94ab2f3c4c1086dba121009f213fc5a720e635
X-GitHub-Login: jjba23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Generic database access library for GNU Guile.
---
 pkgs/by-name/gu/guile-dbi/package.nix | 64 +++++++++++++++++++++++++++
 1 file changed, 64 insertions(+)
 create mode 100644 pkgs/by-name/gu/guile-dbi/package.nix

diff --git a/pkgs/by-name/gu/guile-dbi/package.nix b/pkgs/by-name/gu/guile-dbi/package.nix
new file mode 100644
index 000000000000..3ee57d01a69f
--- /dev/null
+++ b/pkgs/by-name/gu/guile-dbi/package.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoreconfHook,
+  guile,
+  libtool,
+  perl,
+  pkg-config,
+  texinfo,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "guile-dbi";
+  version = "2.1.8";
+
+  src = fetchFromGitHub {
+    owner = "opencog";
+    repo = "guile-dbi";
+    tag = "guile-dbi-${finalAttrs.version}";
+    hash = "sha256-nB6q/BPRIvzP83dJWnn7Bq6zZCNQ3pJ20MDEJZAkdYg=";
+  };
+
+  sourceRoot = "source/guile-dbi";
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
+  propagatedBuildInputs = [
+    guile
+  ];
+
+  configureFlags = [
+    "--with-guile-site-dir=${placeholder "out"}/${guile.siteDir}"
+  ];
+
+  postInstall = ''
+    substituteInPlace $out/${guile.siteDir}/dbi/dbi.scm \
+      --replace-fail '"libguile-dbi"' '"${placeholder "out"}/lib/libguile-dbi"'
+  '';
+
+  meta = {
+    homepage = "https://github.com/opencog/guile-dbi";
+    description = "Generic database access library for GNU Guile";
+    longDescription = ''
+      guile-dbi provides a generic, easy-to-use Scheme interface to SQL
+      databases.  The database-independent part provides the Scheme interface,
+      while database-dependent plugins (guile-dbd-sqlite3, guile-dbd-mysql and
+      guile-dbd-postgresql) connect to an actual database server.  The plugins
+      are looked up at run time through the GUILE_DBD_PATH environment
+      variable.
+    '';
+    license = lib.licenses.gpl2Plus;
+    maintainers = [ lib.maintainers.jjba23 ];
+    platforms = guile.meta.platforms;
+  };
+})
