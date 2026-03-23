From: "Ada" <ada@6bit.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/locale: emit dbus signal on declarative timezone change
Date: Mon, 23 Mar 2026 19:15:14 +0000
Message-ID: <502775.patch.3784ecee09b2@nixpkgs.nixlore.dev>
In-Reply-To: <502775@nixpkgs.nixlore.dev>
References: <502775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502775/commits/3784ecee09b230c3c75fa52d73afb3f21dd7c353
X-GitHub-Login: nuketownada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When time.timeZone is set declaratively, NixOS patches systemd-timedated
to reject timedatectl set-timezone (via NIXOS_STATIC_TIMEZONE). A side
effect is that the PropertiesChanged dbus signal for the Timezone
property is never emitted during activation. Running GUI applications
such as Thunderbird, Chromium, and Electron apps don't notice the
timezone has changed until they are restarted.

Emit the PropertiesChanged signal via busctl after the etc activation
script updates the /etc/localtime symlink. This mirrors the signal that
upstream systemd-timedated would emit in method_set_timezone().

The signal is only emitted when time.timeZone is non-null (static mode).
When time.timeZone is null (imperative mode), timedatectl works normally
and emits the signal itself.

Tested: after switching with a new time.timeZone value, Thunderbird and
Chromium pick up the change without restart. i3status picks it up on
its next refresh tick via glibc re-reading /etc/localtime.

Co-Authored-By: Joshua Perry <josh@6bit.com>
---
 nixos/modules/config/locale.nix | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/nixos/modules/config/locale.nix b/nixos/modules/config/locale.nix
index 8fe61ca6cb22..ab1ec382af79 100644
--- a/nixos/modules/config/locale.nix
+++ b/nixos/modules/config/locale.nix
@@ -90,6 +90,25 @@ in
       NIXOS_STATIC_TIMEZONE = "1";
     };
 
+    # When time.timeZone is set declaratively, NixOS patches systemd-timedated
+    # to reject timedatectl set-timezone (via NIXOS_STATIC_TIMEZONE). This means
+    # the PropertiesChanged dbus signal for the Timezone property is never emitted
+    # on activation, so running GUI applications (Thunderbird, Chromium, etc.)
+    # don't pick up timezone changes until restarted. Emit the signal manually
+    # after the etc activation updates the /etc/localtime symlink.
+    system.activationScripts.timezone-notify = lib.mkIf (config.time.timeZone != null) (lib.stringAfter [ "etc" ] ''
+      ${pkgs.systemd}/bin/busctl emit \
+        /org/freedesktop/timedate1 \
+        org.freedesktop.DBus.Properties \
+        PropertiesChanged \
+        "sa{sv}as" \
+        org.freedesktop.timedate1 \
+        1 \
+          Timezone s ${lib.escapeShellArg config.time.timeZone} \
+        0 \
+        2>/dev/null || true
+    '');
+
     environment.etc = {
       zoneinfo.source = tzdir;
     }
