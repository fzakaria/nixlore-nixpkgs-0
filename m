From: "jtrv" <46337843+jtrv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/espanso: order service after graphical-session.target
Date: Tue, 06 Oct 2026 05:34:30 +0000
Message-ID: <570772.patch.dd6c8b4b1c84@nixpkgs.nixlore.dev>
In-Reply-To: <570772@nixpkgs.nixlore.dev>
References: <570772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570772/commits/dd6c8b4b1c84235b0909ce513f685afdd70248a3
X-GitHub-Login: jtrv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PR #463783 moved the unit from default.target to graphical-session.target to
stop espanso racing the compositor, but set only wantedBy. That is not an
ordering dependency. Per systemd.target(5) a target complements its
Wants= with After=, so espanso instead gained an implicit
Before=graphical-session.target and is started as a prerequisite *of* the
target rather than a consumer of it:

  $ systemctl --user show espanso -p Before
  Before=shutdown.target graphical-session.target

The same man page prescribes the fix:

  Note that the reverse is not true. For example, defining
  Wants=that.target in some.service will not automatically add the
  After=that.target ordering dependency for some.service. Instead,
  some.service should use the primary synchronization function of target
  type units, by setting a specific After=that.target or
  Before=that.target ordering dependency in its .service unit file.

The move to graphical-session.target narrowed the race window enough to
fix the common case, but did not remove it. It still reproduces on
compositors that run as a Type=notify unit ordered Before= the target,
where the compositor and the target come up concurrently, so espanso can
still win the race and panic:

  [worker] [ERROR] thread 'detect thread' panicked at 'called
  `Result::unwrap()` on an `Err` value: NoCompositor':
  espanso-detect/src/evdev/sync/wayland.rs:42

Restart=on-failure does not paper over it. espanso is started 1.6-3.4s
before the compositor binds its socket, and with the default RestartSec
and StartLimitBurst all five restarts are spent within ~2s, so the unit
regularly reaches start-limit-hit before the socket ever appears. This
does not require slow hardware: it reproduces on a boot where the
compositor went from launch to bound socket in 0.92s.

An explicit After= suppresses the implicit ordering and holds the daemon
until the compositor is actually up. PartOf= additionally stops espanso
with the session instead of leaving it behind.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 nixos/modules/services/desktops/espanso.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/desktops/espanso.nix b/nixos/modules/services/desktops/espanso.nix
index 048dd343202e..804aca3336df 100644
--- a/nixos/modules/services/desktops/espanso.nix
+++ b/nixos/modules/services/desktops/espanso.nix
@@ -49,6 +49,8 @@ in
         Restart = "on-failure";
       };
       wantedBy = [ "graphical-session.target" ];
+      partOf = [ "graphical-session.target" ];
+      after = [ "graphical-session.target" ];
       path = cfg.extraPackages;
     };
 
