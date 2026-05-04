From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] archiveopteryx: init at 3.2.0-unstable-2026-04-29
Date: Mon, 04 May 2026 16:19:15 +0000
Message-ID: <516562.patch.95aff6bfd91a@nixpkgs.nixlore.dev>
In-Reply-To: <516562@nixpkgs.nixlore.dev>
References: <516562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516562/commits/95aff6bfd91a397c166810aeda9a742f3ad11b7b
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts #270449

Update pkgs/by-name/ar/archiveopteryx/package.nix

Co-authored-by: éclairevoyant <848000+eclairevoyant@users.noreply.github.com>

Update pkgs/by-name/ar/archiveopteryx/package.nix

Co-authored-by: éclairevoyant <848000+eclairevoyant@users.noreply.github.com>

Update pkgs/by-name/ar/archiveopteryx/package.nix

Co-authored-by: éclairevoyant <848000+eclairevoyant@users.noreply.github.com>

Update pkgs/by-name/ar/archiveopteryx/package.nix

Co-authored-by: éclairevoyant <848000+eclairevoyant@users.noreply.github.com>

Update pkgs/by-name/ar/archiveopteryx/package.nix

Co-authored-by: éclairevoyant <848000+eclairevoyant@users.noreply.github.com>

Update pkgs/by-name/ar/archiveopteryx/package.nix

Co-authored-by: éclairevoyant <848000+eclairevoyant@users.noreply.github.com>

Assisted-by: Codex (gpt-6-luna)
---
 pkgs/by-name/ar/archiveopteryx/package.nix | 100 +++++++++++++++++++++
 1 file changed, 100 insertions(+)
 create mode 100644 pkgs/by-name/ar/archiveopteryx/package.nix

diff --git a/pkgs/by-name/ar/archiveopteryx/package.nix b/pkgs/by-name/ar/archiveopteryx/package.nix
new file mode 100644
index 000000000000..dec990ef8bb3
--- /dev/null
+++ b/pkgs/by-name/ar/archiveopteryx/package.nix
@@ -0,0 +1,100 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  openssl,
+  perl,
+  libxcrypt,
+  zlib,
+  jam,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "archiveopteryx";
+  version = "3.2.0-unstable-2026-04-29";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "aox";
+    repo = "aox";
+    rev = "1f9a987ab63808c72dd9e400ddcdc3c1601a157a";
+    hash = "sha256-LEILJARkRlEkV7g7JIemB00a7HIiYoKMcugRZOpmtGk=";
+  };
+
+  nativeBuildInputs = [
+    jam
+    perl
+  ];
+
+  buildInputs = [
+    libxcrypt
+    openssl
+    zlib
+  ];
+
+  env = {
+    INSTALLROOT = placeholder "out";
+  };
+
+  postPatch = ''
+    substituteInPlace server/tlsthread.cpp \
+      --replace-fail 'SSLv23_server_method()' 'TLS_server_method()'
+
+    substituteInPlace Jamsettings \
+      --replace-fail 'BINDIR = $(PREFIX)/bin' 'BINDIR = /bin' \
+      --replace-fail 'SBINDIR = $(PREFIX)/sbin' 'SBINDIR = /bin' \
+      --replace-fail 'LIBDIR = $(PREFIX)/lib' 'LIBDIR = /lib' \
+      --replace-fail 'PIDFILEDIR ?= $(PREFIX)/lib/pidfiles' 'PIDFILEDIR ?= /run/archiveopteryx' \
+      --replace-fail 'JAILDIR = $(PREFIX)/jail' 'JAILDIR = /var/lib/archiveopteryx/jail' \
+      --replace-fail 'MESSAGEDIR = $(JAILDIR)/messages' 'MESSAGEDIR = /var/lib/archiveopteryx/jail/messages' \
+      --replace-fail 'CONFIGDIR = $(PREFIX)' 'CONFIGDIR = /etc/archiveopteryx' \
+      --replace-fail 'MANDIR = $(PREFIX)/man' 'MANDIR = /share/man' \
+      --replace-fail 'READMEDIR = $(PREFIX)' 'READMEDIR = /share/doc/archiveopteryx'
+  '';
+
+  # c++17+ fails; newer GCCs also promote a few legacy warnings to errors.
+  env.NIX_CFLAGS_COMPILE = toString (
+    [
+      "-std=c++11"
+      "-Wno-error=builtin-declaration-mismatch"
+      "-Wno-error=deprecated-copy"
+      "-Wno-error=implicit-fallthrough"
+      "-Wno-error=nonnull"
+    ]
+    ++ lib.optionals (stdenv.cc.isGNU && lib.versionAtLeast stdenv.cc.version "11") [
+      "-Wno-error=mismatched-new-delete"
+    ]
+  );
+
+  buildPhase = ''
+    runHook preBuild
+
+    jam "-j$NIX_BUILD_CORES"
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    jam install
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Advanced PostgreSQL-based IMAP and POP server";
+    longDescription = ''
+      Archiveopteryx is a mail server with IMAP, POP, LMTP, and related
+      administration tooling built around a PostgreSQL-backed message store.
+    '';
+    changelog = "https://github.com/aox/aox/commit/${finalAttrs.src.rev}";
+    homepage = "http://archiveopteryx.org/";
+    license = lib.licenses.postgresql;
+    mainProgram = "aox";
+    maintainers = [ lib.maintainers.philocalyst ];
+    platforms = lib.platforms.linux;
+  };
+})
