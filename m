From: "Etienne Robert" <etiennerobert33@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/resolvconf: don't restart nsncd on resolv.conf changes
Date: Mon, 14 Sep 2026 07:44:14 +0000
Message-ID: <563122.patch.bcc242291402@nixpkgs.nixlore.dev>
In-Reply-To: <563122@nixpkgs.nixlore.dev>
References: <563122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563122/commits/bcc242291402be3f4d3650d9045e847c317fe0ce
X-GitHub-Login: etrobert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The libc_restart hook exists to flush glibc nscd's hosts cache. nsncd, the
default since 23.05, proxies lookups to glibc without caching, and glibc
itself reloads resolv.conf when the file changes (since 2.26), so the
restart does nothing useful there.

It does fire once per interface on every activation, and with a few
interfaces (NetworkManager, tailscale, docker, vbox) that exceeds nscd's
StartLimitBurst and leaves it failed. nss-systemd is only reachable via
nscd, so DynamicUser services that start afterwards cannot resolve their
own user until someone restarts nscd by hand.

Keep the hook for glibc nscd, whose cache holds lookup results and
needs the flush (see the revert in 09cbfea2ed).

Assisted-by: Claude Code (Claude Opus 5)
Co-Authored-By: Claude Opus 5 (1M context) <noreply@anthropic.com>
---
 nixos/modules/config/resolvconf.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/config/resolvconf.nix b/nixos/modules/config/resolvconf.nix
index 6b8a34f1a029..e0663024d7d1 100644
--- a/nixos/modules/config/resolvconf.nix
+++ b/nixos/modules/config/resolvconf.nix
@@ -21,9 +21,9 @@ let
     # variable with the same name exported by dhcpcd.
     interface_order='lo lo[0-9]*'
   ''
-  + lib.optionalString config.services.nscd.enable ''
+  + lib.optionalString (config.services.nscd.enable && !config.services.nscd.enableNsncd) ''
     # Invalidate the nscd cache whenever resolv.conf is
-    # regenerated.
+    # regenerated. nsncd does not cache, so it needs no restart.
     libc_restart='/run/current-system/systemd/bin/systemctl try-restart --no-block nscd.service 2> /dev/null'
   ''
   + lib.optionalString (lib.length resolvconfOptions > 0) ''
