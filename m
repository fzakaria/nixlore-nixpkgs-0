From: "Julien Moutinho" <julm@sourcephile.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/26] bonfire: fix `bonfire-social.xla` to match `xla`
Date: Fri, 07 Aug 2026 02:46:06 +0000
Message-ID: <550073.patch.a70327818800@nixpkgs.nixlore.dev>
In-Reply-To: <550073@nixpkgs.nixlore.dev>
References: <550073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550073/commits/a7032781880048441babdbacbe55c5849c089e84
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/web-apps/bonfire/default.nix     |  2 +-
 nixos/tests/bonfire/default.nix               |  1 +
 pkgs/by-name/bo/bonfire/deps/xla/default.nix  | 23 +++++--------------
 pkgs/by-name/xl/xla/package.nix               |  2 +-
 4 files changed, 9 insertions(+), 19 deletions(-)

diff --git a/nixos/modules/services/web-apps/bonfire/default.nix b/nixos/modules/services/web-apps/bonfire/default.nix
index d6f608c1c1af..263d37fc84a0 100644
--- a/nixos/modules/services/web-apps/bonfire/default.nix
+++ b/nixos/modules/services/web-apps/bonfire/default.nix
@@ -27,7 +27,7 @@ let
   ];
   secrets = [ ];
 
-  elixirFormat = pkgs.formats.elixirConf { elixir = cfg.package.elixir; };
+  elixirFormat = pkgs.formats.elixirConf { elixir = cfg.package.beamPackages.elixir; };
   inherit (elixirFormat.lib) mkRaw mkTuple;
 
 in
diff --git a/nixos/tests/bonfire/default.nix b/nixos/tests/bonfire/default.nix
index de26faea88ed..2f637254ced6 100644
--- a/nixos/tests/bonfire/default.nix
+++ b/nixos/tests/bonfire/default.nix
@@ -65,6 +65,7 @@
   interactive = {
     # HowTo(debug):
     # nix -L run -f. nixosTests.bonfire.driverInteractive
+    # python> dump_machine_ssh()
     # python> start_all()
     # Then run the printed ssh command.
     sshBackdoor.enable = true;
diff --git a/pkgs/by-name/bo/bonfire/deps/xla/default.nix b/pkgs/by-name/bo/bonfire/deps/xla/default.nix
index a74169f55bac..9e123c4b381c 100644
--- a/pkgs/by-name/bo/bonfire/deps/xla/default.nix
+++ b/pkgs/by-name/bo/bonfire/deps/xla/default.nix
@@ -5,7 +5,6 @@
   fetchFromGitHub,
   gitMinimal,
   lib,
-  llvmPackages_18,
   mixNixDeps,
   patchelf,
   python3,
@@ -16,20 +15,9 @@
 }:
 
 let
-  # XLA requires clang 18 -- gcc and newer clang versions (e.g., 21) fail with
-  # stricter template syntax checks in xla/tsl/concurrency/async_value_ref.h
-  #
-  # ABI compatibility with other Nixpkgs stdenv-built packages can be confirmed
-  # by seeing that
-  #
-  #   ldd $(nix-build -A xla)/lib/libservice.so 2>/dev/null | grep -E '(libstdc\+\+|libc\+\+)'
-  #
-  # shows libstdc++ as being linked from gcc.
-  clangStdenv = llvmPackages_18.stdenv;
-
   pythonEnv = python3.withPackages (ps: with ps; [ numpy ]);
 in
-(buildBazelPackage.override { stdenv = clangStdenv; }) {
+buildBazelPackage {
   pname = "xla";
   version = "0.10.0";
 
@@ -64,6 +52,7 @@ in
     requiredSystemFeatures
     meta
     removeLocal
+    dontAddBazelOpts
     ;
   inherit (xla.deps)
     postPatch
@@ -82,16 +71,18 @@ in
     sha256 =
       {
         # Warning(reproducibility): ofborg's hash, can't reproduce it on makemake.ngi.nixos.org
-        x86_64-linux = "sha256-A/aXveEGL1uhhoWzReqO+dCRIHfv5QDrPeYNBM7tNpQ=";
+        x86_64-linux = "sha256-tkY+EjmrCHvz/MRLN/uFgcnzarLjSP8mHl7+kdcGkNE=";
       }
       .${stdenv.hostPlatform.system} or (throw "unsupported system: ${stdenv.hostPlatform.system}");
     inherit (xla.deps)
-      preInstall
+      preConfigure
+      installPhase
       ;
   };
 
   buildAttrs = {
     outputs = [ "out" ];
+    inherit (xla) dontAddBazelOpts buildInputs postConfigure;
 
     preConfigure = lib.concatStringsSep "\n" [
       # Explanation: already extracted by code prepended by `buildBazelPackage`,
@@ -107,8 +98,6 @@ in
       runHook preInstall
       tar xf bazel-bin/xla/extension/xla_extension.tar.gz
       mv xla_extension $out
-      cp --remove-destination $(realpath $out/lib/libxla_extension.so) \
-         $out/lib/libxla_extension.so
       runHook postInstall
     '';
   };
diff --git a/pkgs/by-name/xl/xla/package.nix b/pkgs/by-name/xl/xla/package.nix
index be6613dc87a7..783e762301f7 100644
--- a/pkgs/by-name/xl/xla/package.nix
+++ b/pkgs/by-name/xl/xla/package.nix
@@ -291,7 +291,7 @@ in
 
     sha256 =
       {
-        cpu.x86_64-linux = "sha256-wbLvzCLpFw4+QF86zIBroAeFrwqUTe31aJV7tcjhSZE=";
+        cpu.x86_64-linux = "sha256-q3GWoWkgGYAEqREX/SJ5lM/RqcUC/eJsCgIA6kIM6vg=";
         # This hash covers the selected manifests, not cudaCapabilities. Alternate
         # manifests need a caller-supplied deps outputHash/outputHashAlgo override.
         cuda.x86_64-linux = cudaHash;
