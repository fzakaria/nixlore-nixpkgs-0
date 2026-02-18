From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/17] influxdb: move to pkgs/by-name
Date: Wed, 18 Feb 2026 23:03:47 +0000
Message-ID: <491903.patch.1196da7359a1@nixpkgs.nixlore.dev>
In-Reply-To: <491903@nixpkgs.nixlore.dev>
References: <491903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491903/commits/1196da7359a1c10a7813d1d89de85a6dbe0d70b4
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 .../in/influxdb/fix-unsigned-char.patch       |  13 +++
 pkgs/by-name/in/influxdb/package.nix          | 107 ++++++++++++++++++
 pkgs/servers/nosql/influxdb/default.nix       | 107 ------------------
 pkgs/top-level/all-packages.nix               |   1 -
 4 files changed, 120 insertions(+), 108 deletions(-)
 create mode 100644 pkgs/by-name/in/influxdb/fix-unsigned-char.patch
 create mode 100644 pkgs/by-name/in/influxdb/package.nix
 delete mode 100644 pkgs/servers/nosql/influxdb/default.nix

diff --git a/pkgs/by-name/in/influxdb/fix-unsigned-char.patch b/pkgs/by-name/in/influxdb/fix-unsigned-char.patch
new file mode 100644
index 000000000000..173e5b30e5ee
--- /dev/null
+++ b/pkgs/by-name/in/influxdb/fix-unsigned-char.patch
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
diff --git a/pkgs/by-name/in/influxdb/package.nix b/pkgs/by-name/in/influxdb/package.nix
new file mode 100644
index 000000000000..01ffe864b954
--- /dev/null
+++ b/pkgs/by-name/in/influxdb/package.nix
@@ -0,0 +1,107 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  stdenv,
+  pkg-config,
+  rustPlatform,
+  libiconv,
+  nixosTests,
+}:
+
+let
+  libflux_version = "0.196.1";
+
+  # This is copied from influxdb2 with the required flux version
+  flux = rustPlatform.buildRustPackage rec {
+    pname = "libflux";
+    version = libflux_version;
+    src = fetchFromGitHub {
+      owner = "influxdata";
+      repo = "flux";
+      tag = "v${libflux_version}";
+      hash = "sha256-935aN2SxfNZvpG90rXuqZ2OTpSGLgiBDbZsBoG0WUvU=";
+    };
+    patches = [
+      # https://github.com/influxdata/flux/pull/5542
+      ./fix-unsigned-char.patch
+    ];
+
+    # Don't fail on missing code documentation and allow dead_code/lifetime/unused_assignments warnings
+    postPatch = ''
+      substituteInPlace flux-core/src/lib.rs \
+        --replace-fail "deny(warnings, missing_docs))]" "deny(warnings), allow(dead_code, mismatched_lifetime_syntaxes, unused_assignments))]"
+    '';
+    sourceRoot = "${src.name}/libflux";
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
+      cp -r $NIX_BUILD_TOP/source/libflux/include/influxdata $out/include
+      substitute $pkgcfgPath $out/pkgconfig/flux.pc \
+        --replace-fail /out $out
+    ''
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      install_name_tool -id $out/lib/libflux.dylib $out/lib/libflux.dylib
+    '';
+  };
+in
+buildGoModule rec {
+  pname = "influxdb";
+  version = "1.12.2";
+
+  src = fetchFromGitHub {
+    owner = "influxdata";
+    repo = "influxdb";
+    rev = "v${version}";
+    hash = "sha256-Q05mKmAXxrk7IVNxUD8HHNKnWCxmNCdsr6NK7d7vOHM=";
+  };
+
+  vendorHash = "sha256-+6fOq/2YVz74Loy1pVLVRTr4OQm/fEBNtHy3+FQn51A=";
+
+  nativeBuildInputs = [ pkg-config ];
+
+  env.PKG_CONFIG_PATH = "${flux}/pkgconfig";
+
+  # Check that libflux is at the right version
+  preBuild = ''
+    flux_ver=$(grep github.com/influxdata/flux go.mod | awk '{print $2}')
+    if [ "$flux_ver" != "v${libflux_version}" ]; then
+      echo "go.mod wants libflux $flux_ver, but nix derivation provides ${libflux_version}"
+      exit 1
+    fi
+  '';
+
+  doCheck = false;
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=${version}"
+  ];
+
+  excludedPackages = "test";
+
+  passthru.tests = {
+    inherit (nixosTests) influxdb;
+  };
+
+  meta = {
+    description = "Open-source distributed time series database";
+    license = lib.licenses.mit;
+    homepage = "https://influxdata.com/";
+    maintainers = with lib.maintainers; [
+      zimbatm
+    ];
+  };
+}
diff --git a/pkgs/servers/nosql/influxdb/default.nix b/pkgs/servers/nosql/influxdb/default.nix
deleted file mode 100644
index c3ad95d7dc40..000000000000
--- a/pkgs/servers/nosql/influxdb/default.nix
+++ /dev/null
@@ -1,107 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-  stdenv,
-  pkg-config,
-  rustPlatform,
-  libiconv,
-  nixosTests,
-}:
-
-let
-  libflux_version = "0.196.1";
-
-  # This is copied from influxdb2 with the required flux version
-  flux = rustPlatform.buildRustPackage rec {
-    pname = "libflux";
-    version = libflux_version;
-    src = fetchFromGitHub {
-      owner = "influxdata";
-      repo = "flux";
-      tag = "v${libflux_version}";
-      hash = "sha256-935aN2SxfNZvpG90rXuqZ2OTpSGLgiBDbZsBoG0WUvU=";
-    };
-    patches = [
-      # https://github.com/influxdata/flux/pull/5542
-      ../influxdb2/fix-unsigned-char.patch
-    ];
-
-    # Don't fail on missing code documentation and allow dead_code/lifetime/unused_assignments warnings
-    postPatch = ''
-      substituteInPlace flux-core/src/lib.rs \
-        --replace-fail "deny(warnings, missing_docs))]" "deny(warnings), allow(dead_code, mismatched_lifetime_syntaxes, unused_assignments))]"
-    '';
-    sourceRoot = "${src.name}/libflux";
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
-      cp -r $NIX_BUILD_TOP/source/libflux/include/influxdata $out/include
-      substitute $pkgcfgPath $out/pkgconfig/flux.pc \
-        --replace-fail /out $out
-    ''
-    + lib.optionalString stdenv.hostPlatform.isDarwin ''
-      install_name_tool -id $out/lib/libflux.dylib $out/lib/libflux.dylib
-    '';
-  };
-in
-buildGoModule rec {
-  pname = "influxdb";
-  version = "1.12.2";
-
-  src = fetchFromGitHub {
-    owner = "influxdata";
-    repo = "influxdb";
-    rev = "v${version}";
-    hash = "sha256-Q05mKmAXxrk7IVNxUD8HHNKnWCxmNCdsr6NK7d7vOHM=";
-  };
-
-  vendorHash = "sha256-+6fOq/2YVz74Loy1pVLVRTr4OQm/fEBNtHy3+FQn51A=";
-
-  nativeBuildInputs = [ pkg-config ];
-
-  env.PKG_CONFIG_PATH = "${flux}/pkgconfig";
-
-  # Check that libflux is at the right version
-  preBuild = ''
-    flux_ver=$(grep github.com/influxdata/flux go.mod | awk '{print $2}')
-    if [ "$flux_ver" != "v${libflux_version}" ]; then
-      echo "go.mod wants libflux $flux_ver, but nix derivation provides ${libflux_version}"
-      exit 1
-    fi
-  '';
-
-  doCheck = false;
-
-  ldflags = [
-    "-s"
-    "-w"
-    "-X main.version=${version}"
-  ];
-
-  excludedPackages = "test";
-
-  passthru.tests = {
-    inherit (nixosTests) influxdb;
-  };
-
-  meta = {
-    description = "Open-source distributed time series database";
-    license = lib.licenses.mit;
-    homepage = "https://influxdata.com/";
-    maintainers = with lib.maintainers; [
-      zimbatm
-    ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 57b5898b98ad..1ec66b11f4c6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8371,7 +8371,6 @@ with pkgs;
     boost = boost179.override { enableShared = false; };
   };
 
-  influxdb = callPackage ../servers/nosql/influxdb { };
   influxdb2-server = callPackage ../servers/nosql/influxdb2 { };
   influxdb2-cli = callPackage ../servers/nosql/influxdb2/cli.nix { };
   influxdb2-token-manipulator = callPackage ../servers/nosql/influxdb2/token-manipulator.nix { };
