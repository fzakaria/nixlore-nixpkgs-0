From: "LuckShiba" <luckshiba@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] nixos/release-notes: document Dux Labs migration
Date: Wed, 21 Oct 2026 14:49:19 +0000
Message-ID: <576876.patch.95ed8d676d90@nixpkgs.nixlore.dev>
In-Reply-To: <576876@nixpkgs.nixlore.dev>
References: <576876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576876/commits/95ed8d676d90144bac6c24bd3aed920427506235
X-GitHub-Login: LuckShiba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2611.section.md | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 4e4e84f900d1..313a79240776 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -415,8 +415,11 @@
 
 - The COSMIC desktop module now enables by default `system76-power` and `system76-scheduler` following upstream recommended packages. The previous power managment service can be enabled back by setting `services.power-profiles-daemon.enable = true`.
 
-- The `programs.dms-shell.enableVPN`, `enableDynamicTheming`, `enableAudioWavelength`, and `enableCalendarEvents` options have been removed. `matugen` and `cava` are now included in the default DMS environment and can be excluded with `programs.dms-shell.excludePackages`. Networking and calendar backends are configured separately.
-- `programs.dms-shell` no longer enables `services.power-profiles-daemon` by default. Configure a power profile provider separately.
+- Dank Linux has been renamed to [Dux Labs](https://duxlabs.dev) and the suite packages has been updated to `v2.0.0`.
+  - The suite packages have been renamed: `dms-shell` to `dux-shell`, `dms-greeter` to `dux-greeter`, `dankcalendar` to `dux-calendar`, `dsearch` to `dux-search`, and `dgop` to `dux-gop`.
+  - The NixOS options `programs.dms-shell`, `services.displayManager.dms-greeter`, and `programs.dsearch` have been renamed to `programs.dux-shell`, `services.displayManager.dux-greeter`, and `programs.dux-search`. The old package and option names remain available as deprecated aliases.
+  - The `programs.dux-shell.enableVPN`, `enableDynamicTheming`, `enableAudioWavelength`, and `enableCalendarEvents` options have been removed. `matugen` and `cava` are now included in the default Dux Shell environment and can be excluded with `programs.dux-shell.excludePackages`. Networking and calendar backends are now configured separately.
+  - `programs.dux-shell.enable` no longer enables `services.power-profiles-daemon` by default. Configure a power profile provider separately.
 
 - `services.porn-vault.settings.persistence.libraryPath` needs to be appended with "/library" for existing users using a non-default value for that option, due to upstream changes.
 
