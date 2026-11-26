From: "Palmer Cox" <p@lmercox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fireperf: init at 0.4.0
Date: Thu, 26 Nov 2026 00:22:44 +0000
Message-ID: <593361.patch.0d4bc4efdf73@nixpkgs.nixlore.dev>
In-Reply-To: <593361@nixpkgs.nixlore.dev>
References: <593361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593361/commits/0d4bc4efdf7331681c6a4e968297714cb84e2718
X-GitHub-Login: DaGenix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/fireperf/package.nix | 55 ++++++++++++++++++++++++++++
 1 file changed, 55 insertions(+)
 create mode 100644 pkgs/by-name/fi/fireperf/package.nix

diff --git a/pkgs/by-name/fi/fireperf/package.nix b/pkgs/by-name/fi/fireperf/package.nix
new file mode 100644
index 000000000000..098b0f350a74
--- /dev/null
+++ b/pkgs/by-name/fi/fireperf/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  stdenv,
+  fetchgit,
+  pkg-config,
+  ncurses,
+  gettext,
+  intltool,
+  liburing,
+  asciidoc,
+  libxslt,
+  autoreconfHook,
+  docbook-xsl-ns,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "fireperf";
+  version = "0.4.0";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchgit {
+    url = "https://git.ipfire.org/pub/git/fireperf.git";
+    tag = finalAttrs.version;
+    hash = "sha256-nq7hzScTBzPkmefMsoczWAYVbK3txAg7dzlr043ig3Y=";
+  };
+
+  nativeBuildInputs = [
+    asciidoc
+    autoreconfHook
+    intltool
+    libxslt
+    pkg-config
+  ];
+
+  buildInputs = [
+    gettext
+    liburing
+    ncurses
+  ];
+
+  postConfigure = ''
+    substituteInPlace Makefile \
+      --replace-fail "http://docbook.sourceforge.net/release/xsl/current/manpages/docbook.xsl" "${docbook-xsl-ns}/xml/xsl/docbook/manpages/docbook.xsl"
+  '';
+
+  meta = {
+    description = "Find out what your network can really take - and what is in between";
+    license = lib.licenses.gpl3Plus;
+    maintainers = [ lib.maintainers.dagenix ];
+    platforms = lib.platforms.linux;
+    homepage = "https://www.ipfire.org/fireperf";
+    mainProgram = "fireperf";
+  };
+})
