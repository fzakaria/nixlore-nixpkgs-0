From: =?utf-8?q?Dawid_Ci=C4=99=C5=BCarkiewicz?= <dpc@dpc.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flatpak: run Fish profile integration only in login shells
Date: Sat, 18 Jul 2026 05:49:53 +0000
Message-ID: <543129.patch.f5f349025ad8@nixpkgs.nixlore.dev>
In-Reply-To: <543129@nixpkgs.nixlore.dev>
References: <543129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543129/commits/f5f349025ad8455f2124488177e08f77877d1b30
X-GitHub-Login: dpc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Summary

Restrict Flatpak's Fish profile integration to login shells. This prevents non-login and non-interactive Fish processes from unnecessarily invoking `flatpak --installations` while preserving initialization for environments inherited from login shells.

### Details

Flatpak ships `profile/flatpak.fish` in its source tarball rather than nixpkgs, so add and apply a downstream patch. The patch documents that Fish sources vendor configuration for every process and guards the integration with `status is-login`; because the script only adjusts `XDG_DATA_DIRS`, descendant shells inherit the initialized value.
---
 pkgs/by-name/fl/flatpak/fish-login-shell.patch | 13 +++++++++++++
 pkgs/by-name/fl/flatpak/package.nix            |  6 ++++++
 2 files changed, 19 insertions(+)
 create mode 100644 pkgs/by-name/fl/flatpak/fish-login-shell.patch

diff --git a/pkgs/by-name/fl/flatpak/fish-login-shell.patch b/pkgs/by-name/fl/flatpak/fish-login-shell.patch
new file mode 100644
index 000000000000..3961f30ec3a4
--- /dev/null
+++ b/pkgs/by-name/fl/flatpak/fish-login-shell.patch
@@ -0,0 +1,13 @@
+diff --git a/profile/flatpak.fish b/profile/flatpak.fish
+index ee15074b..9277bfc2 100644
+--- a/profile/flatpak.fish
++++ b/profile/flatpak.fish
+@@ -1,4 +1,7 @@
+-if type -q flatpak
++# Fish sources vendor configuration for every shell, including `fish -c`.
++# Descendants inherit XDG_DATA_DIRS, so only initialize it in a login shell
++# instead of invoking `flatpak --installations` for every Fish process.
++if status is-login; and type -q flatpak
+     # Fast-path: skip spawning `flatpak --installations` when the canonical
+     # user installation's exports/share is already present in $XDG_DATA_DIRS.
+     set -x --path XDG_DATA_DIRS $XDG_DATA_DIRS
diff --git a/pkgs/by-name/fl/flatpak/package.nix b/pkgs/by-name/fl/flatpak/package.nix
index 54f07a4a6c8b..8935efb9a8b2 100644
--- a/pkgs/by-name/fl/flatpak/package.nix
+++ b/pkgs/by-name/fl/flatpak/package.nix
@@ -115,6 +115,12 @@ stdenv.mkDerivation (finalAttrs: {
     # https://github.com/NixOS/nixpkgs/issues/53441
     ./unset-env-vars.patch
 
+    # Flatpak installs flatpak.fish as vendor configuration, which Fish sources
+    # for every shell, including non-interactive `fish -c` processes. Restrict
+    # the integration to login shells: it only changes XDG_DATA_DIRS, which
+    # descendant shells inherit, and avoids repeatedly running Flatpak.
+    ./fish-login-shell.patch
+
     # The icon validator needs to access the gdk-pixbuf loaders in the Nix store
     # and cannot bind FHS paths since those are not available on NixOS.
     finalAttrs.passthru.icon-validator-patch
