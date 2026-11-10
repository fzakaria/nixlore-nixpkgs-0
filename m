From: =?utf-8?q?Niklas_Hamb=C3=BCchen?= <niklas@benaco.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/chrony: Pass `-s` when `enableRTCTrimming` is enabled
Date: Tue, 10 Nov 2026 05:19:39 +0000
Message-ID: <585920.patch.e4df0ecfb91e@nixpkgs.nixlore.dev>
In-Reply-To: <585920@nixpkgs.nixlore.dev>
References: <585920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585920/commits/e4df0ecfb91e1a121b96805ee7b097227a8c4a44
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise chrony doesn't use the `rtcfile`-estimated drift on start, see
https://github.com/NixOS/nixpkgs/pull/259405#issuecomment-6759151559.

`enableRTCTrimming` (default on) makes chrony track the RTC's error in
`rtcfile` and disables `save-hwclock`, so the RTC may stay up to
`autotrimThreshold` (default 30 s) wrong.

Without `-s`, that tracked error was never applied at boot, so after a
reboot the system clock started off by up to that much.

`-s` only steps the clock if the RTC-derived time differs from the
system time by at least 1 s, so restarting chronyd on a running,
synchronised machine does not change the time
(checked in the chrony source).

Assisted-by: Claude Opus 5.5. in Zoo Code, human review.
---
 nixos/modules/services/networking/ntp/chrony.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/nixos/modules/services/networking/ntp/chrony.nix b/nixos/modules/services/networking/ntp/chrony.nix
index 628fb09ed156..313fbacbf8d9 100644
--- a/nixos/modules/services/networking/ntp/chrony.nix
+++ b/nixos/modules/services/networking/ntp/chrony.nix
@@ -49,6 +49,13 @@ let
     "${configFile}"
   ]
   ++ lib.optional cfg.enableMemoryLocking "-m"
+  # `-s` uses the `rtcfile`-estimated drift to set the system time more accurately
+  # after the machine has been off for longer, and works without network.
+  # See https://github.com/NixOS/nixpkgs/pull/259405#issuecomment-6759151559
+  # for elaboration.
+  # Technically `-s` only requires `rtcfile`, not `rtcautotrim`,
+  # but our `enableRTCTrimming` currently controls both jointly.
+  ++ lib.optional cfg.enableRTCTrimming "-s"
   ++ cfg.extraFlags;
 
   dispatcherScriptFile = pkgs.callPackage (
