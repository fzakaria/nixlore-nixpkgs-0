From: "ferris-qq" <ferris-qq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pipewire: add option to restart when config changes
Date: Wed, 30 Sep 2026 12:54:37 +0000
Message-ID: <549706.r5366425232@nixpkgs.nixlore.dev>
In-Reply-To: <549706@nixpkgs.nixlore.dev>
References: <549706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549706#pullrequestreview-5366425232
X-GitHub-Login: ferris-qq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested in a NixOS VM (x86_64-linux, nixpkgs e158d9e with this PR's `pipewire.nix` swapped in through `disabledModules`). A user with `linger = true` runs `pipewire`, `pipewire-pulse` and `wireplumber`, and the test switches between specialisations with `switch-to-configuration test`, checking each unit's `InvocationID` and the live value with `pw-metadata`.

| change | `restartOnConfigChange = false` (default) | `restartOnConfigChange = true` |
|---|---|---|
| `extraConfig.pipewire` (`default.clock.rate = 44100`) | nothing restarted, `clock.rate` stays 48000 | `pipewire` and `pipewire-pulse` restarted (`wireplumber` with them), `clock.rate` is 44100 |
| `wireplumber.extraConfig` | only `wireplumber` restarted, new setting live | same |
| `wireplumber.configPackages` (a package with only `share/wireplumber` files) | only `wireplumber` restarted | `wireplumber`, and also `pipewire` and `pipewire-pulse` |

So the option works, and the default stays as it is. Two things I noticed:

1. WirePlumber doesn't need the option. `wireplumber.nix` passes its config through `XDG_DATA_DIRS` in the unit's environment ([wireplumber.nix#L300-L306](https://github.com/NixOS/nixpkgs/blob/6cb205c37b7c0c39b643163d1b7721b5f9bc0913/nixos/modules/services/desktops/pipewire/wireplumber.nix#L300-L306)), so any change to `wireplumber.extraConfig` or `wireplumber.configPackages` changes `wireplumber.service` itself, and the switch already restarts it (`stopping the following user units: wireplumber.service`, then `starting`). A sentence about that in the option description might save people from looking for a WirePlumber equivalent.

2. With the option on, a WirePlumber-only config package also restarts PipeWire. The trigger is `configs`, and that `buildEnv` takes `wireplumber.configPackages` as inputs ([pipewire.nix#L78-L85](https://github.com/NixOS/nixpkgs/blob/6cb205c37b7c0c39b643163d1b7721b5f9bc0913/nixos/modules/services/desktops/pipewire/pipewire.nix#L78-L85)) even though it only links `share/pipewire`. Since restarting PipeWire is what interrupts playback, I'd trigger on PipeWire's own inputs instead (suggestion inline). With that, `extraConfig.pipewire` and `services.pipewire.configPackages` still restart `pipewire` and `pipewire-pulse` (evaluated, and run in the VM for `extraConfig`), and the WirePlumber-only package restarts only `wireplumber` (VM). The trade-off: PipeWire config shipped inside a `wireplumber.configPackages` entry would no longer restart PipeWire.

`systemWide = true` was only evaluated, not run: the system units change the same way.

Disclosure: tested and drafted with help from Claude Code (Claude Opus 5.5).
