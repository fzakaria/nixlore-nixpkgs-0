From: "kilyanni" <github@nkilian.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] intel-oneapi-toolkit: tweaks, fixes
Date: Mon, 04 May 2026 22:41:59 +0000
Message-ID: <516662.patch.6547eb519c8b@nixpkgs.nixlore.dev>
In-Reply-To: <516662@nixpkgs.nixlore.dev>
References: <516662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516662/commits/6547eb519c8b479a2454621134d67a3bc22c5531
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../in/intel-oneapi-toolkit/package.nix        | 18 ++++++++----------
 pkgs/by-name/in/intel-oneapi-toolkit/tests.nix |  1 +
 2 files changed, 9 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/in/intel-oneapi-toolkit/package.nix b/pkgs/by-name/in/intel-oneapi-toolkit/package.nix
index 5035e434abfa..f38813fb8294 100644
--- a/pkgs/by-name/in/intel-oneapi-toolkit/package.nix
+++ b/pkgs/by-name/in/intel-oneapi-toolkit/package.nix
@@ -55,11 +55,12 @@
   libuuid,
   sqlite,
   libffi,
+  bash,
   # The list of components to install;
   # Either [ "all" ], [ "default" ], or a custom list of components.
   # If you want to install all default components plus an extra one, pass [ "default" <your extra components here> ]
   # Note that changing this will also change the `buildInputs` of the derivation.
-  components ? [ "default" ],
+  components ? [ "all" ],
 }:
 let
   shortName = name: builtins.elemAt (lib.splitString "." name) 3;
@@ -135,21 +136,16 @@ in
   extendDrvArgs =
     finalAttrs:
     {
-      pname,
-      versionYear,
-      versionMajor,
-      versionMinor,
-      versionRel,
-      src,
-      meta,
       depsByComponent ? { },
-      postInstall ? "",
       components ? [ "default" ],
       ...
     }:
     {
       version = "${finalAttrs.versionYear}.${finalAttrs.versionMajor}.${finalAttrs.versionMinor}.${finalAttrs.versionRel}";
 
+      strictDeps = true;
+      __structuredAttrs = true;
+
       nativeBuildInputs = [
         ncurses5
         bc
@@ -160,6 +156,8 @@ in
 
       buildInputs = [
         python3
+        # Required for patchShebangs to discover the correct interpreter
+        bash
       ]
       ++ lib.concatMap (
         comp:
@@ -205,7 +203,7 @@ in
         rm -rf "$out"/logs
         rm -rf "$out"/.toolkit_linking_tool
 
-        ln -s "$out/$versionYear.$versionMajor"/{lib,etc,bin,share,opt} "$out"
+        ln -s "$out/$versionYear.$versionMajor"/{lib,etc,bin,share,opt,include} "$out"
 
         runHook postInstall
       '';
diff --git a/pkgs/by-name/in/intel-oneapi-toolkit/tests.nix b/pkgs/by-name/in/intel-oneapi-toolkit/tests.nix
index d206a48c87f5..4fe3de40afbb 100644
--- a/pkgs/by-name/in/intel-oneapi-toolkit/tests.nix
+++ b/pkgs/by-name/in/intel-oneapi-toolkit/tests.nix
@@ -50,6 +50,7 @@
     # sycl-ls, sycl-trace: doesn't respect --help
     regex_skip="(.*-32)|(IMB-.*)|fi_info|fi_pingpong|gdb-oneapi|hydra_bstrap_proxy|hydra_nameserver|hydra_pmi_proxy|mpirun|sycl-ls|sycl-trace"
     export I_MPI_ROOT="${kit}/mpi/latest"
+    export PATH="${kit}/bin:$PATH"
     for bin in "${kit}"/bin/*; do
       if [[ "$bin" =~ $regex_skip ]] || [ ! -f "$bin" ] || [[ ! -x "$bin" ]]; then
         echo "skipping $bin"
