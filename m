From: "nikstur" <nikstur@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/14] systemd: drop 0017-meson-Don-t-link-ssh-dropins.patch
Date: Sun, 08 Feb 2026 22:21:02 +0000
Message-ID: <488508.patch.6e92ac9c5860@nixpkgs.nixlore.dev>
In-Reply-To: <488508@nixpkgs.nixlore.dev>
References: <488508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488508/commits/6e92ac9c5860dcd48a93add5bdabe3d6d840d691
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../0017-meson-Don-t-link-ssh-dropins.patch   | 29 -------------------
 pkgs/os-specific/linux/systemd/default.nix    |  5 ----
 2 files changed, 34 deletions(-)
 delete mode 100644 pkgs/os-specific/linux/systemd/0017-meson-Don-t-link-ssh-dropins.patch

diff --git a/pkgs/os-specific/linux/systemd/0017-meson-Don-t-link-ssh-dropins.patch b/pkgs/os-specific/linux/systemd/0017-meson-Don-t-link-ssh-dropins.patch
deleted file mode 100644
index ffc324be19df..000000000000
--- a/pkgs/os-specific/linux/systemd/0017-meson-Don-t-link-ssh-dropins.patch
+++ /dev/null
@@ -1,29 +0,0 @@
-From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
-From: Marie Ramlow <me@nycode.dev>
-Date: Sun, 24 Nov 2024 20:04:35 +0100
-Subject: [PATCH] meson: Don't link ssh dropins
-
----
- meson.build | 4 ++--
- 1 file changed, 2 insertions(+), 2 deletions(-)
-
-diff --git a/meson.build b/meson.build
-index 3672005d75..406be24b45 100644
---- a/meson.build
-+++ b/meson.build
-@@ -210,13 +210,13 @@ sshconfdir = get_option('sshconfdir')
- if sshconfdir == ''
-         sshconfdir = sysconfdir / 'ssh/ssh_config.d'
- endif
--conf.set10('LINK_SSH_PROXY_DROPIN', sshconfdir != 'no' and not sshconfdir.startswith('/usr/'))
-+conf.set10('LINK_SSH_PROXY_DROPIN', 0)
- 
- sshdconfdir = get_option('sshdconfdir')
- if sshdconfdir == ''
-         sshdconfdir = sysconfdir / 'ssh/sshd_config.d'
- endif
--conf.set10('LINK_SSHD_USERDB_DROPIN', sshdconfdir != 'no' and not sshdconfdir.startswith('/usr/'))
-+conf.set10('LINK_SSHD_USERDB_DROPIN', 0)
- 
- sshdprivsepdir = get_option('sshdprivsepdir')
- conf.set10('CREATE_SSHDPRIVSEPDIR', sshdprivsepdir != 'no' and not sshdprivsepdir.startswith('/usr/'))
diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
index 7301f50e86c9..4fa721d41b3f 100644
--- a/pkgs/os-specific/linux/systemd/default.nix
+++ b/pkgs/os-specific/linux/systemd/default.nix
@@ -242,11 +242,6 @@ stdenv.mkDerivation (finalAttrs: {
     ./0009-add-rootprefix-to-lookup-dir-paths.patch
     ./0012-path-util.h-add-placeholder-for-DEFAULT_PATH_NORMAL.patch
     ./0014-core-don-t-taint-on-unmerged-usr.patch
-
-    # systemd tries to link the systemd-ssh-proxy ssh config snippet with tmpfiles
-    # if the install prefix is not /usr, but that does not work for us
-    # because we include the config snippet manually
-    ./0017-meson-Don-t-link-ssh-dropins.patch
   ]
   ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isGnu) [
     ./0018-timesyncd-disable-NSCD-when-DNSSEC-validation-is-dis.patch
