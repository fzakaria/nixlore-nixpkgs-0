From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/17] influxdb2{,-{server,cli,token-manipulator,provision}}: move to pkgs/by-name
Date: Wed, 18 Feb 2026 23:03:48 +0000
Message-ID: <491903.patch.c7056f991207@nixpkgs.nixlore.dev>
In-Reply-To: <491903@nixpkgs.nixlore.dev>
References: <491903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491903/commits/c7056f99120705775d5f815961204b02a1c80e99
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/in/influxdb2-cli/package.nix     |  48 ++++++
 .../in/influxdb2-provision/package.nix        |  38 +++++
 .../influxdb2-server/fix-unsigned-char.patch  |  13 ++
 pkgs/by-name/in/influxdb2-server/package.nix  | 143 ++++++++++++++++++
 .../influxdb2-token-manipulator/package.nix   |  27 ++++
 pkgs/by-name/in/influxdb2/package.nix         |  16 ++
 pkgs/servers/nosql/influxdb2/cli.nix          |  48 ------
 pkgs/servers/nosql/influxdb2/combined.nix     |  12 --
 pkgs/servers/nosql/influxdb2/default.nix      | 143 ------------------
 .../nosql/influxdb2/fix-unsigned-char.patch   |  13 --
 pkgs/servers/nosql/influxdb2/provision.nix    |  38 -----
 .../nosql/influxdb2/token-manipulator.nix     |  27 ----
 pkgs/top-level/all-packages.nix               |   9 --
 13 files changed, 285 insertions(+), 290 deletions(-)
 create mode 100644 pkgs/by-name/in/influxdb2-cli/package.nix
 create mode 100644 pkgs/by-name/in/influxdb2-provision/package.nix
 create mode 100644 pkgs/by-name/in/influxdb2-server/fix-unsigned-char.patch
 create mode 100644 pkgs/by-name/in/influxdb2-server/package.nix
 create mode 100644 pkgs/by-name/in/influxdb2-token-manipulator/package.nix
 create mode 100644 pkgs/by-name/in/influxdb2/package.nix
 delete mode 100644 pkgs/servers/nosql/influxdb2/cli.nix
 delete mode 100644 pkgs/servers/nosql/influxdb2/combined.nix
 delete mode 100644 pkgs/servers/nosql/influxdb2/default.nix
 delete mode 100644 pkgs/servers/nosql/influxdb2/fix-unsigned-char.patch
 delete mode 100644 pkgs/servers/nosql/influxdb2/provision.nix
 delete mode 100644 pkgs/servers/nosql/influxdb2/token-manipulator.nix

diff --git a/pkgs/by-name/in/influxdb2-cli/package.nix b/pkgs/by-name/in/influxdb2-cli/package.nix
new file mode 100644
index 000000000000..c7833547a8a3
--- /dev/null
+++ b/pkgs/by-name/in/influxdb2-cli/package.nix
@@ -0,0 +1,48 @@
+{
+  buildGoModule,
+  fetchFromGitHub,
+  installShellFiles,
+  lib,
+  stdenv,
+}:
+
+let
+  version = "2.7.5";
+
+  src = fetchFromGitHub {
+    owner = "influxdata";
+    repo = "influx-cli";
+    rev = "v${version}";
+    sha256 = "sha256-0Gyoy9T5pA+40k8kKybWBMtOfpKZxw3Vvp4ZB4ptcJs=";
+  };
+
+in
+buildGoModule {
+  pname = "influx-cli";
+  version = version;
+  inherit src;
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  vendorHash = "sha256-Ov0TPoMm0qi7kkWUUni677sCP1LwkT9+n3KHcAlQkDA=";
+  subPackages = [ "cmd/influx" ];
+
+  ldflags = [
+    "-X main.commit=v${version}"
+    "-X main.version=${version}"
+  ];
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd influx \
+      --bash <($out/bin/influx completion bash) \
+      --zsh  <($out/bin/influx completion zsh)
+  '';
+
+  meta = {
+    description = "CLI for managing resources in InfluxDB v2";
+    license = lib.licenses.mit;
+    homepage = "https://influxdata.com/";
+    maintainers = [ ];
+    mainProgram = "influx";
+  };
+}
diff --git a/pkgs/by-name/in/influxdb2-provision/package.nix b/pkgs/by-name/in/influxdb2-provision/package.nix
new file mode 100644
index 000000000000..40fb2e9accfb
--- /dev/null
+++ b/pkgs/by-name/in/influxdb2-provision/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  python3Packages,
+  makeWrapper,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "influxdb2-provision";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "oddlama";
+    repo = "influxdb2-provision";
+    rev = "v${version}";
+    hash = "sha256-kgpUtXmwy9buupNzQj/6AIeN8XG2x0XjIckK3WIFC+I=";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+  buildInputs = [
+    python3Packages.python
+    python3Packages.influxdb-client
+  ];
+
+  installPhase = ''
+    install -Dm0555 influxdb2-provision.py $out/bin/influxdb2-provision
+    wrapProgram $out/bin/influxdb2-provision --prefix PYTHONPATH : "$PYTHONPATH"
+  '';
+
+  meta = {
+    description = "Small utility to help provisioning influxdb2";
+    homepage = "https://github.com/oddlama/influxdb2-provision";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ oddlama ];
+    mainProgram = "influxdb2-provision";
+  };
+}
diff --git a/pkgs/by-name/in/influxdb2-server/fix-unsigned-char.patch b/pkgs/by-name/in/influxdb2-server/fix-unsigned-char.patch
new file mode 100644
index 000000000000..173e5b30e5ee
--- /dev/null
+++ b/pkgs/by-name/in/influxdb2-server/fix-unsigned-char.patch
@@ -0,0 +1,13 @@
+diff --git a/flux/src/cffi.rs b/flux/src/cffi.rs
+index ba18e3d5..0c1badf8 100644
+--- a/flux/src/cffi.rs
++++ b/flux/src/cffi.rs
+@@ -1149,7 +1149,7 @@ from(bucket: v.bucket)
+     fn parse_with_invalid_utf8() {
+         let cfname = CString::new("foo.flux").unwrap();
+         let cfname_ptr: *const c_char = cfname.as_ptr();
+-        let v: Vec<c_char> = vec![-61, 0];
++        let v: Vec<c_char> = vec![-61i8 as c_char, 0];
+         let csrc: *const c_char = &v[0];
+         // Safety: both pointers are valid
+         let pkg = unsafe { flux_parse(cfname_ptr, csrc) };
diff --git a/pkgs/by-name/in/influxdb2-server/package.nix b/pkgs/by-name/in/influxdb2-server/package.nix
new file mode 100644
index 000000000000..48e445feae34
--- /dev/null
+++ b/pkgs/by-name/in/influxdb2-server/package.nix
@@ -0,0 +1,143 @@
+{
+  buildGoModule,
+  fetchFromGitHub,
+  fetchurl,
+  fetchpatch,
+  go-bindata,
+  lib,
+  perl,
+  pkg-config,
+  rustPlatform,
+  stdenv,
+  libiconv,
+  nixosTests,
+}:
+
+let
+  version = "2.7.12";
+  ui_version = "OSS-v2.7.12";
+  libflux_version = "0.196.1";
+
+  src = fetchFromGitHub {
+    owner = "influxdata";
+    repo = "influxdb";
+    rev = "v${version}";
+    hash = "sha256-FwvcKxCozMqJulDDCFDgp7MYJwMq/9XZ6g2q2lIgFc0=";
+  };
+
+  ui = fetchurl {
+    url = "https://github.com/influxdata/ui/releases/download/${ui_version}/build.tar.gz";
+    hash = "sha256-aC+GYMaxYKkY9GMaeRx22hQ3xi3kfWpaTLC9ajqOaAA=";
+  };
+
+  flux = rustPlatform.buildRustPackage (finalAttrs: {
+    pname = "libflux";
+    version = libflux_version;
+    src = fetchFromGitHub {
+      owner = "influxdata";
+      repo = "flux";
+      rev = "v${libflux_version}";
+      hash = "sha256-935aN2SxfNZvpG90rXuqZ2OTpSGLgiBDbZsBoG0WUvU=";
+    };
+    patches = [
+      # https://github.com/influxdata/flux/pull/5542
+      ./fix-unsigned-char.patch
+    ];
+    # Don't fail on warnings
+    postPatch = ''
+      substituteInPlace flux/Cargo.toml \
+        --replace-fail 'default = ["strict", ' 'default = ['
+      substituteInPlace flux-core/Cargo.toml \
+        --replace-fail 'default = ["strict"]' 'default = []'
+    '';
+    sourceRoot = "${finalAttrs.src.name}/libflux";
+
+    cargoHash = "sha256-A6j/lb47Ob+Po8r1yvqBXDVP0Hf7cNz8WFZqiVUJj+Y=";
+    nativeBuildInputs = [ rustPlatform.bindgenHook ];
+    buildInputs = lib.optional stdenv.hostPlatform.isDarwin libiconv;
+    pkgcfg = ''
+      Name: flux
+      Version: ${libflux_version}
+      Description: Library for the InfluxData Flux engine
+      Cflags: -I/out/include
+      Libs: -L/out/lib -lflux -lpthread
+    '';
+    passAsFile = [ "pkgcfg" ];
+    postInstall = ''
+      mkdir -p $out/include $out/pkgconfig
+      cp -r $NIX_BUILD_TOP/${finalAttrs.src.name}/libflux/include/influxdata $out/include
+      substitute $pkgcfgPath $out/pkgconfig/flux.pc \
+        --replace-fail /out $out
+    ''
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      install_name_tool -id $out/lib/libflux.dylib $out/lib/libflux.dylib
+    '';
+  });
+in
+buildGoModule {
+  pname = "influxdb";
+  version = version;
+  inherit src;
+
+  nativeBuildInputs = [
+    go-bindata
+    pkg-config
+    perl
+  ];
+
+  vendorHash = "sha256-B4w8+UaewujKVr98MFhRh2c6UMOdB+TE/mOT+cy2pHk=";
+  subPackages = [
+    "cmd/influxd"
+    "cmd/telemetryd"
+  ];
+
+  env.PKG_CONFIG_PATH = "${flux}/pkgconfig";
+
+  postPatch = ''
+    # use go-bindata from environment
+    substituteInPlace static/static.go \
+      --replace-fail 'go run github.com/kevinburke/go-bindata/' ""
+  '';
+
+  # Check that libflux and the UI are at the right version, and embed
+  # the UI assets into the Go source tree.
+  preBuild = ''
+    (
+      flux_ver=$(grep github.com/influxdata/flux go.mod | awk '{print $2}')
+      if [ "$flux_ver" != "v${libflux_version}" ]; then
+        echo "go.mod wants libflux $flux_ver, but nix derivation provides ${libflux_version}"
+        exit 1
+      fi
+
+      ui_ver=$(egrep 'UI_RELEASE=".*"' scripts/fetch-ui-assets.sh | cut -d'"' -f2)
+      if [ "$ui_ver" != "${ui_version}" ]; then
+        echo "scripts/fetch-ui-assets.sh wants UI $ui_ver, but nix derivation provides ${ui_version}"
+        exit 1
+      fi
+    )
+
+    mkdir -p static/data
+    tar -xzf ${ui} -C static/data
+    pushd static
+    go generate
+    popd
+  '';
+
+  tags = [ "assets" ];
+
+  ldflags = [
+    "-X main.commit=v${version}"
+    "-X main.version=${version}"
+  ];
+
+  passthru.tests = {
+    inherit (nixosTests) influxdb2;
+  };
+
+  meta = {
+    description = "Open-source distributed time series database";
+    license = lib.licenses.mit;
+    homepage = "https://influxdata.com/";
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/by-name/in/influxdb2-token-manipulator/package.nix b/pkgs/by-name/in/influxdb2-token-manipulator/package.nix
new file mode 100644
index 000000000000..3dbb87f2b4b7
--- /dev/null
+++ b/pkgs/by-name/in/influxdb2-token-manipulator/package.nix
@@ -0,0 +1,27 @@
+{
+  buildGoModule,
+  fetchFromGitHub,
+  lib,
+}:
+
+buildGoModule rec {
+  pname = "influxdb2-token-manipulator";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "oddlama";
+    repo = "influxdb2-token-manipulator";
+    rev = "v${version}";
+    hash = "sha256-9glz+TdqvGJgSsbLm4J/fn7kzMC75z74/jxZrEZiooc=";
+  };
+
+  vendorHash = "sha256-zBZk7JbNILX18g9+2ukiESnFtnIVWhdN/J/MBhIITh8=";
+
+  meta = {
+    description = "Utility program to manipulate influxdb api tokens for declarative setups";
+    homepage = "https://github.com/oddlama/influxdb2-token-manipulator";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ oddlama ];
+    mainProgram = "influxdb2-token-manipulator";
+  };
+}
diff --git a/pkgs/by-name/in/influxdb2/package.nix b/pkgs/by-name/in/influxdb2/package.nix
new file mode 100644
index 000000000000..f58b4bc7d3fa
--- /dev/null
+++ b/pkgs/by-name/in/influxdb2/package.nix
@@ -0,0 +1,16 @@
+# For backwards compatibility with older versions of influxdb2,
+# which bundled the server and CLI into the same derivation. Will be
+# removed in a few releases.
+# - David Anderson 2021-12-16 in 84bc3a02807fd
+{
+  buildEnv,
+  influxdb2-server,
+  influxdb2-cli,
+}:
+buildEnv {
+  name = "influxdb2";
+  paths = [
+    influxdb2-server
+    influxdb2-cli
+  ];
+}
diff --git a/pkgs/servers/nosql/influxdb2/cli.nix b/pkgs/servers/nosql/influxdb2/cli.nix
deleted file mode 100644
index c7833547a8a3..000000000000
--- a/pkgs/servers/nosql/influxdb2/cli.nix
+++ /dev/null
@@ -1,48 +0,0 @@
-{
-  buildGoModule,
-  fetchFromGitHub,
-  installShellFiles,
-  lib,
-  stdenv,
-}:
-
-let
-  version = "2.7.5";
-
-  src = fetchFromGitHub {
-    owner = "influxdata";
-    repo = "influx-cli";
-    rev = "v${version}";
-    sha256 = "sha256-0Gyoy9T5pA+40k8kKybWBMtOfpKZxw3Vvp4ZB4ptcJs=";
-  };
-
-in
-buildGoModule {
-  pname = "influx-cli";
-  version = version;
-  inherit src;
-
-  nativeBuildInputs = [ installShellFiles ];
-
-  vendorHash = "sha256-Ov0TPoMm0qi7kkWUUni677sCP1LwkT9+n3KHcAlQkDA=";
-  subPackages = [ "cmd/influx" ];
-
-  ldflags = [
-    "-X main.commit=v${version}"
-    "-X main.version=${version}"
-  ];
-
-  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
-    installShellCompletion --cmd influx \
-      --bash <($out/bin/influx completion bash) \
-      --zsh  <($out/bin/influx completion zsh)
-  '';
-
-  meta = {
-    description = "CLI for managing resources in InfluxDB v2";
-    license = lib.licenses.mit;
-    homepage = "https://influxdata.com/";
-    maintainers = [ ];
-    mainProgram = "influx";
-  };
-}
diff --git a/pkgs/servers/nosql/influxdb2/combined.nix b/pkgs/servers/nosql/influxdb2/combined.nix
deleted file mode 100644
index 285c94d01580..000000000000
--- a/pkgs/servers/nosql/influxdb2/combined.nix
+++ /dev/null
@@ -1,12 +0,0 @@
-{
-  buildEnv,
-  influxdb2-server,
-  influxdb2-cli,
-}:
-buildEnv {
-  name = "influxdb2";
-  paths = [
-    influxdb2-server
-    influxdb2-cli
-  ];
-}
diff --git a/pkgs/servers/nosql/influxdb2/default.nix b/pkgs/servers/nosql/influxdb2/default.nix
deleted file mode 100644
index 48e445feae34..000000000000
--- a/pkgs/servers/nosql/influxdb2/default.nix
+++ /dev/null
@@ -1,143 +0,0 @@
-{
-  buildGoModule,
-  fetchFromGitHub,
-  fetchurl,
-  fetchpatch,
-  go-bindata,
-  lib,
-  perl,
-  pkg-config,
-  rustPlatform,
-  stdenv,
-  libiconv,
-  nixosTests,
-}:
-
-let
-  version = "2.7.12";
-  ui_version = "OSS-v2.7.12";
-  libflux_version = "0.196.1";
-
-  src = fetchFromGitHub {
-    owner = "influxdata";
-    repo = "influxdb";
-    rev = "v${version}";
-    hash = "sha256-FwvcKxCozMqJulDDCFDgp7MYJwMq/9XZ6g2q2lIgFc0=";
-  };
-
-  ui = fetchurl {
-    url = "https://github.com/influxdata/ui/releases/download/${ui_version}/build.tar.gz";
-    hash = "sha256-aC+GYMaxYKkY9GMaeRx22hQ3xi3kfWpaTLC9ajqOaAA=";
-  };
-
-  flux = rustPlatform.buildRustPackage (finalAttrs: {
-    pname = "libflux";
-    version = libflux_version;
-    src = fetchFromGitHub {
-      owner = "influxdata";
-      repo = "flux";
-      rev = "v${libflux_version}";
-      hash = "sha256-935aN2SxfNZvpG90rXuqZ2OTpSGLgiBDbZsBoG0WUvU=";
-    };
-    patches = [
-      # https://github.com/influxdata/flux/pull/5542
-      ./fix-unsigned-char.patch
-    ];
-    # Don't fail on warnings
-    postPatch = ''
-      substituteInPlace flux/Cargo.toml \
-        --replace-fail 'default = ["strict", ' 'default = ['
-      substituteInPlace flux-core/Cargo.toml \
-        --replace-fail 'default = ["strict"]' 'default = []'
-    '';
-    sourceRoot = "${finalAttrs.src.name}/libflux";
-
-    cargoHash = "sha256-A6j/lb47Ob+Po8r1yvqBXDVP0Hf7cNz8WFZqiVUJj+Y=";
-    nativeBuildInputs = [ rustPlatform.bindgenHook ];
-    buildInputs = lib.optional stdenv.hostPlatform.isDarwin libiconv;
-    pkgcfg = ''
-      Name: flux
-      Version: ${libflux_version}
-      Description: Library for the InfluxData Flux engine
-      Cflags: -I/out/include
-      Libs: -L/out/lib -lflux -lpthread
-    '';
-    passAsFile = [ "pkgcfg" ];
-    postInstall = ''
-      mkdir -p $out/include $out/pkgconfig
-      cp -r $NIX_BUILD_TOP/${finalAttrs.src.name}/libflux/include/influxdata $out/include
-      substitute $pkgcfgPath $out/pkgconfig/flux.pc \
-        --replace-fail /out $out
-    ''
-    + lib.optionalString stdenv.hostPlatform.isDarwin ''
-      install_name_tool -id $out/lib/libflux.dylib $out/lib/libflux.dylib
-    '';
-  });
-in
-buildGoModule {
-  pname = "influxdb";
-  version = version;
-  inherit src;
-
-  nativeBuildInputs = [
-    go-bindata
-    pkg-config
-    perl
-  ];
-
-  vendorHash = "sha256-B4w8+UaewujKVr98MFhRh2c6UMOdB+TE/mOT+cy2pHk=";
-  subPackages = [
-    "cmd/influxd"
-    "cmd/telemetryd"
-  ];
-
-  env.PKG_CONFIG_PATH = "${flux}/pkgconfig";
-
-  postPatch = ''
-    # use go-bindata from environment
-    substituteInPlace static/static.go \
-      --replace-fail 'go run github.com/kevinburke/go-bindata/' ""
-  '';
-
-  # Check that libflux and the UI are at the right version, and embed
-  # the UI assets into the Go source tree.
-  preBuild = ''
-    (
-      flux_ver=$(grep github.com/influxdata/flux go.mod | awk '{print $2}')
-      if [ "$flux_ver" != "v${libflux_version}" ]; then
-        echo "go.mod wants libflux $flux_ver, but nix derivation provides ${libflux_version}"
-        exit 1
-      fi
-
-      ui_ver=$(egrep 'UI_RELEASE=".*"' scripts/fetch-ui-assets.sh | cut -d'"' -f2)
-      if [ "$ui_ver" != "${ui_version}" ]; then
-        echo "scripts/fetch-ui-assets.sh wants UI $ui_ver, but nix derivation provides ${ui_version}"
-        exit 1
-      fi
-    )
-
-    mkdir -p static/data
-    tar -xzf ${ui} -C static/data
-    pushd static
-    go generate
-    popd
-  '';
-
-  tags = [ "assets" ];
-
-  ldflags = [
-    "-X main.commit=v${version}"
-    "-X main.version=${version}"
-  ];
-
-  passthru.tests = {
-    inherit (nixosTests) influxdb2;
-  };
-
-  meta = {
-    description = "Open-source distributed time series database";
-    license = lib.licenses.mit;
-    homepage = "https://influxdata.com/";
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/servers/nosql/influxdb2/fix-unsigned-char.patch b/pkgs/servers/nosql/influxdb2/fix-unsigned-char.patch
deleted file mode 100644
index 173e5b30e5ee..000000000000
--- a/pkgs/servers/nosql/influxdb2/fix-unsigned-char.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/flux/src/cffi.rs b/flux/src/cffi.rs
-index ba18e3d5..0c1badf8 100644
---- a/flux/src/cffi.rs
-+++ b/flux/src/cffi.rs
-@@ -1149,7 +1149,7 @@ from(bucket: v.bucket)
-     fn parse_with_invalid_utf8() {
-         let cfname = CString::new("foo.flux").unwrap();
-         let cfname_ptr: *const c_char = cfname.as_ptr();
--        let v: Vec<c_char> = vec![-61, 0];
-+        let v: Vec<c_char> = vec![-61i8 as c_char, 0];
-         let csrc: *const c_char = &v[0];
-         // Safety: both pointers are valid
-         let pkg = unsafe { flux_parse(cfname_ptr, csrc) };
diff --git a/pkgs/servers/nosql/influxdb2/provision.nix b/pkgs/servers/nosql/influxdb2/provision.nix
deleted file mode 100644
index 40fb2e9accfb..000000000000
--- a/pkgs/servers/nosql/influxdb2/provision.nix
+++ /dev/null
@@ -1,38 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  python3Packages,
-  makeWrapper,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "influxdb2-provision";
-  version = "1.0.0";
-
-  src = fetchFromGitHub {
-    owner = "oddlama";
-    repo = "influxdb2-provision";
-    rev = "v${version}";
-    hash = "sha256-kgpUtXmwy9buupNzQj/6AIeN8XG2x0XjIckK3WIFC+I=";
-  };
-
-  nativeBuildInputs = [ makeWrapper ];
-  buildInputs = [
-    python3Packages.python
-    python3Packages.influxdb-client
-  ];
-
-  installPhase = ''
-    install -Dm0555 influxdb2-provision.py $out/bin/influxdb2-provision
-    wrapProgram $out/bin/influxdb2-provision --prefix PYTHONPATH : "$PYTHONPATH"
-  '';
-
-  meta = {
-    description = "Small utility to help provisioning influxdb2";
-    homepage = "https://github.com/oddlama/influxdb2-provision";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ oddlama ];
-    mainProgram = "influxdb2-provision";
-  };
-}
diff --git a/pkgs/servers/nosql/influxdb2/token-manipulator.nix b/pkgs/servers/nosql/influxdb2/token-manipulator.nix
deleted file mode 100644
index 3dbb87f2b4b7..000000000000
--- a/pkgs/servers/nosql/influxdb2/token-manipulator.nix
+++ /dev/null
@@ -1,27 +0,0 @@
-{
-  buildGoModule,
-  fetchFromGitHub,
-  lib,
-}:
-
-buildGoModule rec {
-  pname = "influxdb2-token-manipulator";
-  version = "1.0.0";
-
-  src = fetchFromGitHub {
-    owner = "oddlama";
-    repo = "influxdb2-token-manipulator";
-    rev = "v${version}";
-    hash = "sha256-9glz+TdqvGJgSsbLm4J/fn7kzMC75z74/jxZrEZiooc=";
-  };
-
-  vendorHash = "sha256-zBZk7JbNILX18g9+2ukiESnFtnIVWhdN/J/MBhIITh8=";
-
-  meta = {
-    description = "Utility program to manipulate influxdb api tokens for declarative setups";
-    homepage = "https://github.com/oddlama/influxdb2-token-manipulator";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ oddlama ];
-    mainProgram = "influxdb2-token-manipulator";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1ec66b11f4c6..fcd7247313a4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8371,15 +8371,6 @@ with pkgs;
     boost = boost179.override { enableShared = false; };
   };
 
-  influxdb2-server = callPackage ../servers/nosql/influxdb2 { };
-  influxdb2-cli = callPackage ../servers/nosql/influxdb2/cli.nix { };
-  influxdb2-token-manipulator = callPackage ../servers/nosql/influxdb2/token-manipulator.nix { };
-  influxdb2-provision = callPackage ../servers/nosql/influxdb2/provision.nix { };
-  # For backwards compatibility with older versions of influxdb2,
-  # which bundled the server and CLI into the same derivation. Will be
-  # removed in a few releases.
-  influxdb2 = callPackage ../servers/nosql/influxdb2/combined.nix { };
-
   mysql80 = callPackage ../servers/sql/mysql/8.0.x.nix {
     inherit (darwin) developer_cmds DarwinTools;
     boost = boost177; # Configure checks for specific version.
