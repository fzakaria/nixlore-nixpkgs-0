From: "Stefan Lendl" <1321542+stfl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/connman: create /run/connman so resolv.conf is not clobbered
Date: Tue, 28 Jul 2026 10:27:14 +0000
Message-ID: <546618.patch.6860d2b95ebf@nixpkgs.nixlore.dev>
In-Reply-To: <546618@nixpkgs.nixlore.dev>
References: <546618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546618/commits/6860d2b95ebf22f9029924b41989616557b6405d
X-GitHub-Login: stfl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add RuntimeDirectory = "connman" to systemd.services.connman so
/run/connman exists before connmand starts. Without it, connman falls
back to its documented behaviour for the ResolvConf option: writing
directly to /etc/resolv.conf when /var/run/connman does not exist.

On NixOS, /etc/resolv.conf is a symlink chain ending at
systemd-resolveds stub file. connman opens it for writing and follows
the symlink, overwriting the stub in place with its own DNS proxy
addresses (127.0.0.1 / ::1). If connman is not actively managing any
interface (e.g. a wired uplink handled by systemd-networkd), its proxy
has no upstream nameservers and answers SERVFAIL to every query,
breaking DNS resolution until systemd-resolved is restarted.

RuntimeDirectory is the systemd-native equivalent of the
"d /var/run/connman" line in the tmpfiles.d snippet that upstream
connman ships (tmpfiles.d/connman_resolvconf.conf) but that this
NixOS module never installs, since it defines its own unit rather than
using the one shipped by the package.

Assisted-by: Claude (Anthropic; Sonnet 5, model id claude-sonnet-5)
---
 nixos/modules/services/networking/connman.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/networking/connman.nix b/nixos/modules/services/networking/connman.nix
index 45168c643ee9..4837b1e2a352 100644
--- a/nixos/modules/services/networking/connman.nix
+++ b/nixos/modules/services/networking/connman.nix
@@ -124,6 +124,7 @@ in
         Type = "dbus";
         BusName = "net.connman";
         Restart = "on-failure";
+        RuntimeDirectory = "connman";
         ExecStart = toString (
           [
             "${cfg.package}/sbin/connmand"
