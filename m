From: =?utf-8?q?Gabriel_N=C3=BCtzi?= <647437+gabyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ecapture: 1.5.2 -> 2.11.0
Date: Sat, 14 Nov 2026 21:49:47 +0000
Message-ID: <588367.patch.54c39ae0ae39@nixpkgs.nixlore.dev>
In-Reply-To: <588367@nixpkgs.nixlore.dev>
References: <588367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588367/commits/54c39ae0ae3982daeda60d2bed00e44bbee5b456
X-GitHub-Login: gabyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Fix build issues during #ZurichZHF.
- Improve dependencies.
---
 doc/release-notes/rl-2611.section.md |  27 ++++---
 pkgs/by-name/ec/ecapture/package.nix | 106 ++++++++++++++-------------
 2 files changed, 72 insertions(+), 61 deletions(-)

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index 7619aa29d03c..aff1e27a5f28 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -41,6 +41,10 @@
   The configuration files moved from `share/arsenik/` to `share/kanata-config-aekeynox/` and follow the upstream file layout;
   kanata configurations that include them directly must be updated. See upstream's [`kanata.kbd`](https://github.com/OneDeadKey/kanata-config-aekeynox/blob/main/kanata.kbd).
 
+- `ecapture` has been updated from 1.5.2 to [2.11.0](https://github.com/gojue/ecapture/blob/v2.11.0/CHANGELOG.md).
+  In text mode, the `tls`, `gotls` and `gnutls` modules now default to `--text-source pcapng`: they capture packets on an automatically selected network interface and decrypt them, instead of printing the data read and written by the hooked TLS functions. Use `--text-source hook` to keep the previous output, or `-i` to select the interface.
+  The package no longer sets default paths to the Nixpkgs builds of PostgreSQL, MariaDB, Bash and Zsh. Pass the binary that the traced process runs on the command line. The defaults of `--libssl`, `--gnutls` and `--nspr` remain the Nixpkgs builds of OpenSSL, GnuTLS and NSPR.
+
 - `roadrunner` has been updated from 2025.1.15 to 3.0.0, which contains several breaking changes:
   - Middleware in `http.middleware` now run left to right; reverse the list to keep the previous order.
   - The Zipkin tracing exporter has been removed; use OTLP.
@@ -82,8 +86,8 @@
   See the [upstream changelog](https://github.com/sharkdp/hyperfine/blob/v2.0.0/CHANGELOG.md#v200) for details.
 
 - `atlantis` has been updated to v0.49.0 which includes a number of breaking
-    changes to address security vulnerabilities. A fully list is available in
-    the [v0.49.0 release page](https://github.com/runatlantis/atlantis/releases/tag/v0.49.0)
+  changes to address security vulnerabilities. A fully list is available in
+  the [v0.49.0 release page](https://github.com/runatlantis/atlantis/releases/tag/v0.49.0)
 
 - `yeswiki` has been updated from 4.4.2 to 4.6.7 and now requires PHP 8.3 or newer.
   The release also removes legacy JSONP endpoints and changes several security-sensitive operations from GET to POST with CSRF tokens.
@@ -152,12 +156,12 @@
 
 - The existing `wasm32-wasi` target has become `wasm32-wasip1` and `pkgsCross.wasi32` has become `pkgsCross.wasm32-wasip1`, aligning with LLVM's nomenclature. Aliases are in place and old forms will continue to be parsed but there might be some breakage if you're relying on the exact form of these (e.g., in sysroot paths).
 
-- `sing-box` has been updated to 1.14.0, which has removed some deprecated options.  See [upstream documentation](https://sing-box.sagernet.org/migration/) for details and migration options.
+- `sing-box` has been updated to 1.14.0, which has removed some deprecated options. See [upstream documentation](https://sing-box.sagernet.org/migration/) for details and migration options.
 
 - `xray` The `allowInsecure` option is no longer supported.
 
 - `gotosocial` has been updated to 0.22.0. This release contains a very long database migration, which should not be cancelled or interrupted under any circumstances.
- -  Postgres users: Following the migration, if you encounter slowdown on Postgres specifically (ie., timing out while loading timelines) you may need to run some manual database maintenance steps. Please check https://docs.gotosocial.org/en/stable/admin/database_maintenance/#postgres.
+- Postgres users: Following the migration, if you encounter slowdown on Postgres specifically (ie., timing out while loading timelines) you may need to run some manual database maintenance steps. Please check https://docs.gotosocial.org/en/stable/admin/database_maintenance/#postgres.
 
 - `lean` now refers to Lean 4 instead of Lean 3.
   Lean 3 is unmaintained and has been removed from Nixpkgs.
@@ -285,7 +289,7 @@
   - `jetbrains.idea` and `jetbrains.idea-oss` have been renamed to `intellij-idea` and `intellij-idea-oss` respectively.
   - `jetbrains.mps` has been renamed to `jetbrains-mps`.
   - `jetbrains.gateway` has been renamed to `jetbrains-gateway`.
-  - All other IDEs have directly moved to the top-level with no prefix  (e.g. `jetbrains.pycharm` -> `pycharm`).
+  - All other IDEs have directly moved to the top-level with no prefix (e.g. `jetbrains.pycharm` -> `pycharm`).
   - `jetbrains.plugins` remains unchanged for now.
 
 - `service.soju.enableMessageLogging` option has been removed in favor of `messageStoreDriver` which supports enabling the `db` storage backend.
@@ -328,7 +332,7 @@
 - `betterdisplay` was updated from version 4.3.4 to 5.x. BetterDisplay v5 [requires macOS 26.3 or later](https://betterdisplay.pro/guide/licensing/v5-upgrade-faq/#compatibility).
 
 - `replaceVarsWith` now enables `strictDeps` and `__structuredAttrs` and passing these attributes to the function is no longer allowed.
-   By extension, `replaceVars` now also enables `strictDeps` and `__structuredAttrs`.
+  By extension, `replaceVars` now also enables `strictDeps` and `__structuredAttrs`.
 
 - `nginx` / `nginxStable` is now built without the `rtmp` nginx module by default. You can enable it again using `nginx.override { modules = [ pkgs.nginxModules.rtmp ]; }`
 
@@ -350,7 +354,7 @@
 
 - `texlive.combine` is deprecated and scheduled for removal in 27.05. Please migrate to `texliveSmall.withPackages` (see [](#sec-language-texlive-user-guide)).
 
-- `katex` has been updated from 0.16 to 0.18 and has introduced breaking changes.  See upstream changelog for details: [0.17.0](https://github.com/KaTeX/KaTeX/releases/tag/v0.17.0), [0.18.0](https://github.com/KaTeX/KaTeX/releases/tag/v0.18.0).
+- `katex` has been updated from 0.16 to 0.18 and has introduced breaking changes. See upstream changelog for details: [0.17.0](https://github.com/KaTeX/KaTeX/releases/tag/v0.17.0), [0.18.0](https://github.com/KaTeX/KaTeX/releases/tag/v0.18.0).
 
 - `pass-git-helper` has been updated to `5.x.x` which has introduced some breaking changes. See [upstream changelog](https://github.com/languitar/pass-git-helper/releases/tag/v5.0.0) for details.
 
@@ -398,9 +402,9 @@
   for details.
 
 - `services.opencloud.package` now requires explicit package selection. Possibilities are `opencloud` (the previous default) and `opencloud-production` to reflect [upstream release cycle](https://docs.opencloud.eu/docs/admin/resources/lifecycle/).
- - Users updating from `nixos-26.05` will prefer the new `opencloud-production` package.
- - Users updating from `nixos-unstable` will prefer to keep using the existing `opencloud` package.
- - Please note upstream does not support downgrading existing installations. Switching from `opencloud` to `opencloud-production` is considered a downgrade.
+- Users updating from `nixos-26.05` will prefer the new `opencloud-production` package.
+- Users updating from `nixos-unstable` will prefer to keep using the existing `opencloud` package.
+- Please note upstream does not support downgrading existing installations. Switching from `opencloud` to `opencloud-production` is considered a downgrade.
 
 - `makeSetupHook` now uses structured attributes and only makes substitutions based on the values of the `substitutions` argument - other derivation attributes are no longer considered.
 
@@ -551,8 +555,7 @@
 
 - Setting `config.allowBrokenPredicate` is deprecated in favor of
   using `config.problems.handlers.PackageName.broken = "warn"` (or `=
-  "ignore"`). For more information see [](#sec-allow-broken).
-
+"ignore"`). For more information see [](#sec-allow-broken).
 
 ### Additions and Improvements {#sec-nixpkgs-release-26.11-lib-additions-improvements}
 
diff --git a/pkgs/by-name/ec/ecapture/package.nix b/pkgs/by-name/ec/ecapture/package.nix
index 5deea8e1531c..1811e5aa008d 100644
--- a/pkgs/by-name/ec/ecapture/package.nix
+++ b/pkgs/by-name/ec/ecapture/package.nix
@@ -3,34 +3,35 @@
   fetchFromGitHub,
   bpftools,
   lib,
-  nspr,
   libpcap,
   clang,
   fd,
   go-bindata,
   glibc,
-  gnutls,
-  bashInteractive,
-  postgresql,
-  mariadb,
   openssl,
+  gnutls,
+  nspr,
   bash,
-  zsh,
   nix-update-script,
   llvmPackages,
   withNonBTF ? false,
   kernel ? null,
 }:
-
-buildGoModule rec {
+let
+  version = "2.11.0";
+  newlibpcap = libpcap.overrideAttrs (previousAttrs: {
+    configureFlags = previousAttrs.configureFlags ++ [ "--without-libnl" ];
+  });
+in
+buildGoModule {
   pname = "ecapture";
-  version = "1.5.2";
+  inherit version;
 
   src = fetchFromGitHub {
     owner = "gojue";
     repo = "ecapture";
     tag = "v${version}";
-    hash = "sha256-GWz+zlaP+kNF0G3hZJ2GJXusihGgEpxVdOlgAiHIH4s=";
+    hash = "sha256-kpF2ECFTBnCrxNsD5jALDl5mE8FM+o2h8Qv6XIEKeTc=";
     fetchSubmodules = true;
   };
 
@@ -42,16 +43,19 @@ buildGoModule rec {
     go-bindata
   ];
 
-  newlibpcap = libpcap.overrideAttrs (previousAttrs: {
-    configureFlags = previousAttrs.configureFlags ++ [ "--without-libnl" ];
-  });
-
   buildInputs = [
     newlibpcap
     glibc.static
     glibc
   ];
 
+  subPackages = [ "." ];
+  # Use same tags as upstream.
+  tags = [
+    "ebpfassets"
+    "netgo"
+  ];
+
   env.CGO_LDFLAGS = toString [
     "-lpcap"
     "-lpthread"
@@ -67,46 +71,29 @@ buildGoModule rec {
     "zerocallusedregs"
   ];
 
+  # Uprobes only fire in processes that run the hooked file. Only
+  # set the default location for the libraries in the same Nixpkgs revision link.
+  # Leave the mysqld default empty to allow detection with --pid.
   postPatch = ''
-    substituteInPlace user/config/config_gnutls_linux.go \
-      --replace-fail 'return errors.New("cant found Gnutls so load path")' 'gc.Gnutls = "${lib.getLib gnutls}/lib/libgnutls.so.30"' \
-      --replace-fail '"errors"' ' '
-
-    substituteInPlace user/module/probe_bash.go \
-      --replace-fail '/bin/bash' '${lib.getExe bashInteractive}'
-
-    substituteInPlace user/config/config_bash.go \
-      --replace-fail '/bin/bash' '${lib.getExe bashInteractive}'
-
-    substituteInPlace user/config/config_nspr_linux.go \
-      --replace-fail '/usr/lib/firefox/libnspr4.so' '${lib.getLib nspr}/lib/libnspr4.so'
-
-    substituteInPlace user/config/config_zsh.go \
-      --replace-fail '/bin/zsh' '${lib.getExe zsh}'
-
-    substituteInPlace user/module/probe_zsh.go \
-      --replace-fail '/bin/zsh' '${lib.getExe zsh}'
-
-    substituteInPlace cli/cmd/postgres.go \
-      --replace-fail '/usr/bin/postgres' '${postgresql}/bin/postgres'
+    substituteInPlace cli/cmd/tls.go \
+      --replace-fail '"libssl", ""' '"libssl", "${lib.getLib openssl}/lib/libssl.so.3"'
+    substituteInPlace cli/cmd/gnutls.go \
+      --replace-fail '"gnutls", ""' '"gnutls", "${lib.getLib gnutls}/lib/libgnutls.so.30"'
+    substituteInPlace cli/cmd/nss.go \
+      --replace-fail '"nspr", ""' '"nspr", "${lib.getLib nspr}/lib/libnspr4.so"'
 
     substituteInPlace cli/cmd/mysqld.go \
-      --replace-fail '/usr/sbin/mariadbd' '${mariadb}/bin/mariadbd'
-
-    substituteInPlace user/module/probe_mysqld.go \
-      --replace-fail '/usr/sbin/mariadbd' '${mariadb}/bin/mariadbd'
+      --replace-fail '"/usr/sbin/mariadbd"' '""'
+    substituteInPlace cli/cmd/postgres.go \
+      --replace-fail '"/usr/bin/postgres"' '""'
 
-    substituteInPlace user/config/config_openssl_linux.go \
-      --replace-fail 'return errors.New("cant found openssl so load path")' 'oc.Openssl = "${lib.getLib openssl}/lib/libssl.so.3"' \
-      --replace-fail '"errors"' ' '
+    patchShebangs .
   '';
 
   postConfigure = ''
-    sed -i '/git/d' Makefile
-    sed -i '/git/d' variables.mk
-
     substituteInPlace Makefile \
-      --replace-fail '/bin/bash' '${lib.getExe bash}'
+          --replace-fail '$(CMD_GO) run github.com/shuLhan/go-bindata/cmd/go-bindata' go-bindata \
+          --replace-fail '/bin/bash' '${lib.getExe bash}'
   ''
   + lib.optionalString withNonBTF ''
     substituteInPlace variables.mk \
@@ -114,19 +101,40 @@ buildGoModule rec {
     KERN_BUILD_PATH=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build KERN_SRC_PATH=${kernel.dev}/lib/modules/${kernel.modDirVersion}/source make ebpf_noncore
   ''
   + ''
-    make ebpf
-    go-bindata -pkg assets -o "assets/ebpf_probe.go" $(find user/bytecode -name "*.o" -printf "./%p ")
+    make assets_core
   '';
 
   checkFlags =
     let
       skippedTests = [
         "TestCheckLatest"
+        # expects the non-CO-RE bytecode, but only assets_core is embedded
+        "TestEmbeddedProbeAssetContracts"
+        # require /sys/class/net, which is missing in the sandbox
+        "TestConfigTextRaw"
+        "TestConfig_ValidateCaptureMode_Text"
+        "TestConfig_ValidateCaptureMode_Pcap"
+        "TestConfigDecryptOptions"
+        "TestConfigDefaultTextSource"
+        "TestProbe_PcapngTextDefaultStdout"
+        # require /usr/sbin/mysqld
+        "TestConfig_Validate"
+        "TestProbe_Initialize"
       ];
     in
     [ "-skip=^${builtins.concatStringsSep "$|^" skippedTests}$" ];
 
-  vendorHash = "sha256-esBALagv8J4UPYAzV2x3joF0MUxco4OHDFlL32yXe6E=";
+  # The default checkPhase only tests subPackages. Test all packages of the
+  # main module instead.
+  checkPhase = ''
+    runHook preCheck
+    # No trim path, cause test files find themself relative.
+    export GOFLAGS=''${GOFLAGS//-trimpath/}
+    buildGoDir test ./...
+    runHook postCheck
+  '';
+
+  vendorHash = "sha256-qM5RS9oCA0I+6xPYmgzkH6IXZXnvZAiWuJqn/chj030=";
 
   passthru.updateScript = nix-update-script { };
 
