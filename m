From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] finit: init at 4.14
Date: Sun, 31 Aug 2025 18:33:20 +0000
Message-ID: <438981.patch.d15a686e8d18@nixpkgs.nixlore.dev>
In-Reply-To: <438981@nixpkgs.nixlore.dev>
References: <438981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438981/commits/d15a686e8d18f50d6191e1d1082720ce844a621b
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/finit/package.nix | 71 +++++++++++++++++++++++++++++++
 1 file changed, 71 insertions(+)
 create mode 100644 pkgs/by-name/fi/finit/package.nix

diff --git a/pkgs/by-name/fi/finit/package.nix b/pkgs/by-name/fi/finit/package.nix
new file mode 100644
index 000000000000..580a6ca97114
--- /dev/null
+++ b/pkgs/by-name/fi/finit/package.nix
@@ -0,0 +1,71 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoreconfHook,
+  pkg-config,
+  libite,
+  libuev,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "finit";
+  version = "4.14";
+
+  src = fetchFromGitHub {
+    owner = "troglobit";
+    repo = "finit";
+    tag = finalAttrs.version;
+    hash = "sha256-v4QHc6pX50z4j4UBpw7J2k78Pqt7n503qiDRDWyrhOc=";
+  };
+
+  postPatch = ''
+    substituteInPlace plugins/modprobe.c --replace-fail \
+      '"/lib/modules"' '"/run/booted-system/kernel-modules/lib/modules"'
+  '';
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+  ];
+
+  buildInputs = [
+    libite
+    libuev
+  ];
+
+  outputs = [
+    "out"
+    "dev"
+    "doc"
+  ];
+
+  configureFlags = [
+    "--sysconfdir=/etc"
+    "--localstatedir=/var"
+
+    # tweak default plugin list
+    "--enable-modprobe-plugin=yes"
+    "--enable-modules-load-plugin=yes"
+    "--enable-hotplug-plugin=no"
+
+    # minimal replacement for systemd notification library
+    "--with-libsystemd"
+  ];
+
+  env.NIX_CFLAGS_COMPILE = toString [
+    "-D_PATH_LOGIN=\"/run/current-system/sw/bin/login\""
+    "-DSYSCTL_PATH=\"/run/current-system/sw/bin/sysctl\""
+  ];
+
+  meta = {
+    description = "Fast init for Linux";
+    mainProgram = "initctl";
+    homepage = "https://troglobit.com/projects/finit/";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ aanderse ];
+    platforms = lib.platforms.unix;
+  };
+})
