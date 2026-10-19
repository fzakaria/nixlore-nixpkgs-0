From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] julia: remove EOL versions
Date: Mon, 19 Oct 2026 08:29:46 +0000
Message-ID: <575879.patch.dda8ca954c6b@nixpkgs.nixlore.dev>
In-Reply-To: <575879@nixpkgs.nixlore.dev>
References: <575879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575879/commits/dda8ca954c6bd48caaaa468ac93e6961a412a7b3
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 doc/languages-frameworks/julia.section.md     |  2 +-
 doc/release-notes/rl-2611.section.md          |  2 +
 pkgs/development/compilers/julia/default.nix  | 70 -------------------
 .../julia/patches/1.12/0001-zlib-rpath.patch  | 25 -------
 .../1.12/0002-lbt-blas-detection.patch        | 63 -----------------
 pkgs/development/julia-modules/default.nix    |  4 +-
 .../julia-modules/extract_artifacts_16.jl     | 33 ---------
 .../julia-modules/resolve_packages.jl         |  6 +-
 pkgs/top-level/aliases.nix                    |  4 ++
 pkgs/top-level/all-packages.nix               |  4 --
 10 files changed, 9 insertions(+), 204 deletions(-)
 delete mode 100644 pkgs/development/compilers/julia/patches/1.12/0001-zlib-rpath.patch
 delete mode 100644 pkgs/development/compilers/julia/patches/1.12/0002-lbt-blas-detection.patch
 delete mode 100644 pkgs/development/julia-modules/extract_artifacts_16.jl

diff --git a/doc/languages-frameworks/julia.section.md b/doc/languages-frameworks/julia.section.md
index cd247a533fef..b6890d901df4 100644
--- a/doc/languages-frameworks/julia.section.md
+++ b/doc/languages-frameworks/julia.section.md
@@ -4,7 +4,7 @@
 
 Nixpkgs includes Julia as the `julia` derivation.
 You can get specific versions by looking at the other `julia*` top-level derivations available.
-For example, `julia_112` corresponds to Julia 1.12.
+For example, `julia_113` corresponds to Julia 1.13.
 We also provide the current stable version as `julia-stable`, and an LTS version as `julia-lts`.
 
 Occasionally, a Julia version has been too difficult to build from source in Nixpkgs and has been fetched prebuilt instead.
diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index dbbeee9e7f41..3cb2d55b44f4 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -129,6 +129,8 @@
 
 - `python3Packages.django-health-check` has been updated to major version 4. See its [migration guide](https://codingjoe.dev/django-health-check/migrate-to-v4/) and [changelog](https://github.com/codingjoe/django-health-check/releases/tag/4.0.0) for breaking changes.
 
+- `julia_111`, `julia_111-bin`, `julia_112` and `julia_112-bin` have been removed as they have reached end of life. Use `julia` (currently Julia 1.13) or `julia-lts` (Julia 1.10) instead.
+
 - `jmtpfs` has been removed due to lack of maintenance and fuse3 support.
 
 - `python3Packages.tensorflow-build` and `libtensorflow` have been removed, as they had been broken for years. Use `python3Packages.tensorflow` (`tensorflow-bin`) instead. The `withTensorflow` options of `ffmpeg` and `snips-sh` have been removed accordingly.
diff --git a/pkgs/development/compilers/julia/default.nix b/pkgs/development/compilers/julia/default.nix
index b3fcd92c9b62..ff8477d26e96 100644
--- a/pkgs/development/compilers/julia/default.nix
+++ b/pkgs/development/compilers/julia/default.nix
@@ -1,6 +1,5 @@
 {
   stdenv,
-  lib,
   callPackage,
   fetchpatch2,
   gcc14Stdenv,
@@ -31,26 +30,6 @@ in
       };
     }) { }
   );
-  julia_111-bin = wrapJulia (
-    callPackage (import ./generic-bin.nix {
-      version = "1.11.9";
-      sha256 = {
-        x86_64-linux = "0dfy4wlrz6jbs7kd9r0bjk9d6sqgf4fakrxrnzwfl1bsdlsn6qxk";
-        aarch64-linux = "0gk2zxkwz2yyg3im23jpgaxzixchyywm19nbh51szmniah31y1x2";
-        aarch64-darwin = "1mrvycjlxs225sspdvvq4qbay1riyyjzqjs1d0xgqdkh6c6kv47d";
-      };
-    }) { }
-  );
-  julia_112-bin = wrapJulia (
-    callPackage (import ./generic-bin.nix {
-      version = "1.12.7";
-      sha256 = {
-        x86_64-linux = "1s39x8l6rgp6jw3b4bj3phaszm5h77g7rrhd4lslililcrvrwzjf";
-        aarch64-linux = "1whyfcdf7bncz2n1ixxzf3h30slildgfx8a06a401wy74jsw0hwj";
-        aarch64-darwin = "06b9r4a6zddqr1cg9cv206zmjbdaiz1rb5nr2f69qssvnbgwx3xg";
-      };
-    }) { }
-  );
   julia_113-bin = wrapJulia (
     callPackage (import ./generic-bin.nix {
       version = "1.13.2";
@@ -89,55 +68,6 @@ in
         gfortran = gfortran14;
       }
   );
-  julia_111 = wrapJulia (
-    callPackage
-      (import ./generic.nix {
-        version = "1.11.9";
-        hash = "sha256-SX5jIfJfxQQfP2P5sCGtglFn+GZlOIyHgnQ3qrr8GSI=";
-        patches = [
-          # stackwalk: derive glibc longjmp pointer mangling
-          # https://github.com/JuliaLang/julia/pull/62776
-          # Probably not needed after the next release on this branch (1.11.10+)
-          (fetchpatch2 {
-            url = "https://github.com/JuliaLang/julia/commit/6144379071697e734d374530c412e6ae3cd4715b.patch?full_index=1";
-            hash = "sha256-BUNCMrduKBQtcovTCvhGKV1+liFkR1V+eKBgYT8bHkE=";
-          })
-        ];
-      })
-      {
-        stdenv = gcc14Stdenv;
-        gfortran = gfortran14;
-      }
-  );
-  julia_112 = wrapJulia (
-    callPackage
-      (import ./generic.nix {
-        version = "1.12.7";
-        hash = "sha256-XH2Ft3HeMYXuyp+8LmFz2Lz2109oQYYiqenEOtdSr1E=";
-        patches = [
-          # stackwalk: derive glibc longjmp pointer mangling
-          # https://github.com/JuliaLang/julia/pull/62777
-          # Probably not needed after the next release on this branch (1.12.8+)
-          (fetchpatch2 {
-            url = "https://github.com/JuliaLang/julia/commit/3e2d8ff4d016f425a894113b7b77cc3b9dcb1cec.patch?full_index=1";
-            hash = "sha256-R5H8Y/jksfo0HF9AzxQaEHWBYX8N7zZjzd5wFsrv4D0=";
-          })
-        ]
-        ++ lib.optionals stdenv.hostPlatform.isDarwin [
-          ./patches/1.12/0001-zlib-rpath.patch
-          ./patches/1.12/0002-lbt-blas-detection.patch
-        ];
-      })
-      (
-        if stdenv.cc.isGNU then
-          {
-            stdenv = gcc14Stdenv;
-            gfortran = gfortran14;
-          }
-        else
-          { }
-      )
-  );
   julia_113 = wrapJulia (
     callPackage
       (import ./generic.nix {
diff --git a/pkgs/development/compilers/julia/patches/1.12/0001-zlib-rpath.patch b/pkgs/development/compilers/julia/patches/1.12/0001-zlib-rpath.patch
deleted file mode 100644
index e105c5ef3c0e..000000000000
--- a/pkgs/development/compilers/julia/patches/1.12/0001-zlib-rpath.patch
+++ /dev/null
@@ -1,25 +0,0 @@
-From 512188bcee5104687a203a7e57242e79a9e05472 Mon Sep 17 00:00:00 2001
-From: George Huebner <george@feyor.sh>
-Date: Fri, 16 Jan 2026 09:53:02 -0600
-Subject: [PATCH] fix zlib linking issue
-
----
- deps/llvm.mk | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/deps/llvm.mk b/deps/llvm.mk
-index 09dd4f187d..ccd27760b6 100644
---- a/deps/llvm.mk
-+++ b/deps/llvm.mk
-@@ -70,7 +70,7 @@ LLVM_EXPERIMENTAL_TARGETS :=
- LLVM_CFLAGS :=
- LLVM_CXXFLAGS :=
- LLVM_CPPFLAGS :=
--LLVM_LDFLAGS :=
-+LLVM_LDFLAGS := "-L$(build_shlibdir)" -rpath "$(build_shlibdir)" # hacky way to force zlib to be found when linking against libLLVM and sysroot is set
- LLVM_CMAKE :=
- 
- LLVM_CMAKE += -DLLVM_ENABLE_PROJECTS="$(LLVM_ENABLE_PROJECTS)"
--- 
-2.52.0
-
diff --git a/pkgs/development/compilers/julia/patches/1.12/0002-lbt-blas-detection.patch b/pkgs/development/compilers/julia/patches/1.12/0002-lbt-blas-detection.patch
deleted file mode 100644
index 8b9b7c4dcee1..000000000000
--- a/pkgs/development/compilers/julia/patches/1.12/0002-lbt-blas-detection.patch
+++ /dev/null
@@ -1,63 +0,0 @@
-From 703ab0a26202358f28e6de584d6ecde96f585264 Mon Sep 17 00:00:00 2001
-From: George Huebner <george@feyor.sh>
-Date: Tue, 28 Oct 2025 18:04:55 -0500
-Subject: [PATCH] fix LBT blas detection on darwin
-
----
- deps/blastrampoline.mk             |  7 +++++++
- deps/patches/lbt-suffix-hint.patch | 25 +++++++++++++++++++++++++
- 2 files changed, 32 insertions(+)
- create mode 100644 deps/patches/lbt-suffix-hint.patch
-
-diff --git a/deps/blastrampoline.mk b/deps/blastrampoline.mk
-index cfa28a4d8b..53f6d1e4bd 100644
---- a/deps/blastrampoline.mk
-+++ b/deps/blastrampoline.mk
-@@ -18,6 +18,13 @@ $(BUILDDIR)/$(BLASTRAMPOLINE_SRC_DIR)/build-compiled: $(BUILDDIR)/$(BLASTRAMPOLI
- 	cd $(dir $@)/src && $(MAKE) $(BLASTRAMPOLINE_BUILD_OPTS)
- 	echo 1 > $@
- 
-+$(BUILDDIR)/$(BLASTRAMPOLINE_SRC_DIR)/lbt-suffix-hint.patch.applied: $(BUILDDIR)/$(BLASTRAMPOLINE_SRC_DIR)/source-extracted
-+	cd $(dir $@) && \
-+		patch -p1 -f < $(SRCDIR)/patches/lbt-suffix-hint.patch
-+	echo 1 > $@
-+
-+$(BUILDDIR)/$(BLASTRAMPOLINE_SRC_DIR)/build-compiled: $(BUILDDIR)/$(BLASTRAMPOLINE_SRC_DIR)/lbt-suffix-hint.patch.applied
-+
- define BLASTRAMPOLINE_INSTALL
- 	$(MAKE) -C $(BLASTRAMPOLINE_BUILD_ROOT) install $(BLASTRAMPOLINE_BUILD_OPTS) DESTDIR="$2"
- endef
-diff --git a/deps/patches/lbt-suffix-hint.patch b/deps/patches/lbt-suffix-hint.patch
-new file mode 100644
-index 0000000000..d5b5a43c13
---- /dev/null
-+++ b/deps/patches/lbt-suffix-hint.patch
-@@ -0,0 +1,25 @@
-+From 70c929f9182f0c93d60cc68b439f119da80994aa Mon Sep 17 00:00:00 2001
-+From: George Huebner <george@feyor.sh>
-+Date: Tue, 28 Oct 2025 17:59:35 -0500
-+Subject: [PATCH] correctly identify BLAS as ILP64 on darwin
-+
-+---
-+ src/autodetection.c | 2 ++
-+ 1 file changed, 2 insertions(+)
-+
-+diff --git a/src/autodetection.c b/src/autodetection.c
-+index 86ee124..6a4e1cb 100644
-+--- a/src/autodetection.c
-++++ b/src/autodetection.c
-+@@ -61,6 +61,8 @@ const char * autodetect_symbol_suffix(void * handle, const char * suffix_hint) {
-+     const char * suffixes[] = {
-+         // Possibly-NULL suffix that we should search over
-+         suffix_hint,
-++         
-++        "64_",
-+ 
-+         // First, search for LP64-mangling suffixes, so that when we are loading libs from an
-+         // CLI environment, (where suffix hints are not easy) we want to give the most stable
-+-- 
-+2.50.1
-+
--- 
-2.50.1
-
diff --git a/pkgs/development/julia-modules/default.nix b/pkgs/development/julia-modules/default.nix
index 5cd490c543be..62f457738862 100644
--- a/pkgs/development/julia-modules/default.nix
+++ b/pkgs/development/julia-modules/default.nix
@@ -233,9 +233,7 @@ let
           "${dependencyUuidToRepoYaml}" \
           "${closureYaml}" \
           "${juliaWrapped}/bin/julia" \
-          "${
-            if lib.versionAtLeast julia.version "1.7" then ./extract_artifacts.jl else ./extract_artifacts_16.jl
-          }" \
+          "${./extract_artifacts.jl}" \
           '${lib.generators.toJSON { } (import ./extra-libs.nix)}' \
           '${lib.generators.toJSON { } (stdenv.hostPlatform.isDarwin)}' \
           "$out"
diff --git a/pkgs/development/julia-modules/extract_artifacts_16.jl b/pkgs/development/julia-modules/extract_artifacts_16.jl
deleted file mode 100644
index af3099278daa..000000000000
--- a/pkgs/development/julia-modules/extract_artifacts_16.jl
+++ /dev/null
@@ -1,33 +0,0 @@
-
-import Base: UUID
-import Pkg.Artifacts: artifact_meta, find_artifacts_toml, load_artifacts_toml
-import Pkg.BinaryPlatforms: platform_key_abi
-import TOML
-
-pkg_uuid = UUID(ARGS[1])
-dir = ARGS[2]
-
-artifacts_toml = find_artifacts_toml(dir)
-
-if artifacts_toml == nothing
-    print("")
-    exit()
-end
-
-platform = platform_key_abi()
-
-# Older Julia doesn't provide select_downloadable_artifacts or .pkg/select_artifacts.jl,
-# so gather the artifacts the old-fashioned way
-artifact_dict = load_artifacts_toml(artifacts_toml; pkg_uuid=pkg_uuid)
-
-results = Dict()
-for name in keys(artifact_dict)
-    # Get the metadata about this name for the requested platform
-    meta = artifact_meta(name, artifact_dict, artifacts_toml; platform=platform)
-
-    # If there are no instances of this name for the desired platform, skip it
-    meta === nothing && continue
-
-    results[name] = meta
-end
-TOML.print(results)
diff --git a/pkgs/development/julia-modules/resolve_packages.jl b/pkgs/development/julia-modules/resolve_packages.jl
index 845bfe7b7b3b..ec914c82a2cd 100644
--- a/pkgs/development/julia-modules/resolve_packages.jl
+++ b/pkgs/development/julia-modules/resolve_packages.jl
@@ -36,11 +36,7 @@ assert_can_add(ctx, pkgs)
 for (i, pkg) in pairs(pkgs)
     entry = Pkg.Types.manifest_info(ctx.env.manifest, pkg.uuid)
     is_dep = any(uuid -> uuid == pkg.uuid, [uuid for (name, uuid) in ctx.env.project.deps])
-    if VERSION >= VersionNumber("1.11") && VERSION < VersionNumber("1.12")
-        pkgs[i] = update_package_add(ctx, pkg, entry, nothing, nothing, is_dep)
-    else
-        pkgs[i] = update_package_add(ctx, pkg, entry, is_dep)
-    end
+    pkgs[i] = update_package_add(ctx, pkg, entry, is_dep)
 end
 
 foreach(pkg -> ctx.env.project.deps[pkg.name] = pkg.uuid, pkgs)
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 2783a8a8802b..43b05b77915c 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1292,6 +1292,10 @@ mapAliases {
   jpegrescan = throw "'jpegrescan' has been removed due to being archived upstream. Use mozjpeg instead."; # Added 2026-09-18
   jscoverage = throw "jscoverage has been removed, as it was broken"; # Added 2025-08-25
   jsduck = throw "jsduck has been removed, as it was broken and unmaintained upstream."; # Added 2025-12-02
+  julia_111 = throw "'julia_111' has been removed from nixpkgs as it has reached end of life"; # Added 2026-10-19
+  julia_111-bin = throw "'julia_111-bin' has been removed from nixpkgs as it has reached end of life"; # Added 2026-10-19
+  julia_112 = throw "'julia_112' has been removed from nixpkgs as it has reached end of life."; # Added 2026-10-19
+  julia_112-bin = throw "'julia_112-bin' has been removed from nixpkgs as it has reached end of life"; # Added 2026-10-19
   jwm-settings-manager = throw "'jwm-settings-manager' has been removed, as it is unmaintained upstream"; # Added 2026-08-01
   k3s_1_30 = throw "'k3s_1_30' has been removed from nixpkgs as it has reached end of life"; # Added 2025-09-01
   k3s_1_31 = throw "'k3s_1_31' has been removed from nixpkgs as it has reached end of life"; # Added 2025-12-08
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 95a65b32c145..8b3cb67b6789 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3757,12 +3757,8 @@ with pkgs;
 
   inherit (callPackage ../development/compilers/julia { })
     julia_110-bin
-    julia_111-bin
-    julia_112-bin
     julia_113-bin
     julia_110
-    julia_111
-    julia_112
     julia_113
     ;
 
