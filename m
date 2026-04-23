From: "merrkry" <merrkry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] intel-lpmd: init at 0.1.0-unstable-2026-09-16
Date: Thu, 23 Apr 2026 00:41:09 +0000
Message-ID: <506626.c4300890572@nixpkgs.nixlore.dev>
In-Reply-To: <506626@nixpkgs.nixlore.dev>
References: <506626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506626#issuecomment-4300890572
X-GitHub-Login: merrkry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Added missing `wantedBy` for systemd service. My bad.
- Added `passthru.patchedConfigs` to package
- Added `overrideDefaults` option

Notes on configurations management:

I realized that `PerformanceDef` `BalancedDef` `PowersaverDef` reflects `ActiveProfile` of power-profiles-daemon / tlp-pd, not ACPI platform_profile. LPMD changes profile according to D-BUS updates, otherwise fallback to `AUTO` (value `0`).

In upstream config, all three `XXXDef` are set to `-1`, meaning that by default it does effectively nothing. This is not desired because we don't want an `enable` option that does nothing.

I added `overrideDefaults` `patchedConfigs` to easily override these three values. It should now be trivial to actually enable "templates of best practices" configs provided by upstream. Default values are not touched though.

For further configuration, currently the only way is copy the config files and edit manually. For reasons explained above I am hesistant to add per-config-filed options. Hope someone more experienced could give me some suggestions.

I see posts from Omarchy and CachyOS about Panther Lake and LPMD, but didn't find any new config in their repos. If there are in the future, we can consider ship them as default or as a standalone package similar to `ananicy-rules-cachyos`.

Honestly I think Intel is absolutely responsible to provide OOTB config, yet they let us tune ourselves.
