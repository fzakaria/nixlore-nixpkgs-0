From: "Eric Wolf" <robo-eric@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 052/100] fail2ban: 1.1.0 -> 1.1.1
Date: Wed, 02 Sep 2026 23:15:10 +0000
Message-ID: <559318.patch.6a5aaaf80596@nixpkgs.nixlore.dev>
In-Reply-To: <559318@nixpkgs.nixlore.dev>
References: <559318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559318/commits/6a5aaaf805967e7ce14c728214c0a3cc03ba0e4d
X-GitHub-Login: raducu427
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Changelog](https://github.com/fail2ban/fail2ban/blob/1.1.1/ChangeLog)

This removes the `distutils` dependency (unnecessary since fail2ban/fail2ban#3728 was merged)
and the postInstall step deleting `ExecStartPre` from the provided systemd service
(not required anymore since fail2ban/fail2ban#2537 was merged).
---
 .../manual/release-notes/rl-2611.section.md   |  2 ++
 pkgs/by-name/fa/fail2ban/package.nix          | 25 +++----------------
 2 files changed, 6 insertions(+), 21 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 339742d60705..97a2961d1870 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -166,6 +166,8 @@
 
 - `services.gitlab.registry` has been modified so that the GitLab container registry runs in the `gitlab-container-registry` system user. This behavior can be modified with the `services.gitlab.registry.user` option.
 
+- `fail2ban` has been updated to 1.1.1, which has a few breaking changes compared to 1.1.0 ([changelog](https://github.com/fail2ban/fail2ban/blob/1.1.1/ChangeLog))
+
 - `systemd.user.extraConfig` has been removed in favor of the structured [](#opt-systemd.user.settings.Manager) option. Use `systemd.user.settings.Manager` to set any `systemd-user.conf(5)` option directly. For example, replace `systemd.user.extraConfig = "DefaultTimeoutStartSec=60";` with `systemd.user.settings.Manager.DefaultTimeoutStartSec = 60;`.
 
 - `matrix-appservice-discord` was removed from nixpkgs along with its NixOS module (`services.matrix-appservice-discord`) as it is no longer actively maintained upstream. Use the actively-maintained puppeting bridge [`mautrix-discord`](#opt-services.mautrix-discord.enable) instead.
diff --git a/pkgs/by-name/fa/fail2ban/package.nix b/pkgs/by-name/fa/fail2ban/package.nix
index c2935f9a17dd..bbfe641c5581 100644
--- a/pkgs/by-name/fa/fail2ban/package.nix
+++ b/pkgs/by-name/fa/fail2ban/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   python3,
   installShellFiles,
   nixosTests,
@@ -10,7 +9,7 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "fail2ban";
-  version = "1.1.0";
+  version = "1.1.1";
   pyproject = true;
 
   __structuredAttrs = true;
@@ -20,7 +19,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     owner = "fail2ban";
     repo = "fail2ban";
     tag = finalAttrs.version;
-    hash = "sha256-0xPNhbu6/p/cbHOr5Y+PXbMbt5q/S13S5100ZZSdylE=";
+    hash = "sha256-6L8lSoFdf/KL1AQfN0lfGthEfeLlxodVsMI3LXCq+XY=";
   };
 
   outputs = [
@@ -44,8 +43,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
 
   dependencies =
     with python3.pkgs;
-    [ distutils ]
-    ++ lib.optionals stdenv.hostPlatform.isLinux [
+    lib.optionals stdenv.hostPlatform.isLinux [
       systemd-python
       pyinotify
     ];
@@ -59,19 +57,6 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
 
   doCheck = false;
 
-  patches = [
-    # Adjust sshd filter for OpenSSH 9.8 new daemon name - remove next release
-    (fetchpatch {
-      url = "https://github.com/fail2ban/fail2ban/commit/2fed408c05ac5206b490368d94599869bd6a056d.patch";
-      hash = "sha256-uyrCdcBm0QyA97IpHzuGfiQbSSvhGH6YaQluG5jVIiI=";
-    })
-    # filter.d/sshd.conf: ungroup (unneeded for _daemon) - remove next release
-    (fetchpatch {
-      url = "https://github.com/fail2ban/fail2ban/commit/50ff131a0fd8f54fdeb14b48353f842ee8ae8c1a.patch";
-      hash = "sha256-YGsUPfQRRDVqhBl7LogEfY0JqpLNkwPjihWIjfGdtnQ=";
-    })
-  ];
-
   preInstall = ''
     substituteInPlace setup.py --replace /usr/share/doc/ share/doc/
 
@@ -84,11 +69,9 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
       sitePackages = "$out/${python3.sitePackages}";
     in
     ''
-      install -m 644 -D -t "$out/lib/systemd/system" build/fail2ban.service
+      install -m 644 -D -t "$out/lib/systemd/system" build/fail2ban.service build/fail2ban.socket
       # Replace binary paths
       sed -i "s#build/bdist.*/wheel/fail2ban.*/scripts/#$out/bin/#g" $out/lib/systemd/system/fail2ban.service
-      # Delete creating the runtime directory, systemd does that
-      sed -i "/ExecStartPre/d" $out/lib/systemd/system/fail2ban.service
 
       # see https://github.com/NixOS/nixpkgs/issues/4968
       rm -r "${sitePackages}/etc"
