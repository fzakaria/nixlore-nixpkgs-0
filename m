From: "Sakurai Momoka" <sakumomo@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/tetrd: document 26.11 breaking changes
Date: Sat, 25 Jul 2026 18:03:27 +0000
Message-ID: <545701.patch.3c59f046803b@nixpkgs.nixlore.dev>
In-Reply-To: <545701@nixpkgs.nixlore.dev>
References: <545701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545701/commits/3c59f046803b50e1a14a2b58163282b8a4634054
X-GitHub-Login: sakuumomo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that services.tetrd no longer hijacks host resolv.conf, publishes
DNS only via optional resolvconf, and requires the module for GUI/USB.

Assisted-by: Grok 4.5 (xAI)
---
 nixos/doc/manual/release-notes/rl-2611.section.md | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 450f2e754acd..a84be3fa00c6 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -117,6 +117,8 @@
   and [containers-registries.conf(5)](https://github.com/containers/image/blob/main/docs/containers-registries.conf.5.md)
   to migrate to the new configuration format.
 
+- [`services.tetrd`](#opt-services.tetrd.enable) no longer forces `networking.resolvconf.enable = false` or takes over host `/etc/resolv.conf`. Phone DNS is written to a private file under `/run/tetrd-dns/` and is published into resolvconf only when resolvconf is already enabled. The GUI needs this module (socket linker under `/run/wrappers` and USB rules via the `tetrd-usb` group + udev `uaccess`); prefer it over the app’s “run at startup” toggle, which does not work with the service’s DynamicUser. USB device nodes are restricted with a cgroup allow-list (`char-usb_device` and `/dev/net/tun`).
+
 - When Avahi's mDNS resolver is enabled (`services.avahi.nssmdns4` or `services.avahi.nssmdns6`), only the minimal mDNS resolver is enabled by default to avoid adding a 5 second delay to every failed reverse hostname lookup (e.g., delaying ping by 5 seconds). The "full" mDNS resolver now remains disabled unless `services.avahi.nssmdnsFull` is also enabled. Users who have customized [`/etc/mdns.allow`](https://github.com/avahi/nss-mdns/tree/master#etcmdnsallow) to allow mDNS domains not ending `.local` must enable `services.avahi.nssmdnsFull` to continue to resolve such domains.
 
 - String values passed to `services.phpfpm.settings`, `services.phpfpm.pools.<name>.phpEnv`, and `services.phpfpm.pools.<name>.settings` are now properly quoted and escaped, except for the `${}` syntax that is left as-is. If you are manually escaping these values, please adjust accordingly.
