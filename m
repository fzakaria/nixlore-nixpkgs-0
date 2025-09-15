From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] doc/linux: add section for packaging out of tree modules with buildKernelModule
Date: Mon, 15 Sep 2025 10:53:54 +0000
Message-ID: <443122.patch.7f0df78e94f4@nixpkgs.nixlore.dev>
In-Reply-To: <443122@nixpkgs.nixlore.dev>
References: <443122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443122/commits/7f0df78e94f4d790b430287fbf18bf33dceadf00
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/packages/linux.section.md | 60 +++++++++++++++++++++++++++++++++++
 doc/redirects.json            |  3 ++
 2 files changed, 63 insertions(+)

diff --git a/doc/packages/linux.section.md b/doc/packages/linux.section.md
index 311613e411b3..35b13a39df13 100644
--- a/doc/packages/linux.section.md
+++ b/doc/packages/linux.section.md
@@ -105,3 +105,63 @@ $ make -C $dev/lib/modules/*/build M=$(pwd)/drivers/net/ethernet/mellanox module
 ```
 
 :::
+
+## Packaging out of tree kernel modules {#sec-packaging-out-of-tree-kernel-modules}
+
+It is recommended to use the build helper `buildKernelModule`. This is a wrapper over `stdenv.mkDerivation` and accepts
+the same arguments. It has improved compatibility with existing update scripts like `nix-update` and sets some reasonable defaults. Like:
+
+1. Parallel building is set by default
+2. Adds common dependencies needed for kernel module building
+3. Disables some hardening features (ie, `pic`) which are incompatible with kernel compilation
+4. Adds kernel version to the `name` attribute of the module derivation
+
+Here's an example below:
+
+```nix
+{
+  lib,
+  buildKernelModule,
+  fetchFromGitHub,
+  kernel,
+  kernelModuleMakeFlags,
+  bc,
+  nix-update-script,
+}:
+
+buildKernelModule {
+  pname = "rtl8821cu";
+  version = "0-unstable-2025-09-10";
+
+  src = fetchFromGitHub {
+    owner = "morrownr";
+    repo = "8821cu-20210916";
+    rev = "07fa9cf0fa8b0c08920c359c725dfc250e91422b";
+    hash = "sha256-JAkh0Vnt+Hg16F2xCsFPs5SAmaS2oqdIf45L0hXN0iY=";
+  };
+
+  makeFlags = kernelModuleMakeFlags;
+
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+
+  meta = {
+    description = "Realtek rtl8821cu driver";
+    homepage = "https://github.com/morrownr/8821cu-20210916";
+    license = lib.licenses.gpl2Only;
+    maintainers = [ lib.maintainers.contrun ];
+  };
+}
+```
+
+It then needs to be imported in `pkgs/top-level/linux-kernels.nix`.
+
+```nix
+{
+  rtl8821cu = callPackage ../os-specific/linux/rtl8821cu { };
+}
+```
+
+::: {.note}
+Kernel modules are built for all existing kernel versions on Nixpkgs, as such these packages should NOT be in `by-name` scope or be imported in `pkgs/top-level/all-packages.nix`.
+Top level attributes like `kernel`, `kernelModuleMakeFlags`, `buildKernelModule` are only available for package scope within `pkgs/top-level/linux-kernels.nix`.
+:::
diff --git a/doc/redirects.json b/doc/redirects.json
index 0442248c3e3e..77d470d3fad0 100644
--- a/doc/redirects.json
+++ b/doc/redirects.json
@@ -4303,6 +4303,9 @@
   "sec-linux-kernel-developing-modules": [
     "index.html#sec-linux-kernel-developing-modules"
   ],
+  "sec-packaging-out-of-tree-kernel-modules": [
+    "index.html#sec-packaging-out-of-tree-kernel-modules"
+  ],
   "ex-edit-compile-run-kernel-modules": [
     "index.html#ex-edit-compile-run-kernel-modules"
   ],
