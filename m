From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] fzssh: init at 1.2.1
Date: Tue, 26 May 2026 21:36:22 +0000
Message-ID: <524601.patch.1369bf0fd8ab@nixpkgs.nixlore.dev>
In-Reply-To: <524601@nixpkgs.nixlore.dev>
References: <524601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524601/commits/1369bf0fd8ab3d9fb12c38483e442ae84aec6f4e
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fz/fzssh/package.nix | 60 +++++++++++++++++++++++++++++++
 1 file changed, 60 insertions(+)
 create mode 100644 pkgs/by-name/fz/fzssh/package.nix

diff --git a/pkgs/by-name/fz/fzssh/package.nix b/pkgs/by-name/fz/fzssh/package.nix
new file mode 100644
index 000000000000..b4caf86418fb
--- /dev/null
+++ b/pkgs/by-name/fz/fzssh/package.nix
@@ -0,0 +1,60 @@
+{
+  fetchurl,
+  lib,
+  libargon2,
+  libfilezilla,
+  meson,
+  nettle,
+  ninja,
+  pkg-config,
+  stdenv,
+  testers,
+
+  autoreconfHook,
+  gettext,
+  gnutls,
+  libiconv,
+  libxcrypt,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "fzssh";
+  version = "1.2.1";
+  __structuredAttrs = true;
+
+  src = fetchurl {
+    # Upstream download link was made unstable on purpose
+    # See https://trac.filezilla-project.org/ticket/13186
+    url = "https://sources.archlinux.org/other/packages/fzssh/fzssh-${finalAttrs.version}.tar.xz";
+    hash = "sha256-oFj1meahLF00t0hu4Ra4zvfG5sq/6xchd5xDjGHx/h0=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+  ];
+
+  buildInputs = [
+    libargon2
+    libfilezilla
+    nettle
+  ];
+
+  passthru.tests = {
+    pkg-config = testers.hasPkgConfigModules {
+      package = finalAttrs.finalPackage;
+      versionCheck = true;
+    };
+  };
+
+  meta = {
+    homepage = "https://lib.filezilla-project.org/";
+    description = "SSH/SFTP library based on libfilezilla";
+    license = lib.licenses.gpl3Plus;
+    maintainers = [ ];
+    pkgConfigModules = [ "libfzssh-client" ];
+  };
+})
