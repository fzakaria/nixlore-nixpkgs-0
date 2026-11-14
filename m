From: "Farid Zakaria" <farid.m.zakaria@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/binfmt: add relocatable executable support
Date: Sat, 14 Nov 2026 04:46:24 +0000
Message-ID: <587965.patch.fa9d8ec73c31@nixpkgs.nixlore.dev>
In-Reply-To: <587965@nixpkgs.nixlore.dev>
References: <587965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587965/commits/fa9d8ec73c31c8e2854d60bed3e3a8df5d82d547
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Linux 7.3 lets a binfmt_misc entry be backed by a BPF struct_ops
handler that picks the interpreter per binary [1][2]. That is enough to
resolve an ELF loader or a script interpreter relative to the
executable itself through $ORIGIN, which relocatable Nix closures need.

boot.binfmt.registrations gains recognitionType = "bpf". The handlers
come from boot.binfmt.bpfHandlers and are registered with bpftool
before systemd-binfmt writes the entries.

boot.binfmt.relocatable.enable uses this with two handlers from the
new kernelPackages.binfmt-origin:

- elf_origin runs native ELF64 binaries whose loader is "$ORIGIN/..."
  either in PT_INTERP or in a PT_INTERP_ORIGIN program header. The
  second form keeps an absolute PT_INTERP, so the binary still runs on
  older kernels. The binary runs as a native exec with the resolved
  loader substituted (BPF_BINPRM_LOADER).
- script_origin handles "#!$ORIGIN/..." on line 1, or on line 2 below
  an ordinary absolute "#!" line, optionally behind one comment token.
  The line 2 form keeps the script working without the handler [3].

No toolchain assigns a p_type to PT_INTERP_ORIGIN yet. The default is
0x6f726967 ("orig") and it is an option until one is agreed on.

[1] https://docs.kernel.org/admin-guide/binfmt-misc.html#bpf-backed-handlers
[2] https://lore.kernel.org/linux-fsdevel/20260711-binfmt-misc-bpf-v2-v2-0-d6591ceaf207@gmail.com/
[3] https://discourse.nixos.org/t/designing-relocatable-shebangs/80755

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../manual/release-notes/rl-2611.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 .../system/boot/binfmt-relocatable.nix        | 131 +++++++
 nixos/modules/system/boot/binfmt.nix          | 182 ++++++++--
 nixos/tests/all-tests.nix                     |   4 +
 nixos/tests/binfmt-relocatable.nix            | 204 +++++++++++
 .../linux/binfmt-origin/default.nix           |  96 +++++
 .../linux/binfmt-origin/src/elf_origin.bpf.c  | 235 ++++++++++++
 .../linux/binfmt-origin/src/origin.h          | 138 ++++++++
 .../binfmt-origin/src/script_origin.bpf.c     | 335 ++++++++++++++++++
 pkgs/top-level/linux-kernels.nix              |   7 +
 11 files changed, 1310 insertions(+), 25 deletions(-)
 create mode 100644 nixos/modules/system/boot/binfmt-relocatable.nix
 create mode 100644 nixos/tests/binfmt-relocatable.nix
 create mode 100644 pkgs/os-specific/linux/binfmt-origin/default.nix
 create mode 100644 pkgs/os-specific/linux/binfmt-origin/src/elf_origin.bpf.c
 create mode 100644 pkgs/os-specific/linux/binfmt-origin/src/origin.h
 create mode 100644 pkgs/os-specific/linux/binfmt-origin/src/script_origin.bpf.c

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 3c14c6745a47..c4922db4bf43 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -564,6 +564,8 @@
 
 - `services.k3s` and `services.rke2` now expose the images declared in `images` through a `/nix/store` directory symlinked into `/var/lib/rancher/${name}/agent/images/nixos/`. The directory's store path changes whenever any image derivation changes, which makes k3s/rke2 detect and re-import the new archives, while `/var/lib/rancher/${name}/agent/images/` itself remains a normal directory that can still be used for manually added images. Previously, each image was linked with a fixed file name directly in that directory, so the cluster would not notice image updates and old symlinks could become dangling. After upgrading, you may want to remove those dangling symlinks (that was the case already when you wanted to stop deploying an image).
 
+- [boot.binfmt.registrations](#opt-boot.binfmt.registrations) accepts `recognitionType = "bpf"` for the bpf-backed binfmt_misc handlers added in Linux 7.3, loaded through [boot.binfmt.bpfHandlers](#opt-boot.binfmt.bpfHandlers). [boot.binfmt.relocatable.enable](#opt-boot.binfmt.relocatable.enable) uses them to run relocatable executables whose ELF loader or `#!` interpreter is given relative to the executable as `$ORIGIN/...`.
+
 - `services.cassandra` now writes JVM crash logs (`hs_err_pid*.log`) to [`services.cassandra.homeDir`](#opt-services.cassandra.homeDir) instead of `/tmp`.
 
 - `services.cassandra` now runs with `PrivateTmp`. Cassandra keeps no durable or high-traffic data in `/tmp`, so this change only improves the security posture, but at the cost of ease of access to some diagnostic files. The private `/tmp` is a directory on the same file system as before, and systemd removes it when the service stops. See [](#module-services-cassandra-diagnostics) for the files that this affects, and for the commands that now need to run in the mount namespace of the service.
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index e6054cb5673f..6b350cb28992 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1994,6 +1994,7 @@
   ./system/activation/specialisation.nix
   ./system/activation/switchable-system.nix
   ./system/activation/top-level.nix
+  ./system/boot/binfmt-relocatable.nix
   ./system/boot/binfmt.nix
   ./system/boot/clevis-luks-askpass.nix
   ./system/boot/clevis.nix
diff --git a/nixos/modules/system/boot/binfmt-relocatable.nix b/nixos/modules/system/boot/binfmt-relocatable.nix
new file mode 100644
index 000000000000..14ee5c8f6c4b
--- /dev/null
+++ b/nixos/modules/system/boot/binfmt-relocatable.nix
@@ -0,0 +1,131 @@
+{
+  config,
+  lib,
+  ...
+}:
+let
+  inherit (lib)
+    mkEnableOption
+    mkIf
+    mkMerge
+    mkOption
+    types
+    ;
+
+  cfg = config.boot.binfmt.relocatable;
+  inherit (config.boot.kernelPackages) kernel;
+
+  # bpf-backed binfmt_misc handlers arrived in this kernel release.
+  minKernelVersion = "7.3";
+
+  # Program header types reserved for operating system specific semantics.
+  ptLoos = lib.fromHexString "60000000";
+  ptHios = lib.fromHexString "6fffffff";
+
+  # Struct_ops names compiled into the objects of the binfmt-origin package.
+  elfHandler = "elf_origin";
+  scriptHandler = "script_origin";
+in
+{
+  options.boot.binfmt.relocatable = {
+    enable = mkEnableOption ''
+      relocatable executables, whose ELF loader or `#!` interpreter is named
+      relative to the executable's own directory with `$ORIGIN`. This
+      registers BPF binfmt_misc handlers and requires Linux 7.3 or newer'';
+
+    elf.enable = mkOption {
+      type = types.bool;
+      default = true;
+      description = ''
+        Whether to run ELF64 binaries whose loader is given as
+        `$ORIGIN/...`, either in `PT_INTERP` itself or in a program header
+        of type {option}`boot.binfmt.relocatable.ptInterpOriginType`. The
+        latter keeps an absolute `PT_INTERP` so the binary also runs where
+        this handler is not loaded. The binary runs as a native exec with
+        the resolved loader substituted.
+      '';
+    };
+
+    scripts.enable = mkOption {
+      type = types.bool;
+      default = true;
+      description = ''
+        Whether to run scripts whose interpreter is given as `#!$ORIGIN/...`,
+        either on line 1, or on line 2 after an ordinary absolute `#!` line
+        on line 1 (optionally behind one comment token such as `--`). The
+        line 2 form keeps the script runnable where this handler is not
+        loaded.
+      '';
+    };
+
+    ptInterpOriginType = mkOption {
+      type = types.ints.between ptLoos ptHios;
+      default = lib.fromHexString "6f726967";
+      defaultText = lib.literalExpression ''lib.fromHexString "6f726967"'';
+      description = ''
+        Program header type (`p_type`) of the segment that holds a
+        relocatable `$ORIGIN/...` loader path next to an absolute
+        `PT_INTERP`. No toolchain defines this type yet, so it is chosen
+        from the OS-specific range `PT_LOOS`..`PT_HIOS`. The default spells
+        "orig" in ASCII.
+      '';
+    };
+
+    package = mkOption {
+      type = types.package;
+      default =
+        let
+          pkg = config.boot.kernelPackages.binfmt-origin or null;
+        in
+        if pkg == null then
+          throw "boot.binfmt.relocatable requires Linux ${minKernelVersion} or newer"
+        else
+          pkg.override { inherit (cfg) ptInterpOriginType; };
+      defaultText = lib.literalExpression ''
+        config.boot.kernelPackages.binfmt-origin.override {
+          inherit (config.boot.binfmt.relocatable) ptInterpOriginType;
+        }
+      '';
+      description = ''
+        Package providing `lib/bpf/elf_origin.bpf.o` and
+        `lib/bpf/script_origin.bpf.o`, built against the BTF of the running
+        kernel.
+      '';
+    };
+  };
+
+  config = mkIf cfg.enable (mkMerge [
+    {
+      assertions = [
+        {
+          assertion = lib.versionAtLeast kernel.version minKernelVersion;
+          message = "boot.binfmt.relocatable requires Linux ${minKernelVersion} or newer, but boot.kernelPackages is ${kernel.version}.";
+        }
+      ];
+
+      # Checked against the kernel's actual .config when the system is built.
+      system.requiredKernelConfig = with config.lib.kernelConfig; [
+        (isYes "BINFMT_MISC")
+        (isYes "BINFMT_MISC_BPF")
+      ];
+    }
+
+    (mkIf cfg.elf.enable {
+      boot.binfmt.bpfHandlers.${elfHandler}.object = "${cfg.package}/lib/bpf/${elfHandler}.bpf.o";
+      boot.binfmt.registrations.elf-origin = {
+        recognitionType = "bpf";
+        bpfHandler = elfHandler;
+      };
+    })
+
+    (mkIf cfg.scripts.enable {
+      boot.binfmt.bpfHandlers.${scriptHandler}.object = "${cfg.package}/lib/bpf/${scriptHandler}.bpf.o";
+      boot.binfmt.registrations.script-origin = {
+        recognitionType = "bpf";
+        bpfHandler = scriptHandler;
+      };
+    })
+  ]);
+
+  meta.maintainers = with lib.maintainers; [ fzakaria ];
+}
diff --git a/nixos/modules/system/boot/binfmt.nix b/nixos/modules/system/boot/binfmt.nix
index 5506dc16bdc4..8e3fdc1ea9e5 100644
--- a/nixos/modules/system/boot/binfmt.nix
+++ b/nixos/modules/system/boot/binfmt.nix
@@ -15,6 +15,12 @@ let
 
   cfg = config.boot.binfmt;
 
+  # Registrations backed by a bpf handler have no interpreter of their own.
+  staticRegistrations = lib.filterAttrs (_: reg: reg.recognitionType != "bpf") cfg.registrations;
+
+  # Where the struct_ops links of bpf handlers are pinned.
+  bpfHandlerPinDir = "/sys/fs/bpf/binfmt_misc";
+
   makeBinfmtLine =
     name:
     {
@@ -26,23 +32,29 @@ let
       openBinary,
       matchCredentials,
       fixBinary,
+      bpfHandler,
       ...
     }:
-    let
-      type = if recognitionType == "magic" then "M" else "E";
-      offset' = toString offset;
-      mask' = toString mask;
-      interpreter = "/run/binfmt/${name}";
-      flags =
-        if !(matchCredentials -> openBinary) then
-          throw "boot.binfmt.registrations.${name}: you can't specify openBinary = false when matchCredentials = true."
-        else
-          optionalString preserveArgvZero "P"
-          + optionalString (openBinary && !matchCredentials) "O"
-          + optionalString matchCredentials "C"
-          + optionalString fixBinary "F";
-    in
-    ":${name}:${type}:${offset'}:${magicOrExtension}:${mask'}:${interpreter}:${flags}";
+    # A bpf entry carries neither offset, magic nor mask, and its handler
+    # picks the invocation flags per exec.
+    if recognitionType == "bpf" then
+      ":${name}:B::::${bpfHandler}:"
+    else
+      let
+        type = if recognitionType == "magic" then "M" else "E";
+        offset' = toString offset;
+        mask' = toString mask;
+        interpreter = "/run/binfmt/${name}";
+        flags =
+          if !(matchCredentials -> openBinary) then
+            throw "boot.binfmt.registrations.${name}: you can't specify openBinary = false when matchCredentials = true."
+          else
+            optionalString preserveArgvZero "P"
+            + optionalString (openBinary && !matchCredentials) "O"
+            + optionalString matchCredentials "C"
+            + optionalString fixBinary "F";
+      in
+      ":${name}:${type}:${offset'}:${magicOrExtension}:${mask'}:${interpreter}:${flags}";
 
   mkInterpreter =
     name:
@@ -79,13 +91,33 @@ in
               options = {
                 recognitionType = mkOption {
                   default = "magic";
-                  description = "Whether to recognize executables by magic number or extension.";
+                  description = ''
+                    Whether to recognize executables by magic number, by
+                    extension, or by a bpf handler (see {option}`bpfHandler`).
+                  '';
                   type = types.enum [
                     "magic"
                     "extension"
+                    "bpf"
                   ];
                 };
 
+                bpfHandler = mkOption {
+                  default = null;
+                  example = "elf_origin";
+                  description = ''
+                    Name of the `binfmt_misc_ops` struct_ops handler that
+                    matches executables and selects their interpreter, when
+                    {option}`recognitionType` is `"bpf"`. The handler has to
+                    be loaded through {option}`boot.binfmt.bpfHandlers`.
+                    Requires Linux 7.3 or newer.
+
+                    See the "bpf-backed handlers" section of the kernel docs
+                    for more details.
+                  '';
+                  type = types.nullOr types.str;
+                };
+
                 offset = mkOption {
                   default = null;
                   description = "The byte offset of the magic number used for recognition.";
@@ -93,8 +125,12 @@ in
                 };
 
                 magicOrExtension = mkOption {
-                  description = "The magic number or extension to match on.";
-                  type = types.str;
+                  default = null;
+                  description = ''
+                    The magic number or extension to match on. Required
+                    unless {option}`recognitionType` is `"bpf"`.
+                  '';
+                  type = types.nullOr types.str;
                 };
 
                 mask = mkOption {
@@ -104,14 +140,17 @@ in
                 };
 
                 interpreter = mkOption {
+                  default = null;
                   description = ''
-                    The interpreter to invoke to run the program.
+                    The interpreter to invoke to run the program. Required
+                    unless {option}`recognitionType` is `"bpf"`, where the
+                    handler selects the interpreter.
 
                     Note that the actual registration will point to
                     /run/binfmt/''${name}, so the kernel interpreter length
                     limit doesn't apply.
                   '';
-                  type = types.path;
+                  type = types.nullOr types.path;
                 };
 
                 preserveArgvZero = mkOption {
@@ -186,6 +225,34 @@ in
         );
       };
 
+      bpfHandlers = mkOption {
+        default = { };
+        example = lib.literalExpression ''
+          {
+            elf_origin.object = "''${config.boot.kernelPackages.binfmt-origin}/lib/bpf/elf_origin.bpf.o";
+          }
+        '';
+        description = ''
+          BPF objects holding `binfmt_misc_ops` struct_ops handlers, which
+          registrations with {option}`recognitionType` `"bpf"` refer to by
+          name. Each object is registered with `bpftool struct_ops register`
+          before {command}`systemd-binfmt` writes the registrations.
+          Requires Linux 7.3 or newer with `CONFIG_BINFMT_MISC_BPF`.
+        '';
+        type = types.attrsOf (
+          types.submodule {
+            options.object = mkOption {
+              description = ''
+                Compiled BPF object with one or more `binfmt_misc_ops`
+                struct_ops maps. It has to carry BTF compatible with the
+                running kernel.
+              '';
+              type = types.path;
+            };
+          }
+        );
+      };
+
       emulatedSystems = mkOption {
         default = [ ];
         example = [
@@ -227,10 +294,34 @@ in
   };
 
   config = {
-    assertions = lib.mapAttrsToList (name: reg: {
-      assertion = reg.fixBinary -> !reg.wrapInterpreterInShell;
-      message = "boot.binfmt.registrations.\"${name}\" cannot have fixBinary when the interpreter is invoked through a shell.";
-    }) cfg.registrations;
+    assertions = lib.concatLists (
+      lib.mapAttrsToList (
+        name: reg:
+        let
+          isBpf = reg.recognitionType == "bpf";
+        in
+        [
+          {
+            assertion = reg.fixBinary -> !reg.wrapInterpreterInShell;
+            message = "boot.binfmt.registrations.\"${name}\" cannot have fixBinary when the interpreter is invoked through a shell.";
+          }
+          {
+            assertion = !isBpf -> (reg.magicOrExtension != null && reg.interpreter != null);
+            message = "boot.binfmt.registrations.\"${name}\" needs magicOrExtension and interpreter unless recognitionType is \"bpf\".";
+          }
+          {
+            assertion = isBpf -> reg.bpfHandler != null;
+            message = "boot.binfmt.registrations.\"${name}\" needs bpfHandler when recognitionType is \"bpf\".";
+          }
+          {
+            # The handler decides these per exec with bpf_binprm_set_flags().
+            assertion =
+              isBpf -> !(reg.preserveArgvZero || reg.openBinary || reg.matchCredentials || reg.fixBinary);
+            message = "boot.binfmt.registrations.\"${name}\": preserveArgvZero, openBinary, matchCredentials and fixBinary are chosen by the bpf handler and cannot be set.";
+          }
+        ]
+      ) cfg.registrations
+    );
 
     boot.binfmt.registrations = builtins.listToAttrs (
       map (
@@ -297,7 +388,7 @@ in
           "d /run/binfmt 0755 -"
         ]
         ++ lib.mapAttrsToList (name: interpreter: "L+ /run/binfmt/${name} - - - - ${interpreter}") (
-          lib.mapAttrs mkInterpreter config.boot.binfmt.registrations
+          lib.mapAttrs mkInterpreter staticRegistrations
         );
       }
 
@@ -310,6 +401,47 @@ in
         services.systemd-binfmt.after = [ "systemd-tmpfiles-setup.service" ];
         services.systemd-binfmt.restartTriggers = [ (builtins.toJSON config.boot.binfmt.registrations) ];
       })
+
+      (lib.mkIf (cfg.bpfHandlers != { }) {
+        # Register the struct_ops handlers before systemd-binfmt writes the
+        # 'B' entries naming them. requiredBy makes systemd-binfmt Require
+        # this unit, so restarting it for a new object also restarts
+        # systemd-binfmt, which re-creates the entries against the new
+        # handlers.
+        services.binfmt-bpf-handlers = {
+          description = "Register BPF binfmt_misc handlers";
+          documentation = [
+            "https://docs.kernel.org/admin-guide/binfmt-misc.html#bpf-backed-handlers"
+          ];
+          before = [
+            "systemd-binfmt.service"
+            "shutdown.target"
+          ];
+          requiredBy = [ "systemd-binfmt.service" ];
+          conflicts = [ "shutdown.target" ];
+          unitConfig.DefaultDependencies = false;
+
+          serviceConfig = {
+            Type = "oneshot";
+            RemainAfterExit = true;
+            # Unpinning a handler's link unregisters its name; entries that
+            # already use it keep it alive until they are removed.
+            ExecStop = "${pkgs.coreutils}/bin/rm -rf ${bpfHandlerPinDir}";
+          };
+
+          script = ''
+            # Drop links pinned by an earlier run so the names are free.
+            rm -rf ${bpfHandlerPinDir}
+            mkdir -p ${bpfHandlerPinDir}
+          ''
+          + lib.concatStrings (
+            lib.mapAttrsToList (name: handler: ''
+              mkdir -p ${bpfHandlerPinDir}/${name}
+              ${lib.getExe' pkgs.bpftools "bpftool"} struct_ops register ${handler.object} ${bpfHandlerPinDir}/${name}
+            '') cfg.bpfHandlers
+          );
+        };
+      })
     ];
   };
 }
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 5f9d855cc42f..e8ba7fc28304 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -348,6 +348,10 @@ in
     _module.args.compression = "xz";
   };
   bind = runTest ./bind.nix;
+  binfmt-relocatable = runTestOn [
+    "x86_64-linux"
+    "aarch64-linux"
+  ] ./binfmt-relocatable.nix;
   bird2 = import ./bird.nix {
     inherit (pkgs) lib;
     inherit runTest;
diff --git a/nixos/tests/binfmt-relocatable.nix b/nixos/tests/binfmt-relocatable.nix
new file mode 100644
index 000000000000..e3c0646b1a0b
--- /dev/null
+++ b/nixos/tests/binfmt-relocatable.nix
@@ -0,0 +1,204 @@
+# Tests boot.binfmt.relocatable: copies a binary, its loader and libc, and
+# a handful of scripts out of the store into a directory the VM then moves
+# around, and checks that each one still finds its loader or interpreter
+# through $ORIGIN, as a native exec with the expected argv.
+{ lib, pkgs, ... }:
+let
+  # Same default as boot.binfmt.relocatable.ptInterpOriginType.
+  ptInterpOriginType = lib.fromHexString "6f726967";
+
+  # Prints its argv and /proc/self/exe, one "key=value" per line.
+  showSrc = pkgs.writeText "show.c" ''
+    #include <stdio.h>
+    #include <unistd.h>
+
+    int main(int argc, char **argv) {
+      char exe[4096];
+      ssize_t n = readlink("/proc/self/exe", exe, sizeof(exe) - 1);
+
+      if (n < 0) {
+        perror("readlink");
+        return 1;
+      }
+      exe[n] = '\0';
+
+      for (int i = 0; i < argc; i++) {
+        printf("argv[%d]=%s\n", i, argv[i]);
+      }
+      printf("exe=%s\n", exe);
+      return 0;
+    }
+  '';
+
+  # Repurposes the first PT_NOTE program header as a PT_INTERP_ORIGIN
+  # header pointing at a "$ORIGIN/..." string appended to the file. The
+  # kernel and ld.so ignore unknown program header types, and losing the
+  # build-id/ABI notes does not matter for this test.
+  addInterpOrigin = pkgs.writeText "add-interp-origin.py" ''
+    import struct
+    import sys
+
+    PT_NOTE = 4
+    PF_R = 4
+    PHDR = struct.Struct("<IIQQQQQQ")
+
+    path, p_type, value = sys.argv[1], int(sys.argv[2]), sys.argv[3]
+    data = bytearray(open(path, "rb").read())
+
+    # Only little-endian ELF64 is handled, like the bpf handler.
+    assert data[:4] == b"\x7fELF" and data[4] == 2 and data[5] == 1
+
+    payload = value.encode() + b"\0"
+    offset = len(data)
+    data += payload
+
+    e_phoff = struct.unpack_from("<Q", data, 0x20)[0]
+    e_phentsize, e_phnum = struct.unpack_from("<HH", data, 0x36)
+    for i in range(e_phnum):
+        base = e_phoff + i * e_phentsize
+        if struct.unpack_from("<I", data, base)[0] != PT_NOTE:
+            continue
+        PHDR.pack_into(data, base, p_type, PF_R, offset, 0, 0, len(payload), 0, 1)
+        break
+    else:
+        sys.exit(f"{path}: no PT_NOTE program header to repurpose")
+
+    open(path, "wb").write(data)
+  '';
+
+  # The relocatable tree:
+  #   bin/show                plain store binary (the absolute fallback)
+  #   bin/origin-interp       PT_INTERP = "$ORIGIN/../lib/<ld.so>"
+  #   bin/origin-phdr         PT_INTERP = "/nonexistent/<ld.so>" plus
+  #                           PT_INTERP_ORIGIN = "$ORIGIN/../lib/<ld.so>"
+  #   bin/line1               "#!$ORIGIN/origin-interp line one"
+  #   bin/line2               "#!/nonexistent/sh", then "#!$ORIGIN/..."
+  #   bin/line2-leader        "#!/nonexistent/lua", then "-- #!$ORIGIN/..."
+  #   bin/line2-compat        "#!<store show>", then "# #!$ORIGIN/..."
+  #   lib/                    the loader and libc
+  fixtures =
+    pkgs.runCommandCC "binfmt-relocatable-fixtures"
+      {
+        nativeBuildInputs = [
+          pkgs.patchelf
+          pkgs.python3
+        ];
+      }
+      ''
+        mkdir -p $out/bin $out/lib
+        ldso=$(cat $NIX_CC/nix-support/dynamic-linker)
+        ldname=$(basename "$ldso")
+
+        # The loader and libc move along with the binaries.
+        cp "$ldso" "$(dirname "$ldso")/libc.so.6" $out/lib/
+        chmod u+w $out/lib/*
+
+        $CC -o show ${showSrc}
+        install -m755 show $out/bin/show
+
+        # Loader named in PT_INTERP itself.
+        install -m755 show $out/bin/origin-interp
+        patchelf --set-interpreter "\$ORIGIN/../lib/$ldname" \
+          --set-rpath "\$ORIGIN/../lib" $out/bin/origin-interp
+
+        # Loader named in PT_INTERP_ORIGIN; PT_INTERP cannot work here.
+        install -m755 show $out/bin/origin-phdr
+        patchelf --set-interpreter "/nonexistent/$ldname" \
+          --set-rpath "\$ORIGIN/../lib" $out/bin/origin-phdr
+        python3 ${addInterpOrigin} $out/bin/origin-phdr \
+          ${toString ptInterpOriginType} "\$ORIGIN/../lib/$ldname"
+
+        printf '#!$ORIGIN/origin-interp line one\n' > $out/bin/line1
+        printf '#!/nonexistent/sh\n#!$ORIGIN/origin-interp two\n' > $out/bin/line2
+        printf '#!/nonexistent/lua\n-- #!$ORIGIN/origin-interp\n' > $out/bin/line2-leader
+        printf '#!%s\n# #!$ORIGIN/origin-interp compat \n' "$out/bin/show" > $out/bin/line2-compat
+        chmod 755 $out/bin/line*
+      '';
+in
+{
+  name = "binfmt-relocatable";
+  meta.maintainers = with lib.maintainers; [ fzakaria ];
+
+  nodes.machine = {
+    boot.kernelPackages = pkgs.linuxPackages_latest;
+    boot.binfmt.relocatable.enable = true;
+    system.extraDependencies = [ fixtures ];
+  };
+
+  testScript = ''
+    def show(cmd):
+        """Run cmd and parse the key=value lines printed by show.c."""
+        result: dict[str, str] = {}
+        for line in machine.succeed(cmd).splitlines():
+            key, _, value = line.partition("=")
+            result[key] = value
+        return result
+
+    machine.wait_for_unit("systemd-binfmt.service")
+
+    with subtest("handlers are registered as bpf entries"):
+        for entry, handler in [("elf-origin", "elf_origin"), ("script-origin", "script_origin")]:
+            status = machine.succeed(f"cat /proc/sys/fs/binfmt_misc/{entry}")
+            assert "enabled" in status, status
+            assert f"bpf {handler}" in status, status
+
+    # Copy the tree out of the store and move it, so nothing can be found
+    # through a store path or the directory it was first created in.
+    machine.succeed(
+        "cp -r ${fixtures} /tmp/build",
+        "chmod -R u+w /tmp/build",
+        "mv /tmp/build /tmp/moved",
+    )
+    root = "/tmp/moved/bin"
+
+    with subtest("ordinary binaries and scripts are untouched"):
+        machine.succeed("true", "${pkgs.runtimeShell} -c true")
+        r = show("${fixtures}/bin/show a")
+        assert r["exe"] == "${fixtures}/bin/show", r
+
+    with subtest("$ORIGIN in PT_INTERP runs as a native exec"):
+        r = show(f"{root}/origin-interp a b")
+        assert r["argv[0]"] == f"{root}/origin-interp", r
+        assert r["argv[1]"] == "a" and r["argv[2]"] == "b", r
+        assert r["exe"] == f"{root}/origin-interp", r
+
+    with subtest("PT_INTERP_ORIGIN wins over an absolute PT_INTERP"):
+        r = show("cd /tmp/moved && ./bin/origin-phdr x")
+        assert r["argv[0]"] == "./bin/origin-phdr", r
+        assert r["exe"] == f"{root}/origin-phdr", r
+
+    with subtest("#!$ORIGIN on line 1, with an argument"):
+        r = show(f"{root}/line1 arg")
+        assert r["argv[0]"] == f"{root}/origin-interp", r
+        assert r["argv[1]"] == "line one", r
+        assert r["argv[2]"] == f"{root}/line1", r
+        assert r["argv[3]"] == "arg", r
+
+    with subtest("#!$ORIGIN on line 2"):
+        r = show(f"{root}/line2")
+        assert r["argv[0]"] == f"{root}/origin-interp", r
+        assert r["argv[1]"] == "two", r
+        assert r["argv[2]"] == f"{root}/line2", r
+
+    with subtest("#!$ORIGIN on line 2 behind a comment token"):
+        r = show(f"{root}/line2-leader")
+        assert r["argv[0]"] == f"{root}/origin-interp", r
+        assert r["argv[1]"] == f"{root}/line2-leader", r
+
+    with subtest("line 2 is preferred, and line 1 takes over without the handler"):
+        r = show(f"{root}/line2-compat")
+        assert r["argv[0]"] == f"{root}/origin-interp", r
+        assert r["argv[1]"] == "compat", r
+
+        machine.succeed("echo 0 > /proc/sys/fs/binfmt_misc/script-origin")
+        r = show(f"{root}/line2-compat")
+        assert r["exe"] == "${fixtures}/bin/show", r
+        assert r["argv[1]"] == f"{root}/line2-compat", r
+        machine.succeed("echo 1 > /proc/sys/fs/binfmt_misc/script-origin")
+
+    with subtest("handlers survive a restart of systemd-binfmt"):
+        machine.succeed("systemctl restart systemd-binfmt.service")
+        r = show(f"{root}/origin-interp")
+        assert r["exe"] == f"{root}/origin-interp", r
+  '';
+}
diff --git a/pkgs/os-specific/linux/binfmt-origin/default.nix b/pkgs/os-specific/linux/binfmt-origin/default.nix
new file mode 100644
index 000000000000..ea1ffa625ac5
--- /dev/null
+++ b/pkgs/os-specific/linux/binfmt-origin/default.nix
@@ -0,0 +1,96 @@
+{
+  lib,
+  stdenvNoCC,
+  kernel,
+  ebpf-headers,
+  libbpf,
+  llvmPackages,
+  nixosTests,
+  # Program header type that carries a relocatable "$ORIGIN/..." loader
+  # path next to an absolute PT_INTERP. It is not standardised, so it is
+  # chosen from the OS-specific range PT_LOOS..PT_HIOS. Defaults to ASCII
+  # "orig".
+  ptInterpOriginType ? lib.fromHexString "6f726967",
+}:
+
+let
+  ptLoos = lib.fromHexString "60000000";
+  ptHios = lib.fromHexString "6fffffff";
+
+  # e_machine values (from include/uapi/linux/elf-em.h) of the 64-bit
+  # architectures whose kernels have a BPF JIT.
+  elfMachines = {
+    x86_64 = 62;
+    aarch64 = 183;
+    powerpc64le = 21;
+    riscv64 = 243;
+    loongarch64 = 258;
+  };
+  elfMachine =
+    elfMachines.${stdenvNoCC.hostPlatform.parsed.cpu.name}
+      or (throw "binfmt-origin: unsupported architecture ${stdenvNoCC.hostPlatform.parsed.cpu.name}");
+in
+
+assert lib.assertMsg (
+  ptInterpOriginType >= ptLoos && ptInterpOriginType <= ptHios
+) "binfmt-origin: ptInterpOriginType must lie in PT_LOOS..PT_HIOS (0x60000000-0x6fffffff)";
+
+stdenvNoCC.mkDerivation {
+  pname = "binfmt-origin";
+  version = kernel.version;
+
+  src = ./src;
+
+  nativeBuildInputs = [ llvmPackages.clang-unwrapped ];
+
+  # The objects are compiled against this kernel's BTF so the struct_ops
+  # type, the kfuncs and enum bpf_binprm_flags are the ones it will see.
+  buildPhase = ''
+    runHook preBuild
+
+    for prog in elf_origin script_origin; do
+      clang -g -O2 -target bpf -mcpu=v3 \
+        -DBPF_NO_KFUNC_PROTOTYPES \
+        -DPT_INTERP_ORIGIN=${toString ptInterpOriginType} \
+        -DELF_MACHINE=${toString elfMachine} \
+        -I${ebpf-headers} -I${lib.getDev libbpf}/include \
+        -c "$prog.bpf.c" -o "$prog.bpf.o"
+    done
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm444 -t $out/lib/bpf elf_origin.bpf.o script_origin.bpf.o
+
+    runHook postInstall
+  '';
+
+  # BTF in the objects is required by the loader, keep the debug info.
+  dontStrip = true;
+
+  passthru = {
+    inherit ptInterpOriginType;
+    tests = {
+      inherit (nixosTests) binfmt-relocatable;
+    };
+  };
+
+  meta = {
+    description = "binfmt_misc BPF handlers resolving $ORIGIN-relative ELF loaders and #! interpreters";
+    longDescription = ''
+      BPF struct_ops programs for Linux 7.3+ binfmt_misc 'B' entries.
+      elf_origin runs ELF binaries whose loader is named relative to the
+      binary, through either a PT_INTERP starting with "$ORIGIN/" or a
+      PT_INTERP_ORIGIN program header. script_origin does the same for
+      "#!" interpreters, on line 1 or as a backwards compatible line 2.
+    '';
+    license = lib.licenses.gpl2Only;
+    platforms = lib.intersectLists lib.platforms.linux (
+      lib.concatMap (cpu: lib.platforms.${cpu} or [ ]) (lib.attrNames elfMachines)
+    );
+    maintainers = with lib.maintainers; [ fzakaria ];
+  };
+}
diff --git a/pkgs/os-specific/linux/binfmt-origin/src/elf_origin.bpf.c b/pkgs/os-specific/linux/binfmt-origin/src/elf_origin.bpf.c
new file mode 100644
index 000000000000..b3aa0cf5aaa7
--- /dev/null
+++ b/pkgs/os-specific/linux/binfmt-origin/src/elf_origin.bpf.c
@@ -0,0 +1,235 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * elf_origin.bpf.c - $ORIGIN-relative ELF loaders for binfmt_misc
+ *
+ * A binfmt_misc_ops handler for relocatable ELF64 binaries. The loader of
+ * such a binary is named relative to the directory holding the binary,
+ * in one of two places:
+ *
+ *  - a PT_INTERP_ORIGIN program header whose contents are
+ *    "$ORIGIN/<path>\0". PT_INTERP keeps an absolute path, so the binary
+ *    still runs on kernels without this handler as long as that path
+ *    exists. PT_INTERP_ORIGIN is preferred when both are present.
+ *
+ *  - PT_INTERP itself starting with "$ORIGIN/". Such a binary only runs
+ *    with this handler loaded.
+ *
+ * The loader is substituted with BPF_BINPRM_LOADER, so the binary runs as
+ * a native exec: argv, /proc/self/exe, AT_SECURE and the address space
+ * layout are exactly as if the kernel had found the loader itself.
+ *
+ * PT_INTERP_ORIGIN is not a standardised program header type. Its value
+ * lives in the OS-specific range (PT_LOOS..PT_HIOS) and is set at build
+ * time with -DPT_INTERP_ORIGIN=<value>.
+ */
+#include "origin.h"
+
+char _license[] SEC("license") = "GPL";
+
+#ifndef PT_INTERP_ORIGIN
+#define PT_INTERP_ORIGIN	0x6f726967	/* "orig" */
+#endif
+
+/*
+ * e_machine of the architecture the handler runs on. Loader substitution
+ * only works for native binaries, so foreign ones are left to other
+ * binfmt_misc entries such as qemu-user.
+ */
+#ifndef ELF_MACHINE
+#error "ELF_MACHINE must be set to the native e_machine value"
+#endif
+
+#define PT_INTERP		3
+#define EI_CLASS		4
+#define ELFCLASS64		2
+
+/* Is the prefetched header that of an ELF64 file? */
+static __always_inline bool is_elf64(struct linux_binprm *bprm)
+{
+	return bprm->buf[0] == 0x7f && bprm->buf[1] == 'E' &&
+	       bprm->buf[2] == 'L' && bprm->buf[3] == 'F' &&
+	       bprm->buf[EI_CLASS] == ELFCLASS64;
+}
+
+/* Does the segment described by @phdr start with "$ORIGIN/"? */
+static __always_inline bool segment_has_origin(struct bpf_dynptr *dp,
+					       const struct elf64_phdr *phdr)
+{
+	char prefix[ORIGIN_LEN + 1];
+
+	if (phdr->p_filesz < ORIGIN_MIN_SIZE) {
+		return false;
+	}
+	if (bpf_dynptr_read(prefix, sizeof(prefix), dp, phdr->p_offset, 0)) {
+		return false;
+	}
+
+	return has_origin_prefix(prefix);
+}
+
+/*
+ * Find the program header naming an "$ORIGIN/..." loader and copy it to
+ * @out. A matching PT_INTERP_ORIGIN wins over a matching PT_INTERP.
+ */
+static __always_inline bool find_origin_phdr(struct bpf_dynptr *dp,
+					     struct elf64_phdr *out)
+{
+	struct elf64_phdr phdr;
+	struct elf64_hdr ehdr;
+	bool found = false;
+	int i;
+
+	/* Only well-formed native ELF64 program header tables are walked. */
+	if (bpf_dynptr_read(&ehdr, sizeof(ehdr), dp, 0, 0)) {
+		return false;
+	}
+	if (ehdr.e_machine != ELF_MACHINE) {
+		return false;
+	}
+	if (ehdr.e_phentsize != sizeof(struct elf64_phdr)) {
+		return false;
+	}
+
+	bpf_for(i, 0, ehdr.e_phnum) {
+		if (i >= MAX_PHDRS) {
+			break;
+		}
+		if (bpf_dynptr_read(&phdr, sizeof(phdr), dp,
+				    ehdr.e_phoff + i * sizeof(phdr), 0)) {
+			return false;
+		}
+
+		/* The relocatable header is authoritative; stop looking. */
+		if (phdr.p_type == PT_INTERP_ORIGIN) {
+			if (!segment_has_origin(dp, &phdr)) {
+				continue;
+			}
+			*out = phdr;
+			found = true;
+			break;
+		}
+
+		/* Remember an "$ORIGIN/" PT_INTERP, but keep scanning. */
+		if (phdr.p_type == PT_INTERP && !found &&
+		    segment_has_origin(dp, &phdr)) {
+			*out = phdr;
+			found = true;
+		}
+	}
+
+	return found;
+}
+
+/*
+ * Claim ELF64 binaries that name an "$ORIGIN/" loader. Everything else is
+ * declined here, so later binfmt_misc entries and binfmt_elf see it as if
+ * this handler did not exist.
+ */
+SEC("struct_ops.s/match")
+bool BPF_PROG(elf_origin_match, struct linux_binprm *bprm)
+{
+	struct elf64_phdr phdr;
+	struct bpf_dynptr dp;
+	bool ours = false;
+
+	if (!is_elf64(bprm)) {
+		return false;
+	}
+
+	/* The dynptr must be discarded on every path once requested. */
+	if (!bpf_dynptr_from_file(bprm->file, 0, &dp)) {
+		ours = find_origin_phdr(&dp, &phdr);
+	}
+	bpf_dynptr_file_discard(&dp);
+
+	return ours;
+}
+
+/*
+ * Resolve the "$ORIGIN/" loader against the binary's directory and run
+ * the binary natively with that loader. The file is read again: -ENOEXEC
+ * only covers a binary that changed since the match and is no longer ours.
+ */
+SEC("struct_ops.s/load")
+int BPF_PROG(elf_origin_load, struct linux_binprm *bprm)
+{
+	__u64 id = bpf_get_current_pid_tgid();
+	struct elf64_phdr phdr;
+	struct bpf_dynptr dp;
+	struct scratch *sc;
+	int ret = -ENOEXEC;
+	__u32 isz;
+
+	/* Locate the loader path again. */
+	if (bpf_dynptr_from_file(bprm->file, 0, &dp)) {
+		goto out;
+	}
+	if (!find_origin_phdr(&dp, &phdr)) {
+		goto out;
+	}
+
+	isz = phdr.p_filesz;
+	if (isz < ORIGIN_MIN_SIZE || isz >= PATH_MAX) {
+		goto out;
+	}
+	/*
+	 * The range check above tests a zero-extended copy of the u64
+	 * p_filesz, so the verifier does not carry the bound over to the
+	 * dynptr_read() length below. Mask isz to the buffer size (a power of
+	 * two) and materialise it with a barrier so the read uses the bounded
+	 * register.
+	 */
+	isz &= PATH_MAX - 1;
+	barrier_var(isz);
+
+	sc = scratch_get(id);
+	if (!sc) {
+		goto out_del;
+	}
+
+	/* Copy the loader path and check it is still "$ORIGIN/...\0". */
+	if (bpf_dynptr_read(sc->interp, isz, &dp, phdr.p_offset, 0)) {
+		goto out_del;
+	}
+	/*
+	 * The verifier only knows isz is in [0, PATH_MAX) after the mask, so
+	 * isz - 1 could wrap. Masking the index again keeps it in bounds; for
+	 * the isz values that get here the mask leaves isz - 1 unchanged.
+	 */
+	if (sc->interp[(isz - 1) & (PATH_MAX - 1)] != '\0') {
+		goto out_del;
+	}
+	if (!has_origin_prefix(sc->interp)) {
+		goto out_del;
+	}
+
+	/*
+	 * From here on failures fail the exec. Falling back to binfmt_elf
+	 * would resolve a literal "$ORIGIN/..." PT_INTERP against the
+	 * caller's working directory.
+	 */
+	ret = origin_resolve(bprm, sc, isz);
+	if (ret < 0) {
+		goto out_del;
+	}
+
+	/* Run the binary itself with the resolved loader in place. */
+	ret = bpf_binprm_set_flags(bprm, BPF_BINPRM_LOADER);
+	if (ret) {
+		goto out_del;
+	}
+	ret = bpf_binprm_set_interp(bprm, sc->path, sizeof(sc->path));
+
+out_del:
+	bpf_map_delete_elem(&scratch_map, &id);
+out:
+	bpf_dynptr_file_discard(&dp);
+	return ret;
+}
+
+SEC(".struct_ops.link")
+struct binfmt_misc_ops elf_origin = {
+	.match = (void *)elf_origin_match,
+	.load = (void *)elf_origin_load,
+	.name = "elf_origin",
+};
diff --git a/pkgs/os-specific/linux/binfmt-origin/src/origin.h b/pkgs/os-specific/linux/binfmt-origin/src/origin.h
new file mode 100644
index 000000000000..91bdb42b218f
--- /dev/null
+++ b/pkgs/os-specific/linux/binfmt-origin/src/origin.h
@@ -0,0 +1,138 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+/*
+ * Shared pieces of the elf_origin and script_origin binfmt_misc_ops
+ * handlers: the kfunc declarations, the per-exec scratch map and the
+ * "$ORIGIN/..." to absolute path resolution.
+ *
+ * Both handlers resolve "$ORIGIN" to the directory that holds the file
+ * being executed, as reported by d_path() on bprm->file. Symlinks are
+ * therefore already resolved, matching the way ld.so expands $ORIGIN.
+ */
+#ifndef BINFMT_ORIGIN_H
+#define BINFMT_ORIGIN_H
+
+#include "vmlinux.h"
+#include <bpf/bpf_helpers.h>
+#include <bpf/bpf_tracing.h>
+
+#define PATH_MAX		4096
+#define BINPRM_BUF_SIZE		256
+
+#define ORIGIN			"$ORIGIN"
+#define ORIGIN_LEN		(sizeof(ORIGIN) - 1)
+/* "$ORIGIN/" plus at least one character and the NUL. */
+#define ORIGIN_MIN_SIZE		(ORIGIN_LEN + 3)
+
+#define ENOENT			2
+#define ENOEXEC			8
+#define ENAMETOOLONG		36
+
+/* The most program headers either handler walks before giving up. */
+#define MAX_PHDRS		64
+
+/* Upper bound on concurrent execs going through one handler. */
+#define MAX_INFLIGHT_EXECS	512
+
+extern int bpf_dynptr_from_file(struct file *file, __u32 flags,
+				struct bpf_dynptr *ptr__uninit) __ksym;
+extern int bpf_dynptr_file_discard(struct bpf_dynptr *dynptr) __ksym;
+extern int bpf_path_d_path(const struct path *path, char *buf,
+			   size_t buf__sz) __ksym;
+extern int bpf_binprm_set_interp(struct linux_binprm *bprm, const char *path,
+				 size_t path__sz) __ksym;
+extern int bpf_binprm_set_interp_arg(struct linux_binprm *bprm,
+				     const char *arg, size_t arg__sz) __ksym;
+extern int bpf_binprm_set_flags(struct linux_binprm *bprm,
+				enum bpf_binprm_flags flags) __ksym;
+
+/*
+ * Per-exec working memory. The buffers are far larger than the 512 byte
+ * bpf stack, so they live in a hash map value keyed by pid_tgid: execs run
+ * concurrently and both programs can sleep.
+ */
+struct scratch {
+	char line[BINPRM_BUF_SIZE];	/* copy of bprm->buf (script handler) */
+	char interp[PATH_MAX];		/* "$ORIGIN/..." as found in the file */
+	char arg[BINPRM_BUF_SIZE];	/* optional shebang argument */
+	char path[PATH_MAX];		/* d_path of the file, then the result */
+};
+
+struct {
+	__uint(type, BPF_MAP_TYPE_HASH);
+	__uint(max_entries, MAX_INFLIGHT_EXECS);
+	__type(key, __u64);
+	__type(value, struct scratch);
+} scratch_map SEC(".maps");
+
+static const struct scratch zero_scratch;
+
+/* Claim a zeroed scratch slot for the current task, or NULL. */
+static __always_inline struct scratch *scratch_get(__u64 id)
+{
+	if (bpf_map_update_elem(&scratch_map, &id, &zero_scratch, BPF_ANY)) {
+		return NULL;
+	}
+
+	return bpf_map_lookup_elem(&scratch_map, &id);
+}
+
+/* Does @s (at least ORIGIN_LEN + 1 bytes) start with "$ORIGIN/"? */
+static __always_inline bool has_origin_prefix(const char *s)
+{
+	return s[0] == '$' && s[1] == 'O' && s[2] == 'R' && s[3] == 'I' &&
+	       s[4] == 'G' && s[5] == 'I' && s[6] == 'N' && s[7] == '/';
+}
+
+/*
+ * Resolve sc->interp, which holds "$ORIGIN/<suffix>" and is NUL-terminated
+ * at @isz - 1, against the directory of the file being executed. The
+ * absolute result is left NUL-terminated in sc->path.
+ *
+ * Return: the size of the result including its NUL, or a negative errno.
+ */
+static __always_inline int origin_resolve(struct linux_binprm *bprm,
+					  struct scratch *sc, __u32 isz)
+{
+	__u32 slash = 0, sfx, rsz;
+	int len, i;
+
+	/* Fetch the absolute path of the file being executed. */
+	len = bpf_path_d_path(&bprm->file->f_path, sc->path, sizeof(sc->path));
+	if (len <= 0 || len > sizeof(sc->path)) {
+		return -ENOENT;
+	}
+
+	/* Unreachable or unlinked ("... (deleted)") files cannot resolve. */
+	if (sc->path[0] != '/') {
+		return -ENOENT;
+	}
+
+	/* $ORIGIN is everything before the last '/' of that path. */
+	bpf_for(i, 1, len - 1) {
+		if (i >= sizeof(sc->path)) {
+			break;
+		}
+		if (sc->path[i] == '/') {
+			slash = i;
+		}
+	}
+
+	/* Splice the suffix (leading '/' and NUL included) onto the dir. */
+	sfx = isz - ORIGIN_LEN;
+	rsz = slash + sfx;
+	if (rsz > sizeof(sc->path)) {
+		return -ENAMETOOLONG;
+	}
+	bpf_for(i, 0, sfx) {
+		__u32 s = ORIGIN_LEN + i, d = slash + i;
+
+		if (s >= sizeof(sc->interp) || d >= sizeof(sc->path)) {
+			break;
+		}
+		sc->path[d] = sc->interp[s];
+	}
+
+	return rsz;
+}
+
+#endif /* BINFMT_ORIGIN_H */
diff --git a/pkgs/os-specific/linux/binfmt-origin/src/script_origin.bpf.c b/pkgs/os-specific/linux/binfmt-origin/src/script_origin.bpf.c
new file mode 100644
index 000000000000..85146965ce1a
--- /dev/null
+++ b/pkgs/os-specific/linux/binfmt-origin/src/script_origin.bpf.c
@@ -0,0 +1,335 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * script_origin.bpf.c - $ORIGIN-relative #! interpreters for binfmt_misc
+ *
+ * A binfmt_misc_ops handler for relocatable scripts. The interpreter of
+ * such a script is named relative to the directory holding the script,
+ * in one of two places:
+ *
+ *  - Line 1 is "#!$ORIGIN/<path> [arg]". The script only runs with this
+ *    handler loaded.
+ *
+ *  - Line 1 is an ordinary absolute "#!" line and line 2 carries the
+ *    relocatable one, optionally behind a single comment-leader token:
+ *
+ *      #!/nix/store/...-bash-5.3/bin/bash -e
+ *      #!$ORIGIN/../../...-bash-5.3/bin/bash -e
+ *
+ *      #!/nix/store/...-lua-5.5/bin/lua
+ *      -- #!$ORIGIN/../../...-lua-5.5/bin/lua
+ *
+ *    Kernels without this handler run line 1 and every interpreter reads
+ *    line 2 as a comment, so the script stays backwards compatible. This
+ *    mirrors the second-line "#! nix-shell" convention.
+ *
+ * Both lines have to fit in the 256 bytes the kernel prefetches into
+ * bprm->buf; a script whose relocatable line is cut off there is declined
+ * and runs through binfmt_script as usual. As with binfmt_script, the
+ * interpreter ends at the first blank and the rest of the line, trimmed,
+ * is passed as a single argument.
+ */
+#include "origin.h"
+
+char _license[] SEC("license") = "GPL";
+
+/* Signals that a parse step found nothing; never a valid offset. */
+#define NOT_FOUND	BINPRM_BUF_SIZE
+
+static __always_inline bool is_blank(char c)
+{
+	return c == ' ' || c == '\t';
+}
+
+static __always_inline bool is_line_end(char c)
+{
+	return c == '\n' || c == '\0';
+}
+
+/*
+ * Copy bprm->buf into the scratch map value. bprm->buf can only be read at
+ * constant offsets, and the parser below indexes it with variables.
+ */
+static __always_inline void copy_header(struct linux_binprm *bprm,
+					struct scratch *sc)
+{
+	int i;
+
+#pragma clang loop unroll(full)
+	for (i = 0; i < BINPRM_BUF_SIZE; i++) {
+		sc->line[i] = bprm->buf[i];
+	}
+}
+
+/* Offset of the first non-blank character at or after @p. */
+static __always_inline __u32 skip_blanks(struct scratch *sc, __u32 p)
+{
+	int i;
+
+	bpf_for(i, 0, BINPRM_BUF_SIZE) {
+		__u32 s = p + i;
+
+		if (s >= BINPRM_BUF_SIZE) {
+			return NOT_FOUND;
+		}
+		if (!is_blank(sc->line[s])) {
+			return s;
+		}
+	}
+
+	return NOT_FOUND;
+}
+
+/* Offset of the first blank or line end at or after @p. */
+static __always_inline __u32 skip_token(struct scratch *sc, __u32 p)
+{
+	int i;
+
+	bpf_for(i, 0, BINPRM_BUF_SIZE) {
+		__u32 s = p + i;
+		char c;
+
+		if (s >= BINPRM_BUF_SIZE) {
+			return NOT_FOUND;
+		}
+		c = sc->line[s];
+		if (is_blank(c) || is_line_end(c)) {
+			return s;
+		}
+	}
+
+	return NOT_FOUND;
+}
+
+/* Offset just past the '\n' ending the line that contains @p. */
+static __always_inline __u32 next_line(struct scratch *sc, __u32 p)
+{
+	int i;
+
+	bpf_for(i, 0, BINPRM_BUF_SIZE) {
+		__u32 s = p + i;
+		char c;
+
+		if (s >= BINPRM_BUF_SIZE) {
+			return NOT_FOUND;
+		}
+		c = sc->line[s];
+		if (c == '\0') {
+			return NOT_FOUND;
+		}
+		if (c == '\n') {
+			return s + 1;
+		}
+	}
+
+	return NOT_FOUND;
+}
+
+/*
+ * If @p points at "#!", optionally followed by blanks, and then at
+ * "$ORIGIN/", return the offset of the '$'.
+ */
+static __always_inline __u32 origin_shebang_at(struct scratch *sc, __u32 p)
+{
+	if (p >= BINPRM_BUF_SIZE - 1) {
+		return NOT_FOUND;
+	}
+	if (sc->line[p] != '#' || sc->line[p + 1] != '!') {
+		return NOT_FOUND;
+	}
+
+	p = skip_blanks(sc, p + 2);
+	if (p > BINPRM_BUF_SIZE - ORIGIN_MIN_SIZE) {
+		return NOT_FOUND;
+	}
+	if (!has_origin_prefix(&sc->line[p])) {
+		return NOT_FOUND;
+	}
+
+	return p;
+}
+
+/* Offset of the relocatable interpreter in either supported form. */
+static __always_inline __u32 find_origin_interp(struct scratch *sc)
+{
+	__u32 p, line2;
+
+	/* Form 1: line 1 is "#!$ORIGIN/...". */
+	p = origin_shebang_at(sc, 0);
+	if (p != NOT_FOUND) {
+		return p;
+	}
+
+	/* Form 2 requires an ordinary "#!" on line 1 ... */
+	if (sc->line[0] != '#' || sc->line[1] != '!') {
+		return NOT_FOUND;
+	}
+	line2 = next_line(sc, 0);
+	if (line2 == NOT_FOUND) {
+		return NOT_FOUND;
+	}
+
+	/* ... and "#!$ORIGIN/..." on line 2, which is a '#' comment itself, */
+	line2 = skip_blanks(sc, line2);
+	p = origin_shebang_at(sc, line2);
+	if (p != NOT_FOUND) {
+		return p;
+	}
+
+	/* ... or the same behind one comment-leader token such as "--". */
+	p = skip_token(sc, line2);
+	if (p == NOT_FOUND) {
+		return NOT_FOUND;
+	}
+	p = skip_blanks(sc, p);
+
+	return origin_shebang_at(sc, p);
+}
+
+/*
+ * Parse the relocatable "#!" line into sc->interp and sc->arg.
+ *
+ * Return: the size of sc->interp including its NUL, or a negative errno.
+ */
+static __always_inline int parse_origin_shebang(struct scratch *sc)
+{
+	__u32 start, end = NOT_FOUND, ilen = 0, alen = 0, p;
+	int i;
+
+	start = find_origin_interp(sc);
+	if (start == NOT_FOUND) {
+		return -ENOEXEC;
+	}
+
+	/* The interpreter runs up to the first blank or line end. */
+	bpf_for(i, 0, BINPRM_BUF_SIZE) {
+		__u32 s = start + i;
+		char c;
+
+		if (s >= BINPRM_BUF_SIZE) {
+			return -ENOEXEC;
+		}
+		c = sc->line[s];
+		if (is_blank(c) || is_line_end(c)) {
+			end = s;
+			break;
+		}
+		sc->interp[i & (BINPRM_BUF_SIZE - 1)] = c;
+		ilen = i + 1;
+	}
+	if (end == NOT_FOUND || ilen < ORIGIN_MIN_SIZE - 1) {
+		return -ENOEXEC;
+	}
+
+	/* The rest of the line, minus leading blanks, is the argument. */
+	p = skip_blanks(sc, end);
+	if (p == NOT_FOUND) {
+		return -ENOEXEC;
+	}
+	bpf_for(i, 0, BINPRM_BUF_SIZE) {
+		__u32 s = p + i;
+		char c;
+
+		/* A line that runs off bprm->buf has been truncated. */
+		if (s >= BINPRM_BUF_SIZE) {
+			return -ENOEXEC;
+		}
+		c = sc->line[s];
+		if (is_line_end(c)) {
+			break;
+		}
+		sc->arg[i & (BINPRM_BUF_SIZE - 1)] = c;
+		alen = i + 1;
+	}
+
+	/* Trailing blanks are not part of the argument. */
+	bpf_for(i, 0, BINPRM_BUF_SIZE) {
+		if (alen == 0) {
+			break;
+		}
+		if (!is_blank(sc->arg[(alen - 1) & (BINPRM_BUF_SIZE - 1)])) {
+			break;
+		}
+		alen--;
+	}
+	sc->arg[alen & (BINPRM_BUF_SIZE - 1)] = '\0';
+
+	return ilen + 1;
+}
+
+/*
+ * Claim "#!" scripts carrying a relocatable interpreter line. Ordinary
+ * scripts are declined so binfmt_script handles them.
+ */
+SEC("struct_ops.s/match")
+bool BPF_PROG(script_origin_match, struct linux_binprm *bprm)
+{
+	__u64 id = bpf_get_current_pid_tgid();
+	struct scratch *sc;
+	bool ours;
+
+	/* Cheap reject straight from the prefetched header. */
+	if (bprm->buf[0] != '#' || bprm->buf[1] != '!') {
+		return false;
+	}
+
+	sc = scratch_get(id);
+	if (!sc) {
+		return false;
+	}
+	copy_header(bprm, sc);
+	ours = parse_origin_shebang(sc) > 0;
+	bpf_map_delete_elem(&scratch_map, &id);
+
+	return ours;
+}
+
+/*
+ * Resolve the relocatable interpreter against the script's directory and
+ * hand the script to it the same way binfmt_script would.
+ */
+SEC("struct_ops.s/load")
+int BPF_PROG(script_origin_load, struct linux_binprm *bprm)
+{
+	__u64 id = bpf_get_current_pid_tgid();
+	struct scratch *sc;
+	int ret, isz;
+
+	sc = scratch_get(id);
+	if (!sc) {
+		return -ENOEXEC;
+	}
+
+	/* Parse the header again; the match left nothing behind. */
+	copy_header(bprm, sc);
+	isz = parse_origin_shebang(sc);
+	if (isz < 0) {
+		ret = isz;
+		goto out;
+	}
+
+	/* From here on the script is ours and failures fail the exec. */
+	ret = origin_resolve(bprm, sc, isz);
+	if (ret < 0) {
+		goto out;
+	}
+	ret = bpf_binprm_set_interp(bprm, sc->path, sizeof(sc->path));
+	if (ret) {
+		goto out;
+	}
+
+	/* Pass the optional "#!" argument ahead of the script path. */
+	if (sc->arg[0] != '\0') {
+		ret = bpf_binprm_set_interp_arg(bprm, sc->arg, sizeof(sc->arg));
+	}
+
+out:
+	bpf_map_delete_elem(&scratch_map, &id);
+	return ret;
+}
+
+SEC(".struct_ops.link")
+struct binfmt_misc_ops script_origin = {
+	.match = (void *)script_origin_match,
+	.load = (void *)script_origin_load,
+	.name = "script_origin",
+};
diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index a9a8f547c23e..d776fb83b607 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -276,6 +276,13 @@ in
         # unreleased changes to the module build process.
         bcachefs = callPackage pkgs.bcachefs-tools.kernelModule { };
 
+        # bpf-backed binfmt_misc handlers ('B' entries) arrived in 7.3.
+        binfmt-origin =
+          if lib.versionAtLeast kernel.version "7.3" then
+            callPackage ../os-specific/linux/binfmt-origin { }
+          else
+            null;
+
         ch9344 = callPackage ../os-specific/linux/ch9344 { };
 
         chipsec = callPackage ../by-name/ch/chipsec/package.nix {
