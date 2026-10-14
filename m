From: "Marcel" <me@m4rc3l.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ifstate: 2.4.2 -> 2.5.3
Date: Wed, 14 Oct 2026 16:47:11 +0000
Message-ID: <574062.patch.41affa5da8ef@nixpkgs.nixlore.dev>
In-Reply-To: <574062@nixpkgs.nixlore.dev>
References: <574062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574062/commits/41affa5da8ef42339d41aae13a49f8f4ba8b217c
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/ifstate.nix |   2 -
 pkgs/by-name/if/ifstate/package.nix           | 189 +++++++++++-------
 2 files changed, 122 insertions(+), 69 deletions(-)

diff --git a/nixos/modules/services/networking/ifstate.nix b/nixos/modules/services/networking/ifstate.nix
index 2c7e15726b27..e25521ad825e 100644
--- a/nixos/modules/services/networking/ifstate.nix
+++ b/nixos/modules/services/networking/ifstate.nix
@@ -226,8 +226,6 @@ in
       };
 
       boot.initrd = {
-        network.udhcpc.enable = lib.mkDefault false;
-
         # automatic configuration of kernel modules of virtual interface types
         availableKernelModules =
           let
diff --git a/pkgs/by-name/if/ifstate/package.nix b/pkgs/by-name/if/ifstate/package.nix
index cd5238a4f09e..de3d3a38f637 100644
--- a/pkgs/by-name/if/ifstate/package.nix
+++ b/pkgs/by-name/if/ifstate/package.nix
@@ -4,9 +4,12 @@
   yq,
   python3Packages,
   fetchFromCodeberg,
+  rustPlatform,
   ethtool,
   iproute2,
   libbpf,
+  installShellFiles,
+  versionCheckHook,
   nixosTests,
   withBpf ? false,
   withConfigValidation ? true,
@@ -14,13 +17,41 @@
 }:
 
 let
-  version = "2.4.2";
+  version = "2.5.3";
   src = fetchFromCodeberg {
     owner = "routerkit";
     repo = "ifstate";
     tag = version;
-    hash = "sha256-CcqIVdqyPdTVdhyCpKpbmjYeutidpnYCVtDoZkuq4c4=";
+    hash = "sha256-V+/8v/RVsi0kzvUSbtT7ezmLnoSArkK0FHrJaWM3VL4=";
   };
+  mainProgram = "ifstatecli";
+
+  libifstate-rs = python3Packages.buildPythonApplication (finalAttrs: {
+    pname = "libifstate-rs";
+    version = "0.4.2";
+
+    src = fetchFromCodeberg {
+      owner = "routerkit";
+      repo = "libifstate-rs";
+      tag = finalAttrs.version;
+      hash = "sha256-PrF6Kxvd76DIyaoGg5kJyaAZN+3tgeyjOYT17xQ9wQY=";
+    };
+
+    cargoDeps = rustPlatform.fetchCargoVendor {
+      inherit (finalAttrs) src;
+      hash = "sha256-s8gWx7+dV3NX0dmeohhpq4X5RbT3KV/LoML9oRu3Drc=";
+    };
+
+    pyproject = true;
+
+    nativeBuildInputs = with rustPlatform; [
+      cargoSetupHook
+      maturinBuildHook
+    ];
+
+    pythonImportsCheck = [ "libifstate_rs" ];
+  });
+
   docs = stdenv.mkDerivation {
     pname = "ifstate-docs";
 
@@ -54,71 +85,95 @@ let
       runHook postBuild
     '';
   };
-  self = python3Packages.buildPythonApplication rec {
-    pname = "ifstate";
-    inherit version src;
-
-    pyproject = true;
-
-    postPatch = ''
-      substituteInPlace libifstate/routing/__init__.py \
-        --replace-fail '/usr/share/iproute2' '${iproute2}/share/iproute2'
-
-      substituteInPlace libifstate/link/base.py \
-        --replace-fail "/usr/sbin/ethtool" "${lib.getExe ethtool}"
-    ''
-    + lib.optionalString withBpf ''
-      substituteInPlace libifstate/bpf/ctypes.py \
-        --replace-fail 'libbpf.so.1' '${libbpf}/lib/libbpf.so.1'
-    '';
-
-    build-system = with python3Packages; [
-      setuptools
-    ];
-
-    dependencies =
-      with python3Packages;
-      [
-        pyroute2
-        pyyaml
-        setproctitle
-      ]
-      ++ lib.optional withConfigValidation jsonschema
-      ++ lib.optional withShellColor pygments;
-
-    pythonRemoveDeps = lib.optional (!withConfigValidation) "jsonschema";
-
-    # has no unit tests
-    doCheck = false;
-
-    pythonImportsCheck = [
-      "libifstate"
-      "ifstate"
-    ];
-
-    passthru = {
-      tests = nixosTests.ifstate;
-      features = {
-        inherit
-          withBpf
-          withConfigValidation
-          withShellColor
-          ;
-      };
-      # needed for access in schema validaten in module
-      jsonschema = "${self}/${python3Packages.python.sitePackages}/libifstate/schema/2/ifstate.conf.schema.json";
-      inherit docs;
+in
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "ifstate";
+  inherit version src;
+
+  pyproject = true;
+
+  postPatch = ''
+    substituteInPlace src/libifstate/paths.py \
+      --replace-fail "/usr/sbin/ethtool" "${lib.getExe ethtool}" \
+      --replace-fail '/usr/share/iproute2' '${iproute2}/share/iproute2'
+
+    substituteInPlace src/libifstate/hook/wrapper.sh \
+      --replace-fail ' ip ' ' ${lib.getExe' iproute2 "ip"} '
+  ''
+  + lib.optionalString withBpf ''
+    substituteInPlace src/libifstate/bpf/ctypes.py \
+      --replace-fail 'libbpf.so.1' '${libbpf}/lib/libbpf.so.1'
+  '';
+
+  build-system = with python3Packages; [
+    uv-build
+  ];
+
+  nativeBuildInputs = [
+    installShellFiles
+    python3Packages.shtab
+  ];
+
+  dependencies =
+    with python3Packages;
+    [
+      pyroute2
+      pyyaml
+      setproctitle
+      libifstate-rs
+    ]
+    ++ lib.optional withConfigValidation jsonschema
+    ++ lib.optional withShellColor pygments;
+
+  nativeCheckInputs = with python3Packages; [
+    pytestCheckHook
+    pytest-timeout
+    pytest-cov-stub
+    pytest-asyncio
+  ];
+
+  disabledTestPaths = [
+    # e2e tests, need mount etc.
+    # normal tests are in src
+    "./tests"
+  ];
+
+  pythonRemoveDeps = lib.optional (!withConfigValidation) "jsonschema";
+
+  pythonImportsCheck = [
+    "libifstate"
+    "ifstate"
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  postInstall = ''
+    installShellCompletion --cmd ${mainProgram} \
+      --bash <(shtab --shell bash --prog ${mainProgram} ifstate.ifstate.get_parser) \
+      --zsh <(shtab --shell zsh --prog ${mainProgram} ifstate.ifstate.get_parser)
+  '';
+
+  passthru = {
+    tests = nixosTests.ifstate;
+    features = {
+      inherit
+        withBpf
+        withConfigValidation
+        withShellColor
+        ;
     };
+    # needed for access in schema validation in module
+    jsonschema = "${finalAttrs.finalPackage.outPath}/${python3Packages.python.sitePackages}/libifstate/schema/2/ifstate.conf.schema.json";
+    inherit docs;
+  };
 
-    meta = {
-      description = "Manage host interface settings in a declarative manner";
-      homepage = "https://ifstate.net";
-      changelog = "https://codeberg.org/liske/ifstate/src/tag/${src.tag}/CHANGELOG.md";
-      platforms = lib.platforms.linux;
-      license = lib.licenses.gpl3Plus;
-      maintainers = with lib.maintainers; [ marcel ];
-      mainProgram = "ifstatecli";
-    };
+  meta = {
+    description = "Manage host interface settings in a declarative manner";
+    homepage = "https://ifstate.net";
+    changelog = "https://codeberg.org/routerkit/ifstate/src/tag/${finalAttrs.src.tag}/CHANGELOG.md";
+    platforms = lib.platforms.linux;
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ marcel ];
+    inherit mainProgram;
   };
-in
-self
+})
