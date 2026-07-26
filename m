From: "Gerd Flaig" <gefla@pond.sub.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] empserver: init at 4.4.1
Date: Sun, 26 Jul 2026 22:15:42 +0000
Message-ID: <546097.patch.b56c43e431c1@nixpkgs.nixlore.dev>
In-Reply-To: <546097@nixpkgs.nixlore.dev>
References: <546097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546097/commits/b56c43e431c1ba378481e27eb40f6297903cb0e5
X-GitHub-Login: gefla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wolfpack Empire is a multi-player, client/server Internet based war
game.  The package builds both the server and the client.

https://github.com/gefla/empserver

Assisted-by: OpenCode (moonshotai/kimi-k3)
---
 pkgs/by-name/em/empserver/package.nix | 68 +++++++++++++++++++++++++++
 1 file changed, 68 insertions(+)
 create mode 100644 pkgs/by-name/em/empserver/package.nix

diff --git a/pkgs/by-name/em/empserver/package.nix b/pkgs/by-name/em/empserver/package.nix
new file mode 100644
index 000000000000..62e9f3ac1280
--- /dev/null
+++ b/pkgs/by-name/em/empserver/package.nix
@@ -0,0 +1,68 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoconf,
+  automake,
+  groff,
+  ncurses,
+  perl,
+  readline,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "empserver";
+  version = "4.4.1";
+
+  src = fetchFromGitHub {
+    owner = "gefla";
+    repo = "empserver";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-FhU3pkv6v1sqEaFje/lrO4hikH2gfW55e21HlOyl7WA=";
+  };
+
+  nativeBuildInputs = [
+    autoconf
+    automake
+    groff
+    perl
+  ];
+
+  buildInputs = [
+    ncurses
+    readline
+  ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  # The git snapshot lacks generated files that upstream's distribution
+  # tarballs carry and the build requires: sources.mk (list of source
+  # files), .tarball-version (version without the leading "v" of the
+  # tag) and its stamp file .dirty-stamp.  Create them before running
+  # ./bootstrap, so its own generated files don't end up in sources.mk.
+  # .tarball-version must be in place when autoconf runs, sources.mk
+  # before configure and make.
+  postUnpack = ''
+    echo "src := $(find "$sourceRoot" -type f \
+      ! -name sources.mk ! -name .tarball-version ! -name .dirty-stamp \
+      -printf '%P\n' | sort | tr '\n' ' ')" > "$sourceRoot/sources.mk"
+    echo "${finalAttrs.version}" > "$sourceRoot/.tarball-version"
+    touch "$sourceRoot/.dirty-stamp"
+  '';
+
+  preConfigure = ''
+    ./bootstrap
+  '';
+
+  doCheck = true;
+
+  meta = {
+    description = "Multi-player, client/server Internet based war game";
+    homepage = "https://www.wolfpackempire.com/";
+    license = lib.licenses.gpl3Plus;
+    mainProgram = "empire";
+    maintainers = with lib.maintainers; [ gefla ];
+    platforms = lib.platforms.unix;
+  };
+})
