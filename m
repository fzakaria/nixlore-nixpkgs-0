From: "Yaroslav Bolyukin" <iam@lach.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/33] qubes-core-qrexec: init at 4.2.22
Date: Wed, 11 Sep 2024 15:55:30 +0000
Message-ID: <341215.patch.e77552104d57@nixpkgs.nixlore.dev>
In-Reply-To: <341215@nixpkgs.nixlore.dev>
References: <341215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341215/commits/e77552104d579b07036e0937b7be70ef400a1c38
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...-remove-dependency-of-util-on-daemon.patch |  24 ++
 ...efactor-remove-default-policy-prgram.patch |  44 +++
 .../qubes-core-qrexec/default.nix             | 276 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +-
 4 files changed, 345 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/python-modules/qubes-core-qrexec/0001-refactor-remove-dependency-of-util-on-daemon.patch
 create mode 100644 pkgs/development/python-modules/qubes-core-qrexec/0002-refactor-remove-default-policy-prgram.patch
 create mode 100644 pkgs/development/python-modules/qubes-core-qrexec/default.nix

diff --git a/pkgs/development/python-modules/qubes-core-qrexec/0001-refactor-remove-dependency-of-util-on-daemon.patch b/pkgs/development/python-modules/qubes-core-qrexec/0001-refactor-remove-dependency-of-util-on-daemon.patch
new file mode 100644
index 000000000000..c719849dfe6b
--- /dev/null
+++ b/pkgs/development/python-modules/qubes-core-qrexec/0001-refactor-remove-dependency-of-util-on-daemon.patch
@@ -0,0 +1,24 @@
+From f74f3e966d6ca5d4d806714c83431717c6ce7ffb Mon Sep 17 00:00:00 2001
+From: Yaroslav Bolyukin <iam@lach.pw>
+Date: Sun, 14 Sep 2024 11:45:07 +0200
+Subject: refactor: remove dependency of util on daemon
+
+---
+ qrexec.h | 1 -
+ 1 file changed, 1 deletion(-)
+
+diff --git a/qrexec.h b/qrexec.h
+index a8fc06b..a507825 100644
+--- a/qrexec.h
++++ b/qrexec.h
+@@ -165,7 +165,6 @@ enum {
+ #define MEMINFO_WRITER_PIDFILE "/var/run/meminfo-writer.pid"
+ #define QUBES_RPC_MULTIPLEXER_PATH "/usr/lib/qubes/qubes-rpc-multiplexer"
+ #define QREXEC_DAEMON_SOCKET_DIR "/var/run/qubes"
+-#define QREXEC_POLICY_PROGRAM "/usr/bin/qrexec-policy-exec"
+ #define QREXEC_SERVICE_PATH "/usr/local/etc/qubes-rpc:/etc/qubes-rpc"
+ 
+ // directory for services configuration (for example 'wait-for-session' flag)
+-- 
+2.45.2
+
diff --git a/pkgs/development/python-modules/qubes-core-qrexec/0002-refactor-remove-default-policy-prgram.patch b/pkgs/development/python-modules/qubes-core-qrexec/0002-refactor-remove-default-policy-prgram.patch
new file mode 100644
index 000000000000..ccd7ef12c50f
--- /dev/null
+++ b/pkgs/development/python-modules/qubes-core-qrexec/0002-refactor-remove-default-policy-prgram.patch
@@ -0,0 +1,44 @@
+From 7cbd328359af3a79b799dc2f099183f29baa83f4 Mon Sep 17 00:00:00 2001
+From: Yaroslav Bolyukin <iam@lach.pw>
+Date: Sun, 14 Sep 2024 11:45:07 +0200
+Subject: refactor: remove default policy prgram
+
+---
+ daemon/qrexec-daemon.c | 7 +++----
+ 1 file changed, 3 insertions(+), 4 deletions(-)
+
+diff --git a/daemon/qrexec-daemon.c b/daemon/qrexec-daemon.c
+index 61c1004..3da967b 100644
+--- a/daemon/qrexec-daemon.c
++++ b/daemon/qrexec-daemon.c
+@@ -113,7 +113,7 @@ static const char default_user_keyword[] = "DEFAULT:";
+ 
+ static int opt_quiet = 0;
+ 
+-static const char *policy_program = QREXEC_POLICY_PROGRAM;
++static const char *policy_program = NULL;
+ 
+ #ifdef __GNUC__
+ #  define UNUSED(x) UNUSED_ ## x __attribute__((__unused__))
+@@ -1535,8 +1535,7 @@ static _Noreturn void usage(const char *argv0)
+     fprintf(stderr, "  -q, --quiet - quiet mode\n");
+     fprintf(stderr, "  --socket-dir=PATH - directory for qrexec socket, default: %s\n",
+             QREXEC_DAEMON_SOCKET_DIR);
+-    fprintf(stderr, "  -p, --policy-program=PATH - program to execute to check policy, default: %s\n",
+-            QREXEC_POLICY_PROGRAM);
++    fprintf(stderr, "  -p, --policy-program=PATH - program to execute to check policy\n");
+     fprintf(stderr, "  -D, --direct - run directly, don't daemonize, log to stderr\n");
+     exit(1);
+ }
+@@ -1580,7 +1579,7 @@ int main(int argc, char **argv)
+                 usage(argv[0]);
+         }
+     }
+-    if (argc - optind < 2 || argc - optind > 3) {
++    if (argc - optind < 2 || argc - optind > 3 || policy_program == NULL) {
+         usage(argv[0]);
+     }
+     remote_domain_id = atoi(argv[optind]);
+-- 
+2.45.2
+
diff --git a/pkgs/development/python-modules/qubes-core-qrexec/default.nix b/pkgs/development/python-modules/qubes-core-qrexec/default.nix
new file mode 100644
index 000000000000..0544a6860ae3
--- /dev/null
+++ b/pkgs/development/python-modules/qubes-core-qrexec/default.nix
@@ -0,0 +1,276 @@
+{
+  lib,
+  stdenv,
+  buildPythonPackage,
+  fetchFromGitHub,
+  qubes-core-vchan-xen,
+  pkg-config,
+  pandoc,
+  pyinotify,
+  python,
+  pygobject3,
+  wrapPython,
+  gtk3,
+  wrapGAppsHook3,
+  gobject-introspection,
+  gbulb,
+  patsh,
+  bash,
+  socat,
+  kmod,
+  setuptools,
+  distutils,
+}:
+
+let
+  inherit (lib) optionalString;
+
+  version = "4.2.22";
+  src = fetchFromGitHub {
+    owner = "QubesOS";
+    repo = "qubes-core-qrexec";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-GxT2KpxIOeRF9j9Lc9SRHqM2G58juFtTd/lXoEJzIyY=";
+  };
+  makeFlags = [ "DESTDIR=$(out)" "LIBDIR=/lib" "INCLUDEDIR=/include" "PYTHON_PREFIX_ARG=--prefix=." ];
+
+  base = buildPythonPackage {
+    inherit version src;
+    pname = "qubes-core-qrexec-base";
+    format = "custom";
+
+    postPatch = ''
+      substituteInPlace qrexec/client.py \
+        --replace-fail "/usr/bin/qrexec-client-vm" "${domU}/bin/qrexec-client-vm" \
+        --replace-fail "/usr/bin/qrexec-client" "${dom0-bootstrap}/lib/qubes/qrexec-client" \
+        --replace-fail "/usr/lib/qubes/qubes-rpc-multiplexer" "${util}/libexec/qubes-rpc-multiplexer"
+      substituteInPlace policy-agent-extra/qrexec-policy-agent.desktop \
+        --replace-fail "Exec=/usr/lib/qubes/qrexec-policy-agent-autostart" "Exec=$out/lib/qubes/qrexec-policy-agent-autostart"
+    '';
+
+    nativeBuildInputs = [
+      pkg-config
+      setuptools
+      distutils
+      gobject-introspection
+      wrapGAppsHook3
+    ];
+
+    buildInputs = [
+      qubes-core-vchan-xen
+      util
+      gtk3
+    ];
+
+    propagatedBuildInputs = [
+      pyinotify
+      pygobject3
+      gbulb
+      qubes-core-vchan-xen
+    ];
+
+    buildFlags = ["all-base"];
+
+    dontUsePypaInstall = true;
+    installTargets = ["install-base"];
+
+    postInstall = ''
+      mv $out/usr/bin $out/
+      mv $out/usr/lib/* $out/lib/
+      rm -d $out/usr/{lib,}
+    '';
+
+    pythonImportsCheck = [ "qrexec" ];
+
+    inherit makeFlags;
+  };
+
+  # qrexec-client-vm qrexec-fork-server
+  domU = stdenv.mkDerivation {
+    inherit version src;
+    pname = "qubes-core-qrexec-domU";
+
+    postPatch = ''
+      substituteInPlace systemd/qubes-qrexec-agent.service \
+        --replace-fail "ExecStart=/usr/lib/" "ExecStart=$out/lib/" \
+        --replace-fail "modprobe" "${kmod}/bin/modprobe"
+    '';
+
+    nativeBuildInputs = [
+      pkg-config
+      pandoc
+    ];
+
+    buildInputs = [
+      qubes-core-vchan-xen
+      util
+    ];
+
+    buildFlags = ["all-vm"];
+
+    installTargets = ["install-vm"];
+
+    postInstall = ''
+      mv $out/usr/{bin,share} $out/
+      mv $out/usr/lib/* $out/lib/
+      rm -d $out/usr/{lib,}
+    '';
+
+    inherit makeFlags;
+  };
+
+  dom0 = dom0-core false;
+  dom0-bootstrap = dom0-core true;
+  # base depends on boostrap, thus building core 2 times:
+  # one time it is just the binary usable by base, second time it depends
+  # on base and provides everything.
+  dom0-core = isBootstrap: stdenv.mkDerivation {
+    inherit version src;
+    pname = "qubes-core-qrexec-daemon${optionalString isBootstrap "-core"}";
+
+    patches = [
+      ./0002-refactor-remove-default-policy-prgram.patch
+    ];
+
+    postPatch = optionalString (!isBootstrap) ''
+      substituteInPlace systemd/qubes-qrexec-policy-daemon.service \
+        --replace-fail "ExecStart=/usr/bin/qrexec-policy-daemon" "ExecStart=${base}/bin/qrexec-policy-daemon"
+    '';
+
+    nativeBuildInputs = [
+      pkg-config
+      patsh
+      wrapPython
+    ];
+
+    buildInputs = [
+      qubes-core-vchan-xen
+      util
+      bash
+      socat
+    ];
+
+    buildFlags = ["all-dom0"];
+
+    installTargets = ["install-dom0"];
+
+    postInstall = ''
+      mkdir $out/libexec
+      mv $out/usr/sbin/* $out/libexec
+      mv $out/usr/bin $out/
+      mv $out/usr/lib/qubes $out/lib/
+      rm -d $out/usr/{lib,sbin,}
+    '' + optionalString isBootstrap ''
+      # This service is using binary from base package
+      rm $out/lib/systemd/system/qubes-qrexec-policy-daemon.service
+      # rpc services depend on base
+      rm -rf $out/etc/qubes/policy.d
+      rm -rf $out/etc/qubes-rpc
+      rm -d $out/{etc/{qubes,},lib/systemd/{system,}}
+    '' + optionalString (!isBootstrap) ''
+      for rpcname in policy.List policy.Get policy.Replace policy.Remove \
+        policy.include.List policy.include.Get policy.include.Replace \
+        policy.include.Remove policy.GetFiles;
+      do
+        ln -sf ${base}/bin/qubes-policy-admin $out/etc/qubes-rpc/$rpcname
+      done
+      patsh -f $out/etc/qubes-rpc/qubes.WaitForSession -s ${builtins.storeDir}
+      wrapPythonProgramsIn $out/etc/qubes-rpc ${base}
+    '';
+
+    inherit makeFlags;
+  };
+
+  # Util hardcodes agent paths, but it is used by agent.
+  # Building separate package for agent, which doesn't use those paths.
+  util = stdenv.mkDerivation {
+    inherit version src;
+    pname = "qubes-core-qrexec-util";
+    sourceRoot = "${src.name}/libqrexec";
+
+    patches = [
+      ./0001-refactor-remove-dependency-of-util-on-daemon.patch
+    ];
+
+    postPatch = ''
+      # rpc-multiplexer is included in both util and base packages to fix dependency cycle.
+      substituteInPlace qrexec.h \
+        --replace-fail "/usr/lib/qubes/qubes-rpc-multiplexer" "$out/libexec/qubes-rpc-multiplexer"
+    '';
+
+    postInstall = ''
+      mkdir -p $out/libexec
+      cp ../lib/qubes-rpc-multiplexer $out/libexec/
+    '';
+
+    nativeBuildInputs = [
+      pkg-config
+    ];
+
+    buildInputs = [
+      qubes-core-vchan-xen
+    ];
+
+    inherit makeFlags;
+  };
+
+  # Both python client library, and commands, needs to be split to module and application.
+  client = buildPythonPackage {
+    inherit version src;
+    pname = "qubes-core-qrexec";
+    format = "custom";
+
+    patchPhase = ''
+    '';
+
+    nativeBuildInputs = [
+      gobject-introspection
+      wrapGAppsHook3
+      patsh
+    ];
+
+    buildInputs = [
+      gtk3
+    ];
+
+    propagatedBuildInputs = [
+      pyinotify
+      pygobject3
+      gbulb
+      qubes-core-vchan-xen
+
+      # For scripts
+      bash
+      socat
+    ];
+
+    postInstall = ''
+      mv $out/${python.sitePackages}/usr/bin $out/bin
+      wrapGApp $out/bin/qrexec-policy-agent
+
+      mkdir $out/lib/qubes
+      cp lib/qrexec-policy-agent-autostart $out/lib/qubes/
+
+      mkdir -p $out/etc/qubes/
+      cp -r policy.d $out/etc/qubes/
+
+      mkdir -p $out/etc/qubes-rpc
+      ln -sf /var/run/qubes/policy-agent.sock $out/etc/qubes-rpc/policy.Ask
+      ln -sf /var/run/qubes/policy-agent.sock $out/etc/qubes-rpc/policy.Notify
+      # policy.RegisterArgument depends on qrexec client python api, and can't be moved to qrexec.dom0 package.
+      cp qubes-rpc-dom0/* $out/etc/qubes-rpc/
+
+      patsh -f $out/etc/qubes-rpc/qubes.WaitForSession -s ${builtins.storeDir}
+      wrapPythonProgramsIn $out/etc/qubes-rpc $out
+
+      install -d $out/etc/xdg/autostart -m 755
+    '';
+
+    pythonImportsCheck = [ "qrexec" ];
+  };
+in
+base.overrideAttrs (oldAttrs: {
+  passthru = oldAttrs.passthru // {
+    inherit domU dom0 dom0-bootstrap util;
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f64c90c729be..24c7a21956a2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13284,7 +13284,7 @@ self: super: with self; {
 
   qubes-core-qrexec = callPackage ../development/python-modules/qubes-core-qrexec { };
 
-  qubes-core-qubesdb = (pkgs.qubes-core-qubesdb.override {
+  qubes-core-qubesdb = toPythonModule (pkgs.qubes-core-qubesdb.override {
     inherit python;
     withPython = true;
   }).pythonModule;
