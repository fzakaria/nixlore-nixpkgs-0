From: "Josep Bigorra" <jjbigorra@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] guile-dbd-sqlite3: init at 2.1.8
Date: Thu, 22 Oct 2026 13:46:22 +0000
Message-ID: <577388.patch.5f14deca8656@nixpkgs.nixlore.dev>
In-Reply-To: <577388@nixpkgs.nixlore.dev>
References: <577388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577388/commits/5f14deca86562fd04bc1c07f451491cff4e83501
X-GitHub-Login: jjba23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

SQLite3 driver for GNU Guile's database interface.
---
 pkgs/by-name/gu/guile-dbd-sqlite3/package.nix | 53 +++++++++++++++++++
 1 file changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/gu/guile-dbd-sqlite3/package.nix

diff --git a/pkgs/by-name/gu/guile-dbd-sqlite3/package.nix b/pkgs/by-name/gu/guile-dbd-sqlite3/package.nix
new file mode 100644
index 000000000000..917beb14185e
--- /dev/null
+++ b/pkgs/by-name/gu/guile-dbd-sqlite3/package.nix
@@ -0,0 +1,53 @@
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
+  texinfo,
+  sqlite,
+  zlib,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "guile-dbd-sqlite3";
+  version = "2.1.8";
+
+  src = fetchFromGitHub {
+    owner = "opencog";
+    repo = "guile-dbi";
+    tag = "guile-dbi-${finalAttrs.version}";
+    hash = "sha256-nB6q/BPRIvzP83dJWnn7Bq6zZCNQ3pJ20MDEJZAkdYg=";
+  };
+
+  sourceRoot = "source/guile-dbd-sqlite3";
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
+    sqlite
+    zlib
+  ];
+
+  meta = {
+    homepage = "https://github.com/opencog/guile-dbi";
+    description = "SQLite3 driver for GNU Guile's database interface";
+    license = lib.licenses.gpl2Plus;
+    maintainers = [ lib.maintainers.jjba23 ];
+    platforms = guile.meta.platforms;
+  };
+})
