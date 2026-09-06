From: "S0AndS0" <strangerthanbland@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xtables-addons: init at 3.31 and adjust iptables
Date: Sun, 06 Sep 2026 18:39:39 +0000
Message-ID: <560635.patch.4438b33b3072@nixpkgs.nixlore.dev>
In-Reply-To: <560635@nixpkgs.nixlore.dev>
References: <560635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560635/commits/4438b33b3072928e6dde169dd3e2f005a3377d88
X-GitHub-Login: S0AndS0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Enable but without kernel modules;

```nix
{ pkgs, ... }:
let
  iptables = pkgs.iptables.override {
    xtablesAddons = true;
  };
in
{
  networking.firewall = {
    enable = true;
    package = iptables;
  };
}
```

Enable and build with kernel modules;

```nix
{
  config,
  pkgs,
  ...
}:
let
  xtables-addons = pkgs.xtables-addons.override {
    kernel = config.boot.kernelPackages.kernel;
  };

  iptables = pkgs.iptables.override {
    inherit xtables-addons;
    xtablesAddons = true;
  };
in
{
  networking.firewall = {
    enable = true;
    package = iptables;
  };

  boot.extraModulePackages = [
    xtables-addons
  ];
}
```

Enable and build with kernel modules and auto-load select modules;

```nix
{
  config,
  pkgs,
  ...
}:
let
  xtables-addons = pkgs.xtables-addons.override {
    kernel = config.boot.kernelPackages.kernel;
  };

  iptables = pkgs.iptables.override {
    inherit xtables-addons;
    xtablesAddons = true;
  };
in
{
  networking.firewall = {
    enable = true;
    package = iptables;
  };

  boot.extraModulePackages = [
    xtables-addons
  ];

  boot.kernelModules = [
    "xt_TARPIT"
    /* ... */
  ];
}
```
---
 pkgs/by-name/ip/iptables/package.nix       | 27 ++++---
 pkgs/by-name/xt/xtables-addons/package.nix | 86 ++++++++++++++++++++++
 2 files changed, 104 insertions(+), 9 deletions(-)
 create mode 100644 pkgs/by-name/xt/xtables-addons/package.nix

diff --git a/pkgs/by-name/ip/iptables/package.nix b/pkgs/by-name/ip/iptables/package.nix
index edac9389c652..f50326d3bff8 100644
--- a/pkgs/by-name/ip/iptables/package.nix
+++ b/pkgs/by-name/ip/iptables/package.nix
@@ -16,6 +16,8 @@
   bashNonInteractive,
   nftablesCompat ? true,
   gitUpdater,
+  xtablesAddons ? false,
+  xtables-addons,
 
   # For tests
   vmTools,
@@ -77,15 +79,22 @@ stdenv.mkDerivation (finalAttrs: {
 
   enableParallelBuilding = true;
 
-  postInstall = lib.optionalString nftablesCompat ''
-    rm $out/sbin/{iptables,iptables-restore,iptables-save,ip6tables,ip6tables-restore,ip6tables-save}
-    ln -sv xtables-nft-multi $out/bin/iptables
-    ln -sv xtables-nft-multi $out/bin/iptables-restore
-    ln -sv xtables-nft-multi $out/bin/iptables-save
-    ln -sv xtables-nft-multi $out/bin/ip6tables
-    ln -sv xtables-nft-multi $out/bin/ip6tables-restore
-    ln -sv xtables-nft-multi $out/bin/ip6tables-save
-  '';
+  postInstall =
+    lib.optionalString nftablesCompat ''
+      rm $out/sbin/{iptables,iptables-restore,iptables-save,ip6tables,ip6tables-restore,ip6tables-save}
+      ln -sv xtables-nft-multi $out/bin/iptables
+      ln -sv xtables-nft-multi $out/bin/iptables-restore
+      ln -sv xtables-nft-multi $out/bin/iptables-save
+      ln -sv xtables-nft-multi $out/bin/ip6tables
+      ln -sv xtables-nft-multi $out/bin/ip6tables-restore
+      ln -sv xtables-nft-multi $out/bin/ip6tables-save
+    ''
+    + (lib.optionalString xtablesAddons ''
+      find "${xtables-addons.out}/lib/xtables" \
+        -type f \
+        -name "*.so" \
+        -exec install -pm0755 '{}' "$lib/lib/xtables/" \; ;
+    '');
 
   outputChecks.lib.disallowedRequisites = [
     bash
diff --git a/pkgs/by-name/xt/xtables-addons/package.nix b/pkgs/by-name/xt/xtables-addons/package.nix
new file mode 100644
index 000000000000..0dee7bc83ffb
--- /dev/null
+++ b/pkgs/by-name/xt/xtables-addons/package.nix
@@ -0,0 +1,86 @@
+{
+  lib,
+  stdenv,
+  pkg-config,
+  fetchFromCodeberg,
+  coreutils,
+  gnumake,
+  zstd,
+  autoreconfHook,
+  iptables,
+  kernel ? null,
+  ...
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xtables-addons";
+  version = "3.31";
+
+  __structuredAttrs = true;
+
+  strictDeps = true;
+
+  src = fetchFromCodeberg {
+    owner = "jengelh";
+    repo = finalAttrs.pname;
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-jjcpiSwTL3wvDFzaUpaCsA543c+eloQ9KVgWJE0sEv8=";
+  };
+
+  nativeBuildInputs = [
+    coreutils
+    gnumake
+    zstd
+    autoreconfHook
+    pkg-config
+  ]
+  ++ lib.optionals (kernel != null) kernel.moduleBuildDependencies;
+
+  buildInputs = [
+    ## Prevent infinite recursion
+    (iptables.override { xtablesAddons = false; })
+  ];
+
+  hardeningDisable = lib.optionals (kernel != null) [
+    "pic"
+    "format"
+  ];
+
+  env = {
+    DESTDIR = placeholder "out";
+  };
+
+  configureFlags = [
+    ## NOTE: it would be cool to re-use `DESTDIR` but Makefiles do not like it
+    # "--libdir=$DESTDIR/lib"
+    "--libdir=${placeholder "out"}/lib"
+  ]
+  ++ lib.optionals (kernel == null) [
+    "--without-kbuild"
+  ]
+  ++ (lib.optionals (kernel != null) [
+    "--with-kbuild=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
+  ]);
+
+  makeFlags = lib.optionals (kernel != null) [
+    "KERNELRELEASE=${kernel.modDirVersion}"
+    "KERNEL_DIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
+    "INSTALL_MOD_PATH=$(out)"
+  ];
+
+  installFlags = [
+    "xtlibdir=lib/xtables"
+  ];
+
+  postInstall = ''
+    find "$out" -type f -name '*.ko' -exec printf '%s\n' {} \; ;
+  '';
+
+  meta = {
+    description = "Xtables-addons is a set of extensions that were not accepted in the Linux kernel and/or main Xtables/iptables package";
+    homepage = "https://inai.de/projects/xtables-addons/";
+    changelog = "https://codeberg.org/jengelh/xtables-addons/src/tag/v${finalAttrs.version}";
+    platforms = iptables.meta.platforms;
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [ S0AndS0 ];
+  };
+})
