From: "Yaroslav Bolyukin" <iam@lach.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/33] qubes-core-qubesdb: init at 4.2.6
Date: Wed, 11 Sep 2024 15:55:29 +0000
Message-ID: <341215.patch.925a8f3f1471@nixpkgs.nixlore.dev>
In-Reply-To: <341215@nixpkgs.nixlore.dev>
References: <341215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341215/commits/925a8f3f14711255d054ddaabba385d1e0e44340
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../0001-fix-cmd-name-parsing.patch           |  36 +++++
 .../by-name/qu/qubes-core-qubesdb/package.nix | 123 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  11 ++
 3 files changed, 170 insertions(+)
 create mode 100644 pkgs/by-name/qu/qubes-core-qubesdb/0001-fix-cmd-name-parsing.patch
 create mode 100644 pkgs/by-name/qu/qubes-core-qubesdb/package.nix

diff --git a/pkgs/by-name/qu/qubes-core-qubesdb/0001-fix-cmd-name-parsing.patch b/pkgs/by-name/qu/qubes-core-qubesdb/0001-fix-cmd-name-parsing.patch
new file mode 100644
index 000000000000..5344077ebcc6
--- /dev/null
+++ b/pkgs/by-name/qu/qubes-core-qubesdb/0001-fix-cmd-name-parsing.patch
@@ -0,0 +1,36 @@
+From 08b26522e48dfd7b645b90f03b744d92f1a3c29f Mon Sep 17 00:00:00 2001
+From: Yaroslav Bolyukin <iam@lach.pw>
+Date: Wed, 11 Sep 2024 23:04:11 +0200
+Subject: [PATCH] fix: cmd name parsing
+
+---
+ qubesdb-cmd.c | 13 ++++++++++++-
+ 1 file changed, 12 insertions(+), 1 deletion(-)
+
+diff --git a/qubesdb-cmd.c b/qubesdb-cmd.c
+index fc2c961..0c6d909 100644
+--- a/qubesdb-cmd.c
++++ b/qubesdb-cmd.c
+@@ -287,7 +287,18 @@ int main(int argc, char **argv) {
+     int last_optind;
+     qdb_handle_t h;
+ 
+-    if ((cmd_argv0=strchr(argv[0], '-'))) {
++    char *cmd_argv0_tmp;
++
++    // qubesdb-cmd tries to parse first argument by removing part before first -, and then taking the rest
++    // in QubesOS that works well: /bin/qubesdb-read => read, however in nixos, path before can contain a -:
++    // /nix/store/aaaaaa-qubesdb/qubesdb-read => qubesdb/qubesdb-read, which is not a valid qubesdb command.
++    // Fix it by first taking a filename (=removing all components ending in /) of a path.
++    cmd_argv0 = argv[0];
++    while ((cmd_argv0_tmp=strchr(cmd_argv0, '/'))) {
++        cmd_argv0 = cmd_argv0_tmp + 1;
++    }
++
++    if ((cmd_argv0=strchr(cmd_argv0, '-'))) {
+         cmd_argv0++;
+         do_cmd = parse_cmd(cmd_argv0);
+     }
+-- 
+2.45.2
+
diff --git a/pkgs/by-name/qu/qubes-core-qubesdb/package.nix b/pkgs/by-name/qu/qubes-core-qubesdb/package.nix
new file mode 100644
index 000000000000..a788a8a8bbb1
--- /dev/null
+++ b/pkgs/by-name/qu/qubes-core-qubesdb/package.nix
@@ -0,0 +1,123 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  qubes-core-vchan-xen,
+  pkg-config,
+  systemd,
+  withPython ? false,
+  python ? null,
+}:
+let
+  inherit (lib) optionalString optionals optional optionalAttrs;
+
+  version = "4.2.6";
+  src = fetchFromGitHub {
+    owner = "QubesOS";
+    repo = "qubes-core-qubesdb";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-vPv74tBD7elYNqpgKLFKAanMH8D18OdDj0xhmw8aWwM=";
+  };
+
+  daemon = stdenv.mkDerivation {
+    inherit src version;
+    pname = "qubes-core-qubesdb-daemon";
+
+    sourceRoot = "${src.name}/daemon";
+
+    postPatch = ''
+      # vchan module needs to be loaded using system-specific means.
+      substituteInPlace qubes-db.service \
+        --replace-fail " fedora-loadmodules.service" ""
+      substituteInPlace *.service \
+        --replace-fail "ExecStart=/usr/sbin/qubesdb-daemon" "ExecStart=$out/bin/qubesdb-daemon"
+    '';
+
+    nativeBuildInputs = [
+      pkg-config
+    ];
+    buildInputs = [
+      qubes-core-vchan-xen
+      systemd.dev
+    ];
+
+    postInstall = ''
+      install -D -m0444 -t $out/lib/systemd/system *.service
+    '';
+
+    makeFlags = [ "DESTDIR=$(out)" "SBINDIR=/bin" "LIBDIR=/lib" ];
+
+    inherit meta;
+  };
+
+  pythonModule = python.pkgs.buildPythonPackage {
+    inherit src version;
+    pname = "qubes-core-qubesdb-daemon-python";
+
+    sourceRoot = "${src.name}/python";
+
+    nativeBuildInputs = [
+      pkg-config
+    ];
+
+    build-system = [
+      python.pkgs.setuptools
+    ];
+
+    buildInputs = [
+      client
+    ];
+
+    makeFlags = [ "DESTDIR=$(out)" "LIBDIR=/lib" "PYTHON_PREFIX_ARG=--prefix=." ];
+
+    pythonImportsCheck = ["qubesdb"];
+
+    inherit meta;
+  };
+
+  client = stdenv.mkDerivation {
+    inherit src version;
+    pname = "qubes-core-qubesdb-client";
+
+    sourceRoot = "${src.name}/client";
+
+    patches = [
+      ./0001-fix-cmd-name-parsing.patch
+    ];
+
+    # binaries in client take around 20K of space, not worth splitting those.
+    postInstall = ''
+      make -C ../include install $makeFlags
+    '';
+
+    nativeBuildInputs = [
+      pkg-config
+    ] ++ optionals withPython [
+      python
+      python.pkgs.setuptools
+    ];
+
+    buildInputs = [
+      qubes-core-vchan-xen
+    ];
+
+    makeFlags = [ "DESTDIR=$(out)" "BINDIR=/bin" "LIBDIR=/lib" "INCLUDEDIR=/include" ];
+
+    inherit meta;
+  };
+
+  meta = {
+    description = "Qubes VM configuration interface.";
+    homepage = "https://qubes-os.org";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ lach sigmasquadron ];
+    # daemon can also work on windows, ignoring for now.
+    platforms = lib.platforms.linux;
+  };
+in client.overrideAttrs {
+  passthru = {
+    inherit daemon;
+  } // optionalAttrs withPython {
+    inherit pythonModule;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5f4c18055d16..f64c90c729be 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13278,6 +13278,17 @@ self: super: with self; {
 
   quaternion = callPackage ../development/python-modules/quaternion { };
 
+  qubes-core-admin = callPackage ../development/python-modules/qubes-core-admin { };
+
+  qubes-core-admin-client = callPackage ../development/python-modules/qubes-core-admin-client { };
+
+  qubes-core-qrexec = callPackage ../development/python-modules/qubes-core-qrexec { };
+
+  qubes-core-qubesdb = (pkgs.qubes-core-qubesdb.override {
+    inherit python;
+    withPython = true;
+  }).pythonModule;
+
   qudida = callPackage ../development/python-modules/qudida { };
 
   querystring-parser = callPackage ../development/python-modules/querystring-parser { };
