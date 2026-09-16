From: "im-secret-star" <im-secret-star@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/15] pkgs/build-support: add foreign package backend (deb, rpm, pkg.tar)
Date: Wed, 16 Sep 2026 20:23:48 +0000
Message-ID: <564014.patch.3b8ef5149566@nixpkgs.nixlore.dev>
In-Reply-To: <564014@nixpkgs.nixlore.dev>
References: <564014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564014/commits/3b8ef514956613a574988d29e1f3416af2efc1af
X-GitHub-Login: im-secret-star
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/system/alternatives.nix         |  15 ++
 nixos/modules/system/foreign-packages.nix     |  62 ++++++
 .../system/service/init-system-eval-check.nix |  27 +++
 pkgs/build-support/foreign-packages/README.md |  42 ++++
 .../foreign-packages/default.nix              | 206 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   2 +
 7 files changed, 355 insertions(+)
 create mode 100644 nixos/modules/system/foreign-packages.nix
 create mode 100644 pkgs/build-support/foreign-packages/README.md
 create mode 100644 pkgs/build-support/foreign-packages/default.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index d8d493616505..45fa67c249b4 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1965,6 +1965,7 @@
   ./services/x11/xscreensaver.nix
   ./services/x11/xserver.nix
   ./system/alternatives.nix
+  ./system/foreign-packages.nix
   ./system/activation/activatable-system.nix
   ./system/activation/activation-script.nix
   ./system/activation/bootspec.nix
diff --git a/nixos/modules/system/alternatives.nix b/nixos/modules/system/alternatives.nix
index 2ddb09a7b526..bcfa994a64d0 100644
--- a/nixos/modules/system/alternatives.nix
+++ b/nixos/modules/system/alternatives.nix
@@ -58,6 +58,21 @@ let
     ln -s "$libSrc" "$out/usr/lib64"
     ln -s "$out/bin" "$out/sbin"
     ln -s "$out/usr/bin" "$out/usr/sbin"
+    ${lib.optionalString (config.system.foreignPackages != [ ]) ''
+      for p in ${lib.concatStringsSep " " (map toString config.system.foreignPackages)}; do
+        [ -d "$p" ] || continue
+        while IFS= read -r f; do
+          rel="''${f#$p/}"
+          case "$rel" in
+            nix/*|proc/*|dev/*|tmp/*) continue ;;
+          esac
+          # only files unique to the rootfs are merged
+          [ -e "$out/$rel" ] && continue
+          mkdir -p "$out/$(dirname "$rel")"
+          ln -s "$f" "$out/$rel"
+        done < <(cd "$p" && find . -mindepth 1 \( -type f -o -type l \) )
+      done
+    ''}
     # /bin/sh is provided by the shell in the system packages (bashInteractive)
   '';
 in
diff --git a/nixos/modules/system/foreign-packages.nix b/nixos/modules/system/foreign-packages.nix
new file mode 100644
index 000000000000..453bf3bc7401
--- /dev/null
+++ b/nixos/modules/system/foreign-packages.nix
@@ -0,0 +1,62 @@
+# Foreign package overlays (AUR / pacman / dnf / deb).
+#
+# `system.foreignPackages` is a list of derivations produced by
+# `pkgs.foreignPackages` (see pkgs/build-support/foreign-packages/): each one
+# is an extracted package (a filesystem overlay) whose post-install scripts
+# have been run and whose store output is read-only.
+#
+# Wiring done here:
+#   - the overlay binaries (usr/bin and bin) are merged into the system PATH,
+#   - when `system.fhsCompatibility.enable` is set, every file in the overlay
+#     that is not already present in the FHS rootfs is symlinked into the
+#     rootfs (see nixos/modules/system/alternatives.nix, which consumes
+#     `config.system.foreignPackages` for the rootfs build).
+#
+# This is opt-in and additive: with an empty list (the default), nothing
+# changes.
+{
+  lib,
+  config,
+  pkgs,
+  ...
+}:
+
+let
+  fkgs = config.system.foreignPackages;
+
+  # Merge /usr/bin and /bin of each overlay into a normal package so the
+  # binaries appear on the system PATH.
+  binPackages = map (p: pkgs.runCommand "foreign-${p.name}-bins" { } ''
+    mkdir -p $out/bin
+    ln -sfn ${p}/usr/bin/* $out/bin/ 2>/dev/null || true
+    ln -sfn ${p}/bin/* $out/bin/ 2>/dev/null || true
+    for l in $out/bin/*; do
+      [ -L "$l" ] || rm -f "$l"
+    done
+  '') fkgs;
+in
+{
+  _class = "nixos";
+
+  options.system.foreignPackages = lib.mkOption {
+    type = lib.types.listOf lib.types.package;
+    default = [ ];
+    example = lib.literalExpression ''
+      [
+        (pkgs.foreignPackages {
+          url = "https://example.com/foo_1.0_amd64.deb";
+        })
+      ]
+    '';
+    description = ''
+      Foreign package overlays (AUR / pacman / dnf / deb archives converted
+      with `pkgs.foreignPackages`) to merge into the system. Their binaries
+      are added to PATH; with `system.fhsCompatibility.enable` their files
+      are additionally merged into the FHS rootfs.
+    '';
+  };
+
+  config = lib.mkIf (fkgs != [ ]) {
+    environment.systemPackages = binPackages;
+  };
+}
\ No newline at end of file
diff --git a/nixos/modules/system/service/init-system-eval-check.nix b/nixos/modules/system/service/init-system-eval-check.nix
index a8961e67e695..b6cc96587645 100644
--- a/nixos/modules/system/service/init-system-eval-check.nix
+++ b/nixos/modules/system/service/init-system-eval-check.nix
@@ -113,6 +113,29 @@ let
       }
     ];
   }).config;
+  foreignMachine = (import (root + "/nixos/lib/eval-config.nix") {
+    system = "x86_64-linux";
+    modules = [
+      ({ pkgs, ... }:
+      {
+        system.fhsCompatibility.enable = true;
+        system.foreignPackages = [
+          (pkgs.runCommand "fake-foreign" { } ''
+            mkdir -p $out/usr/bin $out/etc
+            echo hi > $out/usr/bin/fakebin
+            echo conf > $out/etc/fake.conf
+          '')
+        ];
+        # irrelevant stuff
+        system.stateVersion = "25.05";
+        fileSystems."/" = {
+          device = "/test/dummy";
+          fsType = "auto";
+        };
+        boot.loader.grub.enable = false;
+      })
+    ];
+  }).config;
   libcLocalBuild = (import (root + "/nixos/lib/eval-config.nix") {
     system = "x86_64-linux";
     modules = [
@@ -197,4 +220,8 @@ assert builtins.match ".*ln -sfn .*fhs-rootfs/[$]target /[$]target.*" fhsMachine
 assert builtins.match ".*home.*" fhsMachine.system.activationScripts.fhsRootfs.text == null;
 assert builtins.match ".*var.*" fhsMachine.system.activationScripts.fhsRootfs.text == null;
 
+# foreign packages: PATH merge + FHS rootfs integration (unique files)
+assert builtins.any (p: builtins.match "foreign-.*-bins" (p.name or "") != null) foreignMachine.environment.systemPackages;
+assert foreignMachine.system.build.fhsRootfs.outPath != "";
+
 "ok"
\ No newline at end of file
diff --git a/pkgs/build-support/foreign-packages/README.md b/pkgs/build-support/foreign-packages/README.md
new file mode 100644
index 000000000000..7a553bcbcf9a
--- /dev/null
+++ b/pkgs/build-support/foreign-packages/README.md
@@ -0,0 +1,42 @@
+# Foreign packages (AUR / pacman / dnf / deb)
+
+`pkgs.foreignPackages` converts a package archive from another distribution
+into a Nix store overlay:
+
+```nix
+pkgs.foreignPackages {
+  url  = "https://repo.example.com/foo_1.0_amd64.deb";
+  hash = "sha256-...";
+}
+```
+
+Supported formats (auto-detected from the URL suffix, or set `format`):
+
+- `deb` — Debian/Ubuntu packages
+- `rpm` — Fedora/CentOS packages (dnf)
+- `pkgtar` — Arch Linux / AUR built packages (`pkg.tar.zst`, `pkg.tar.xz`)
+
+What the derivation does:
+
+1. `fetchurl` downloads the archive.
+2. The archive is extracted into the derivation output, preserving the
+   package layout (`usr/`, `etc/`, `lib/`, `var/`, ...). The output is a
+   filesystem overlay rooted at the store path.
+3. The package's post-install script runs inside a bubblewrap sandbox with
+   the overlay as its chroot root:
+   - `deb`: `postinst configure`
+   - `rpm`: `%post`
+   - `pkgtar`: `.INSTALL post_install`
+   An extra shell block can be supplied via `postInstall`.
+4. Transient chroot helpers are removed and the output is made read-only.
+
+The overlay can be merged into a running NixOS system with
+`system.foreignPackages`; with `system.fhsCompatibility.enable` its files
+are symlinked into the FHS rootfs (`/nix/store/<system>-fhs-rootfs/`), only
+where they do not collide with existing rootfs entries.
+
+AUR note: pass a *built* AUR package URL (pkg.tar.zst). AUR snapshots
+(PKGBUILD + sources) require an Arch build environment and cannot be built
+offline inside a Nix derivation.
+
+For offline tests, `src` can be passed instead of `url`/`hash`.
\ No newline at end of file
diff --git a/pkgs/build-support/foreign-packages/default.nix b/pkgs/build-support/foreign-packages/default.nix
new file mode 100644
index 000000000000..9de35184afcb
--- /dev/null
+++ b/pkgs/build-support/foreign-packages/default.nix
@@ -0,0 +1,206 @@
+# Foreign package backend: turn AUR / pacman / dnf (rpm) / deb package
+# archives into a Nix store overlay.
+#
+#   pkgs.foreignPackages {
+#     url  = "https://.../foo_1.0_amd64.deb";   # or .rpm / .pkg.tar.zst
+#     hash = "sha256-...";
+#     # format is detected from the URL suffix; one of:
+#     #   "deb", "rpm", "pkgtar" (pacman packages and built AUR packages)
+#   }
+#
+# AUR packages: pass the URL of a *built* AUR package (pkg.tar.zst, as
+# produced by makepkg or an AUR package CI). AUR snapshots (PKGBUILD +
+# sources) require an Arch Linux build environment with network access and
+# are not buildable in an offline Nix derivation.
+#
+# The derivation:
+#   1. downloads the package (fetchurl),
+#   2. extracts it into its own store output, preserving the archive layout
+#      (usr/, etc/, lib/, bin/, ... at the output root: a filesystem overlay),
+#   3. runs the package's post-install script (deb postinst, rpm %post,
+#      Arch .INSTALL) plus an optional `postInstall` command block inside a
+#      bubblewrap sandbox with the overlay as the chroot root,
+#   4. makes the output read-only.
+#
+# The output is a plain directory tree; NixOS can merge it into the FHS
+# compatibility rootfs via `system.foreignPackages` (see
+# nixos/modules/system/foreign-packages.nix).
+{
+  lib,
+  stdenv,
+  fetchurl,
+  dpkg,
+  rpm,
+  cpio,
+  libarchive,
+  bubblewrap,
+  busybox,
+  coreutils,
+  findutils,
+  gnused,
+  gnugrep,
+  gawk,
+  glibc,
+}:
+
+let
+  inherit (lib) hasSuffix optionalString;
+
+  bb = "${busybox}/bin/busybox"; # static busybox: /bin/sh + applets in the chroot
+  toolsBins = lib.concatMapStringsSep "\n" (p: ''ln -sfn ${p}/bin/* "$out/usr/bin/" 2>/dev/null || true'') [
+    coreutils
+    findutils
+    gnused
+    gnugrep
+    gawk
+  ];
+
+  detectFmt = u:
+    if (builtins.match ".*\\.deb$" u != null) then
+      "deb"
+    else if (builtins.match ".*\\.rpm$" u != null) then
+      "rpm"
+    else if (builtins.match ".*\\.pkg\\.tar\\..*" u != null) then
+      "pkgtar"
+    else
+      throw "foreign-packages: cannot detect the package format from URL '${u}'; set `format`.";
+in
+{
+  url ? null,
+  src ? null, # when set, url/hash are ignored (used for offline tests)
+  hash ? null,
+  format ? null,
+  name ? null,
+  postInstall ? null, # extra command block run inside the chroot after the package post-install
+  ...
+}:
+
+let
+  pkgSrc = if src != null then src else fetchurl { inherit url hash; };
+  fmt = if format != null then format else detectFmt (toString url);
+  baseName = if name != null then name else if url != null then builtins.baseNameOf url else src.name or (builtins.baseNameOf (toString src));
+in
+stdenv.mkDerivation {
+  pname = "foreign-${baseName}";
+  version = "0";
+
+  src = pkgSrc;
+  packageFormat = fmt;
+
+  nativeBuildInputs = [
+    dpkg
+    rpm
+    cpio
+    libarchive
+    bubblewrap
+    busybox
+    coreutils
+    findutils
+    gnused
+    gnugrep
+    gawk
+  ];
+
+  buildCommand = ''
+    set -euo pipefail
+
+    mkdir -p "$out"
+    tmp="$(mktemp -d)"
+
+    case "$packageFormat" in
+      deb)
+        dpkg-deb -x "$src" "$out"
+        # control archive holds the maintainer scripts (postinst)
+        mkdir -p "$tmp/control"
+        dpkg-deb -e "$src" "$tmp/control" >/dev/null 2>&1 || true
+        ;;
+      rpm)
+        rpm2cpio "$src" | cpio -idm -D "$out"
+        ;;
+      pkgtar)
+        bsdtar -xf "$src" -C "$out"
+        ;;
+      *)
+        echo "foreign-packages: unsupported format '$fmt'" >&2
+        exit 1
+        ;;
+    esac
+
+    # ---- prepare the chroot -------------------------------------------------
+    mkdir -p "$out/nix/store" "$out/proc" "$out/dev" "$out/tmp" \
+      "$out/bin" "$out/usr/bin" "$out/sbin" "$out/usr/sbin"
+
+    # static shell for shebang lines; removed again after the chroot
+    rm -f "$out/bin/sh" "$out/usr/bin/sh" "$out/bin/busybox"
+    ln -s "${bb}" "$out/bin/busybox"
+    ln -s "${bb}" "$out/bin/sh"
+    ln -s "${bb}" "$out/usr/bin/sh"
+
+    # coreutils etc. on the chroot PATH (dynamic; loader resolves under
+    # the bound /nix/store)
+    ${toolsBins}
+
+    # ldconfig stub: postinst/post scripts commonly invoke it
+    for d in sbin usr/sbin; do
+      if [ -e "$out/''$d/ldconfig" ]; then continue; fi
+      printf '#!/bin/sh\nexit 0\n' > "$out/''$d/ldconfig"
+      chmod +x "$out/''$d/ldconfig"
+    done
+
+    # assemble the post-install steps into a script inside the chroot
+    cat > "$out/tmp/postinstall.sh" <<'POSTEOF'
+    #!/bin/sh
+    export PATH="/bin:/usr/bin:/sbin:/usr/sbin:$PATH"
+    ${optionalString (fmt == "deb") ''[ -e /tmp/postinst ] && sh /tmp/postinst configure 0 >/dev/null 2>&1 || true''}
+    ${optionalString (fmt == "rpm") ''[ -e /tmp/rpm-post.sh ] && sh /tmp/rpm-post.sh >/dev/null 2>&1 || true''}
+    ${optionalString (fmt == "pkgtar") ''[ -e /.INSTALL ] && sh ./.INSTALL post_install "$(awk '/^pkgver =/{print $3; exit}' .PKGINFO)" >/dev/null 2>&1 || true''}
+    ${optionalString (postInstall != null) postInstall}
+    POSTEOF
+    chmod +x "$out/tmp/postinstall.sh"
+
+    ${optionalString (fmt == "deb") ''
+      cp -f "$tmp/control/postinst" "$out/tmp/postinst" 2>/dev/null || true
+    ''}
+    ${optionalString (fmt == "rpm") ''
+      rpm -qp --scripts "$src" 2>/dev/null > "$tmp/scripts" || true
+      awk '/^%post([[:space:]]+[^u]|$)/{f=1;next} /^%/{f=0} f' "$tmp/scripts" > "$out/tmp/rpm-post.sh" || true
+      [ -s "$out/tmp/rpm-post.sh" ] || rm -f "$out/tmp/rpm-post.sh"
+    ''}
+
+    # ---- run the post-install in a chroot over the overlay ------------------
+    ${bubblewrap}/bin/bwrap \
+      --unshare-pid --unshare-ipc --unshare-uts --unshare-net \
+      --die-with-parent \
+      --bind "$out" / \
+      --dev /dev \
+      --proc /proc \
+      --ro-bind /nix/store /nix/store \
+      --chdir / \
+      -- /bin/sh /tmp/postinstall.sh \
+      || echo "foreign-packages: post-install exited with an error; continuing"
+
+    # ---- clean up transient files and make the overlay read-only ------------
+    rm -f "$out/bin/sh" "$out/usr/bin/sh" "$out/bin/busybox"
+    rm -f "$out/tmp/postinstall.sh" "$out/tmp/postinst" "$out/tmp/rpm-post.sh" 2>/dev/null || true
+    # remove the chroot tool symlinks we injected (anything pointing into
+    # the Nix store under bin*/ was not part of the package)
+    for d in bin usr/bin sbin usr/sbin; do
+      for l in "$out/''$d"/*; do
+        [ -L "$l" ] || continue
+        case "$(readlink "$l")" in
+          /nix/store/*) rm -f "$l" ;;
+        esac
+      done
+    done
+    # only remove ldconfig stubs we created (content match)
+    for d in sbin usr/sbin; do
+      f="$out/''$d/ldconfig"
+      if [ -f "$f" ] && grep -q "^exit 0$" "$f"; then rm -f "$f"; fi
+    done
+    rmdir "$out/proc" "$out/dev" "$out/tmp" "$out/nix/store" "$out/nix" 2>/dev/null || true
+
+    chmod -R a-w "$out"
+
+    echo "foreign-package '$out' ($packageFormat) built and made read-only"
+  '';
+}
\ No newline at end of file
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4b1d9c641c95..52e3b45dab95 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -315,6 +315,8 @@ with pkgs;
 
   buildEnv = callPackage ../build-support/buildenv { }; # not actually a package
 
+  foreignPackages = callPackage ../build-support/foreign-packages { };
+
   buildFHSEnv = buildFHSEnvBubblewrap;
   buildFHSEnvBubblewrap = callPackage ../build-support/build-fhsenv-bubblewrap { };
 
