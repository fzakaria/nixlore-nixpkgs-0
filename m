From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] monero: systemd service sandboxing configuration
Date: Thu, 30 Jul 2026 07:01:25 +0000
Message-ID: <499861.r4816182250@nixpkgs.nixlore.dev>
In-Reply-To: <499861@nixpkgs.nixlore.dev>
References: <499861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499861#pullrequestreview-4816182250
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Sorry for the delay, this time I was busy myself.
Can you add a release note entry?
```
commit 5d8d89b82a121b0c41dafbeee8ea6f8d2e002d34
Author: rnhmjoj <rnhmjoj@inventati.org>
Date:   Thu Jul 30 08:46:24 2026 +0200

    nixos/release-notes: mention monero hardening

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 450f2e754acd..9910e167861a 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -162,6 +162,8 @@
     and the default changed to a UNIX domain socket.
   - A cookie-cutter nginx vhost can be enabled at [](#opt-services.netbox.nginx.enable).
 
+- The [monero](#opt-services.monero.enable) systemd service has been security hardened.
+
 - `security.run0.enableSudoAlias` now uses the `run0-sudo-shim` instead of a shell-script to improve compatibility.
 
 - With `system.etc.overlay.mutable = false`, NixOS now ships an empty `/etc/machine-id` in the image. Previously the file was absent and systemd logged `System cannot boot: Missing /etc/machine-id and /etc/ is read-only` while `ConditionFirstBoot` fired on every boot. With this change, systemd now overlays a transient ID from `/run/machine-id` for the session, and `systemd-machine-id-commit.service` has `ConditionFirstBoot` so it writes the machine-id through to a persistent backing file when one is bind-mounted over `/etc/machine-id`. To persist the machine-id across reboots, bind-mount a writable file containing `uninitialized` over `/etc/machine-id` from the initrd, or set `systemd.machine_id=` on the kernel command line (use `systemd.machine_id=firmware` to derive a stable ID on hardware that supports it).
```
(I actually can't push to your branch, for some reason)

Reviewed-by: rnhmjoj <rnhmjoj@users.noreply.github.com>
