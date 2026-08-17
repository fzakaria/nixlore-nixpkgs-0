From: "Aleksi Hannula" <ahannula4+nixgit@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] stdenv: check minimal-bootstrap package versions
Date: Mon, 17 Aug 2026 18:54:54 +0000
Message-ID: <553684.patch.44e81d7b1794@nixpkgs.nixlore.dev>
In-Reply-To: <553684@nixpkgs.nixlore.dev>
References: <553684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553684/commits/44e81d7b179492f47c2e946a3fbd1fb322d83e50
X-GitHub-Login: Gskartwii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I updated minimal-bootstrap.glibc beyond the top-level package in
PR #547879, this broke perl in an intermediate stdenv bootstrap stage.
To prevent similar breakage in future, we can assert that versions in
minimal-bootstrap do not get ahead at eval time.
---
 pkgs/stdenv/linux/default.nix |  1 +
 pkgs/stdenv/linux/stage0.nix  | 32 ++++++++++++++++++++++++++++++++
 2 files changed, 33 insertions(+)

diff --git a/pkgs/stdenv/linux/default.nix b/pkgs/stdenv/linux/default.nix
index c0f33a9efde7..f0d8ff0ea613 100644
--- a/pkgs/stdenv/linux/default.nix
+++ b/pkgs/stdenv/linux/default.nix
@@ -877,6 +877,7 @@ in
     assert isBuiltByNixpkgsCompiler prevStage.coreutils;
     assert isBuiltByNixpkgsCompiler prevStage.gnugrep;
     assert isBuiltByNixpkgsCompiler prevStage.patchelf;
+    assert stage0.checkBootstrapPackages prevStage;
     {
       inherit (prevStage) config overlays stdenv;
     }
diff --git a/pkgs/stdenv/linux/stage0.nix b/pkgs/stdenv/linux/stage0.nix
index e423f7208f05..a9575ea9bb62 100644
--- a/pkgs/stdenv/linux/stage0.nix
+++ b/pkgs/stdenv/linux/stage0.nix
@@ -10,6 +10,14 @@ let
     "x86_64-linux"
   ];
   minbootSupported = builtins.elem localSystem.system minbootSupportedSystems;
+  checkVersion =
+    topPackage: bootPackage:
+    let
+      versionOk = lib.versionAtLeast topPackage.version bootPackage.version;
+    in
+    lib.warnIfNot versionOk
+      "stdenv stage0: minimal-bootstrap.${bootPackage.pname} ${bootPackage.version} is newer than pkgs.${topPackage.pname} ${topPackage.version}"
+      versionOk;
 in
 if minbootSupported then
   let
@@ -94,6 +102,27 @@ if minbootSupported then
       };
     };
     bash = minimal-bootstrap.bash-static;
+    checkBootstrapPackages =
+      toplevelPkgs:
+      with minimal-bootstrap;
+      (localSystem.libc == "glibc" -> checkVersion toplevelPkgs.glibc glibc)
+      && checkVersion toplevelPkgs.musl musl-static
+      && checkVersion toplevelPkgs.bash bash-static
+      && checkVersion toplevelPkgs.binutils binutils-static
+      && checkVersion toplevelPkgs.bzip2 bzip2-static
+      && checkVersion toplevelPkgs.gcc compilerPackage
+      && checkVersion toplevelPkgs.coreutils coreutils-static
+      && checkVersion toplevelPkgs.diffutils diffutils-static
+      && checkVersion toplevelPkgs.findutils findutils-static
+      && checkVersion toplevelPkgs.gawk gawk-static
+      && checkVersion toplevelPkgs.gnugrep gnugrep-static
+      && checkVersion toplevelPkgs.gnumake gnumake-static
+      && checkVersion toplevelPkgs.gnupatch gnupatch-static
+      && checkVersion toplevelPkgs.gnused gnused-static
+      && checkVersion toplevelPkgs.gnutar gnutar-static
+      && checkVersion toplevelPkgs.gzip gzip-static
+      && checkVersion toplevelPkgs.patchelf patchelf-static
+      && checkVersion toplevelPkgs.xz xz-static;
     initialPath = with minimal-bootstrap; [
       bash-static
       binutils-static
@@ -184,4 +213,7 @@ else
     bash = bootstrapTools;
     initialPath = [ bootstrapTools ];
     disallowedInFinalStdenv = [ bootstrapTools ];
+
+    # no-op. We don't have eval-time version information on bootstrap packages here.
+    checkBootstrapPackages = _: true;
   }
