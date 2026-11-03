From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] singularity: base on apptainer
Date: Tue, 03 Nov 2026 00:15:27 +0000
Message-ID: <582485.patch.47e2a857e216@nixpkgs.nixlore.dev>
In-Reply-To: <582485@nixpkgs.nixlore.dev>
References: <582485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582485/commits/47e2a857e21629b83524197beb555ac0b891d6c6
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2611.section.md          |   4 +
 .../virtualization/singularity/default.nix    | 102 ++++++++++++
 .../virtualization/singularity/packages.nix   | 148 ------------------
 pkgs/top-level/all-packages.nix               |  13 +-
 4 files changed, 115 insertions(+), 152 deletions(-)
 create mode 100644 pkgs/applications/virtualization/singularity/default.nix
 delete mode 100644 pkgs/applications/virtualization/singularity/packages.nix

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index 72c3a9128e65..89cef892a672 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -477,6 +477,10 @@
   SingularityCE 4.6.0 was the last release.
   Use Apptainer (`apptainer`) instead.
 
+  `apptainer` and `singularity` were peers built from a shared function.
+  To prepare for `singularity`'s removal, both packages are restructured to make `apptainer` the base package and `singularity` its variant.
+  Overriding `apptainer` in an overlay now affects `singularity`.
+
 - Swift has been upgraded to Swift 6.3.3 from Swift 5.10.1.
   The Swift packaging has been rewritten.
 
diff --git a/pkgs/applications/virtualization/singularity/default.nix b/pkgs/applications/virtualization/singularity/default.nix
new file mode 100644
index 000000000000..f65a8226b71c
--- /dev/null
+++ b/pkgs/applications/virtualization/singularity/default.nix
@@ -0,0 +1,102 @@
+{
+  lib,
+  apptainer,
+  fetchFromGitHub,
+  conmon,
+  # Sylabs SingularityCE builders defaults to set the SUID flag
+  # on UNIX-like platforms,
+  # and only have --without-suid but not --with-suid.
+  defaultToSuid ? true,
+
+  sourceFilesWithDefaultPaths ? {
+    "cmd/internal/cli/actions.go" = [ "/bin:/usr/bin:/sbin:/usr/sbin:/usr/local/bin:/usr/local/sbin" ];
+    "e2e/env/env.go" = [ "/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin" ];
+    "internal/pkg/util/env/clean.go" = [
+      "/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin"
+    ];
+    # Since 4.4.2, SingularityCE locates helper binaries (mount,
+    # mksquashfs, fusermount, ...) only via the "root search path" and
+    # "user search path" directives, no longer via env.DefaultPath.
+    # root search path (user search path is handled in postPatch below)
+    "pkg/util/singularityconf/config.go" = [
+      "/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin"
+    ];
+  },
+  ...
+}@deps:
+
+(apptainer.override (
+  removeAttrs deps [
+    "apptainer"
+    "conmon"
+  ]
+  // {
+    inherit
+      defaultToSuid
+      sourceFilesWithDefaultPaths
+      ;
+  }
+)).overrideAttrs
+  (
+    finalAttrs: previousAttrs: {
+      pname = "singularity-ce";
+      version = "4.6.0";
+
+      src = fetchFromGitHub {
+        owner = "sylabs";
+        repo = "singularity";
+        tag = "v${finalAttrs.version}";
+        hash = "sha256-fh2MTS44V79AjI9T753TzezbXSnjphNy0CsZXoaJk9A=";
+      };
+
+      patches = [ ];
+
+      # Override vendorHash with overrideAttrs.
+      # See https://nixos.org/manual/nixpkgs/unstable/#buildGoModule-vendorHash
+      vendorHash = "sha256-cx9lIbQKVE2IzeW4GJkhinDYE53e49IZoyu9Fv4WrK0=";
+
+      buildInputs = previousAttrs.buildInputs or [ ] ++ [
+        conmon
+      ];
+
+      configureFlags = previousAttrs.configureFlags or [ ] ++ [
+        # Do not build squashfuse from the Git submodule sources, use Nixpkgs provided version
+        "--without-squashfuse"
+        # Disable subid as it requires (unavailable?) libsubid headers:
+        "--without-libsubid"
+      ];
+
+      postPatch =
+        previousAttrs.postPatch or ""
+        # Inject the Nixpkgs binary paths into the default user search path,
+        # after "$PATH" to keep the pre-4.4.2 lookup order.
+        + ''
+          substituteInPlace pkg/util/singularityconf/config.go \
+            --replace-fail \
+              '"$PATH:/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin"' \
+              "\"\$PATH:$systemDefaultPath''${systemDefaultPath:+:}/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin''${inputsDefaultPath:+:}$inputsDefaultPath\""
+        '';
+
+      passthru = previousAttrs.passthru // {
+        projectName = "singularity";
+      };
+
+      meta = previousAttrs.meta // {
+        description =
+          previousAttrs.meta.description + " (Sylabs Inc's fork of Singularity, a.k.a. SingularityCE)";
+        homepage = "https://sylabs.io/";
+        problems = {
+          deprecated = {
+            message = ''
+              Sylabs Inc. has discontinued its development of its fork SingularityCE and the commercial versin SingularityPRO.
+              SingularityCE 4.6.0 was the last release, which incorporates code that was previously part of SingularityPRO only.
+              Use Apptainer (`apptainer`) instead.
+            '';
+            urls = [
+              "https://sylabs.io/"
+            ];
+          };
+        };
+      };
+    }
+  )
diff --git a/pkgs/applications/virtualization/singularity/packages.nix b/pkgs/applications/virtualization/singularity/packages.nix
deleted file mode 100644
index 8ba42d9c1b5b..000000000000
--- a/pkgs/applications/virtualization/singularity/packages.nix
+++ /dev/null
@@ -1,148 +0,0 @@
-{
-  callPackage,
-  fetchFromGitHub,
-  nixos,
-  conmon,
-}:
-let
-  apptainer =
-    callPackage
-      (import ./generic.nix rec {
-        pname = "apptainer";
-        version = "1.5.5";
-        projectName = "apptainer";
-
-        src = fetchFromGitHub {
-          owner = "apptainer";
-          repo = "apptainer";
-          tag = "v${version}";
-          hash = "sha256-oV1LzCBYbMFbKGhli6eCbpMoyB1KeccnaEi+xHJ431g=";
-        };
-
-        # Override vendorHash with overrideAttrs.
-        # See https://nixos.org/manual/nixpkgs/unstable/#buildGoModule-vendorHash
-        vendorHash = "sha256-k0HhLDImOs+nDn7B3VfxORnWRxTRlefi01YQiaNASeY=";
-
-        extraDescription = " (previously known as Singularity)";
-        extraMeta.homepage = "https://apptainer.org";
-      })
-      {
-        # Apptainer doesn't depend on conmon
-        conmon = null;
-
-        # Apptainer builders require explicit --with-suid / --without-suid flag
-        # when building on a system with disabled unprivileged namespace.
-        # See https://github.com/NixOS/nixpkgs/pull/215690#issuecomment-1426954601
-        defaultToSuid = null;
-
-        sourceFilesWithDefaultPaths = {
-          "cmd/internal/cli/actions.go" = [ "/bin:/usr/bin:/sbin:/usr/sbin:/usr/local/bin:/usr/local/sbin" ];
-          "e2e/env/env.go" = [ "/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin" ];
-          "internal/pkg/util/env/env.go" = [ "/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin" ];
-        };
-      };
-
-  singularity =
-    (callPackage
-      (import ./generic.nix rec {
-        pname = "singularity-ce";
-        version = "4.6.0";
-        projectName = "singularity";
-
-        src = fetchFromGitHub {
-          owner = "sylabs";
-          repo = "singularity";
-          tag = "v${version}";
-          hash = "sha256-fh2MTS44V79AjI9T753TzezbXSnjphNy0CsZXoaJk9A=";
-        };
-
-        # Override vendorHash with overrideAttrs.
-        # See https://nixos.org/manual/nixpkgs/unstable/#buildGoModule-vendorHash
-        vendorHash = "sha256-cx9lIbQKVE2IzeW4GJkhinDYE53e49IZoyu9Fv4WrK0=";
-
-        extraConfigureFlags = [
-          # Do not build squashfuse from the Git submodule sources, use Nixpkgs provided version
-          "--without-squashfuse"
-          # Disable subid as it requires (unavailable?) libsubid headers:
-          "--without-libsubid"
-        ];
-
-        extraDescription = " (Sylabs Inc's fork of Singularity, a.k.a. SingularityCE)";
-        extraMeta = {
-          homepage = "https://sylabs.io/";
-          problems = {
-            deprecated = {
-              message = ''
-                Sylabs Inc. has discontinued its development of its fork SingularityCE and the commercial versin SingularityPRO.
-                SingularityCE 4.6.0 was the last release, which incorporates code that was previously part of SingularityPRO only.
-                Use Apptainer (`apptainer`) instead.
-              '';
-              urls = [
-                "https://sylabs.io/"
-              ];
-            };
-          };
-        };
-      })
-      {
-        # Sylabs SingularityCE builders defaults to set the SUID flag
-        # on UNIX-like platforms,
-        # and only have --without-suid but not --with-suid.
-        defaultToSuid = true;
-
-        sourceFilesWithDefaultPaths = {
-          "cmd/internal/cli/actions.go" = [ "/bin:/usr/bin:/sbin:/usr/sbin:/usr/local/bin:/usr/local/sbin" ];
-          "e2e/env/env.go" = [ "/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin" ];
-          "internal/pkg/util/env/clean.go" = [
-            "/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin"
-          ];
-          # Since 4.4.2, SingularityCE locates helper binaries (mount,
-          # mksquashfs, fusermount, ...) only via the "root search path" and
-          # "user search path" directives, no longer via env.DefaultPath.
-          # root search path (user search path is handled in postPatch below)
-          "pkg/util/singularityconf/config.go" = [
-            "/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin"
-          ];
-        };
-      }
-    ).overrideAttrs
-      (prevAttrs: {
-        postPatch =
-          prevAttrs.postPatch or ""
-          # Inject the Nixpkgs binary paths into the default user search path,
-          # after "$PATH" to keep the pre-4.4.2 lookup order.
-          + ''
-            substituteInPlace pkg/util/singularityconf/config.go \
-              --replace-fail \
-                '"$PATH:/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin"' \
-                "\"\$PATH:$systemDefaultPath''${systemDefaultPath:+:}/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin''${inputsDefaultPath:+:}$inputsDefaultPath\""
-          '';
-      });
-
-  genOverridenNixos =
-    package: packageName:
-    (nixos {
-      programs.singularity = {
-        enable = true;
-        inherit package;
-      };
-    }).config.programs.singularity.packageOverriden.overrideAttrs
-      (oldAttrs: {
-        meta = oldAttrs.meta // {
-          description = "";
-          longDescription = ''
-            This package produces identical store derivations to `pkgs.${packageName}`
-            overridden and installed by the NixOS module `programs.singularity`
-            with default configuration.
-
-            This is for binary substitutes only. Use pkgs.${packageName} instead.
-          '';
-        };
-      });
-in
-{
-  inherit apptainer singularity;
-
-  apptainer-overriden-nixos = genOverridenNixos apptainer "apptainer";
-  singularity-overriden-nixos = genOverridenNixos singularity "singularity";
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9f0c92484fae..c7ed5f1a0678 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8359,12 +8359,17 @@ with pkgs;
 
   pinboard-notes-backup = haskell.lib.compose.justStaticExecutables haskellPackages.pinboard-notes-backup;
 
-  inherit (callPackage ../applications/virtualization/singularity/packages.nix { })
-    singularity
-    singularity-overriden-nixos
-    ;
+  singularity =
+    let
+      definitionRaw = import ../applications/virtualization/singularity;
+    in
+    callPackage {
+      __functionArgs = lib.functionArgs apptainer.override // lib.functionArgs definitionRaw;
+      __functor = _: definitionRaw;
+    } { };
 
   apptainer-overridden-nixos = apptainer.tests.overridden-nixos;
+  singularity-overridden-nixos = singularity.tests.overridden-nixos;
 
   inherit (callPackages ../development/libraries/wlroots { })
     wlroots_0_19
