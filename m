From: "Jan Fooken" <dev@janvhs.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] nixos/release-notes: document changes to gnome-initial-setup
Date: Fri, 30 Oct 2026 19:09:21 +0000
Message-ID: <581083.patch.10c58b43f910@nixpkgs.nixlore.dev>
In-Reply-To: <581083@nixpkgs.nixlore.dev>
References: <581083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581083/commits/10c58b43f910c3b90d4e29f818995a1a299d1420
X-GitHub-Login: janvhs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2705.section.md | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 805eb4ed11e9..7b4c3bc77401 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -44,4 +44,6 @@
 
 - `limine-install-ng`, a Rust rewrite of the Limine bootloader installer, is available for testing. It removes Python from the installer closure and can be enabled with {option}`boot.loader.limine.enableNg`. Unlike the Python installer, it fails the installation when `limine bios-install`, `limine enroll-config` or `sbctl` fail instead of ignoring the error. The Python installer is deprecated and is planned to be replaced by `limine-install-ng` in a future release, so please report any issues.
 
+- [`services.gnome.gnome-initial-setup.enable`](#opt-services.gnome.gnome-initial-setup.enable) now allows GNOME Initial Setup to run on first boot. Depending on your system configuration (`time.timeZone` and `i18n.imperativeLocale`), some pages are skipped. The vendor configuration can be customised by changing [`services.gnome.gnome-initial-setup.settings`](#opt-services.gnome.gnome-initial-setup.settings). Enabling GNOME Initial Setup while setting `users.mutableUsers = false` will trigger an evaluation assertion, since these two settings are at odds with each other and GNOME Initial Setup will run into errors.
+
 - `services.hister` was renamed to `services.nogon`, existing data at `/var/lib/hister` should continue working till nixos 27.11.
