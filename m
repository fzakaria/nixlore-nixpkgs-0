From: "Lapo Luchini" <l.luchini@andxor.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mcommander: init at 6.1.0
Date: Thu, 15 Oct 2026 07:30:55 +0000
Message-ID: <574321.patch.ccd0090dabd1@nixpkgs.nixlore.dev>
In-Reply-To: <574321@nixpkgs.nixlore.dev>
References: <574321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574321/commits/ccd0090dabd1b6cd749c1bc90a602005b2c7d7aa
X-GitHub-Login: lapo-luchini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

M-Commander ("mc6") is a maintained fork of GNU Midnight Commander by
the blue-panels project, adding panel plugins (samba, ftp, arc, s3,
mongo, sqlite, shell-link, sftp), an embedded terminal, Lua plugins and
mcstruct.

Built from the upstream git tag rather than the release tarball, as
asked in review, so we build from the primary source. The checkout is
bootstrapped with upstream's autogen.sh (autoreconf + po/POTFILES.in);
since version.sh cannot use git there, mc-version.h is pre-seeded with
the same "v<version>" string the release tarball carries.

Configure flags and dependencies mirror the project's own
packaging/arch/PKGBUILD.in. Like the mc package, the bare /bin/rm in
src/filemanager/ext.c is substituted with coreutils, the extfs helpers'
perl is pinned via PERL=, and man pages go to a separate "man" output.
Updates are handled by nix-update-script, which honours GITHUB_TOKEN.

Verified: sandboxed build on Linux x86_64, result/bin/mcommander
--version prints "M-Commander v6.1.0", nixfmt clean.

Assisted-by: opencode (model glm-5.3-flash)
---
 pkgs/by-name/mc/mcommander/package.nix | 113 +++++++++++++++++++++++++
 1 file changed, 113 insertions(+)
 create mode 100644 pkgs/by-name/mc/mcommander/package.nix

diff --git a/pkgs/by-name/mc/mcommander/package.nix b/pkgs/by-name/mc/mcommander/package.nix
new file mode 100644
index 000000000000..64046df5f5db
--- /dev/null
+++ b/pkgs/by-name/mc/mcommander/package.nix
@@ -0,0 +1,113 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoreconfHook,
+  pkg-config,
+  glib,
+  gpm,
+  file,
+  e2fsprogs,
+  perl,
+  slang,
+  libssh2,
+  curl,
+  samba,
+  libarchive,
+  mongoc,
+  sqlite,
+  lua5_4,
+  coreutils,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "mcommander";
+  version = "6.1.0";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "blue-panels";
+    repo = "mcommander";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-k6QrquMhgfQnKHtO3UE7RuvUhNcON3ZieYA9H4vtVdY=";
+  };
+
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+  ];
+
+  buildInputs = [
+    file
+    glib
+    libssh2
+    slang
+    gpm
+    e2fsprogs
+    curl
+    samba
+    libarchive
+    mongoc
+    sqlite
+    lua5_4
+  ];
+
+  configureFlags = [
+    "--with-screen=slang"
+    "--with-panel-plugins-dir=${placeholder "out"}/lib/mcommander/panel-plugins"
+    "--with-editor-plugins-dir=${placeholder "out"}/lib/mcommander/editor-plugins"
+    # perl used by the extfs helpers at run time:
+    "PERL=${perl}/bin/perl"
+    "--enable-lua-plugin=yes"
+    "--enable-mctree-magic=yes"
+    "--enable-panel-plugin-samba=yes"
+    "--enable-panel-plugin-ftp=yes"
+    "--enable-panel-plugin-arcmc=yes"
+    "--enable-panel-plugin-s3=yes"
+    "--enable-panel-plugin-mongo=yes"
+    "--enable-panel-plugin-sqlite=yes"
+    "--enable-panel-plugin-shell-link=yes"
+    "--enable-shell-ssh2=yes"
+    # configure arguments have a bunch of build-only dependencies.
+    # Avoid their retention in the final closure.
+    "--disable-configure-args"
+  ];
+
+  outputs = [
+    "out"
+    "man"
+  ];
+
+  postPatch = ''
+    substituteInPlace src/filemanager/ext.c \
+      --replace-fail /bin/rm ${coreutils}/bin/rm
+
+    # version.sh derives the version from git, which is not available in the
+    # source checkout; it keeps the one found in an existing mc-version.h.
+    cat > mc-version.h <<EOF
+    #ifndef MC_CURRENT_VERSION
+    #define MC_CURRENT_VERSION "v${finalAttrs.version}"
+    #endif
+    EOF
+  '';
+
+  # autogen.sh also generates po/POTFILES.in, which gettext needs; skip its
+  # own autoreconf call and let autoreconfHook do that part.
+  preAutoreconf = ''
+    AUTORECONF=true ./autogen.sh
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "M-Commander: Midnight Commander fork with panel plugins, mcstruct and an embedded terminal";
+    homepage = "https://github.com/blue-panels/mcommander";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ lapo ];
+    mainProgram = "mcommander";
+    platforms = lib.platforms.linux;
+  };
+})
