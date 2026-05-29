From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] luaPackages.vicious: 2.6.0 -> 2.7.1, build with luarocks
Date: Fri, 29 May 2026 18:04:04 +0000
Message-ID: <525665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525665
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes #525569.

I've published a rockspec for the `vicious` package via NURR, so that:

- We can maintain it using the generated Lua package set.
- It can be `require`d when used with `lua.withPackages (ps: [ps.vicious])` (#525569).

I've also added an override that:

- adds a changelog (because there was one before) - I've changed the URL so that it matches the version.
- Adds the existing maintainers + myself
- ~Symlinks `$out/share` to `$out/lib` so that awesomewm can find it.~

### Build result (before)
```
❯ : exa --tree result/lib/*
result/lib/lua
└── 5.2
    ├── vicious
    │   ├── CHANGELOG.rst
    │   ├── contrib
    │   │   ├── ac_linux.lua
    │   │   ├── ati_linux.lua
    │   │   ├── batpmu_linux.lua
    │   │   ├── batproc_linux.lua
    │   │   ├── btc_all.lua
    │   │   ├── buildbot_all.lua
    │   │   ├── cmus_all.lua -> ../widgets/cmus_all.lua
    │   │   ├── countfiles_all.lua
    │   │   ├── dio_linux.lua
    │   │   ├── init.lua
    │   │   ├── mpc_all.lua
    │   │   ├── net_linux.lua
    │   │   ├── netcfg.lua
    │   │   ├── nvinf_all.lua
    │   │   ├── nvsmi_all.lua
    │   │   ├── openweather_all.lua
    │   │   ├── ossvol_linux.lua
    │   │   ├── pop_all.lua
    │   │   ├── pulse_all.lua
    │   │   ├── rss_all.lua
    │   │   ├── sensors_linux.lua
    │   │   └── wpa_all.lua
    │   ├── CONTRIBUTING.rst
    │   ├── docs
    │   │   ├── Makefile
    │   │   ├── requirements.txt
    │   │   └── source
    │   │       ├── caching.rst
    │   │       ├── changelog.rst -> ../../CHANGELOG.rst
    │   │       ├── conf.py
    │   │       ├── contrib.rst
    │   │       ├── contributing.rst -> ../../CONTRIBUTING.rst
    │   │       ├── copying.rst
    │   │       ├── custom.rst
    │   │       ├── examples.rst
    │   │       ├── format.rst
    │   │       ├── index.rst
    │   │       ├── security.rst
    │   │       ├── usage-awesome.rst
    │   │       ├── usage-lua.rst
    │   │       └── widgets.rst
    │   ├── helpers.lua
    │   ├── init.lua
    │   ├── LICENSE
    │   ├── README.md
    │   ├── spawn.lua
    │   ├── templates
    │   │   ├── async.lua
    │   │   ├── README.md
    │   │   └── sync.lua
    │   ├── TODO
    │   ├── tools
    │   │   ├── headergen
    │   │   └── luacheckrc
    │   └── widgets
    │       ├── amdgpu_linux.lua
    │       ├── bat_freebsd.lua
    │       ├── bat_linux.lua
    │       ├── bat_openbsd.lua
    │       ├── cmus_all.lua
    │       ├── cpu_freebsd.lua
    │       ├── cpu_linux.lua
    │       ├── cpu_openbsd.lua
    │       ├── cpufreq_freebsd.lua
    │       ├── cpufreq_linux.lua
    │       ├── cpuinf_linux.lua
    │       ├── date_all.lua
    │       ├── dio_linux.lua
    │       ├── fanspeed_freebsd.lua
    │       ├── fs_all.lua
    │       ├── gmail_all.lua
    │       ├── hddtemp_linux.lua
    │       ├── hwmontemp_linux.lua
    │       ├── init.lua
    │       ├── mbox_all.lua
    │       ├── mboxc_all.lua
    │       ├── mdir_all.lua
    │       ├── mem_freebsd.lua
    │       ├── mem_linux.lua
    │       ├── mpd_all.lua
    │       ├── net_freebsd.lua
    │       ├── net_linux.lua
    │       ├── notmuch_all.lua
    │       ├── org_all.lua
    │       ├── os_bsd.lua
    │       ├── os_linux.lua
    │       ├── pkg_all.lua
    │       ├── raid_linux.lua
    │       ├── thermal_freebsd.lua
    │       ├── thermal_linux.lua
    │       ├── uptime_freebsd.lua
    │       ├── uptime_linux.lua
    │       ├── volume_freebsd.lua
    │       ├── volume_linux.lua
    │       ├── weather_all.lua
    │       ├── wifi_linux.lua
    │       └── wifiiw_linux.lua
    └── vicious.lua
```
### Build result (after)
```
❯ : exa --tree result/share/*
result/share/lua
└── 5.2
    └── vicious
        ├── contrib
        │   ├── ac_linux.lua
        │   ├── ati_linux.lua
        │   ├── batpmu_linux.lua
        │   ├── batproc_linux.lua
        │   ├── btc_all.lua
        │   ├── buildbot_all.lua
        │   ├── cmus_all.lua
        │   ├── countfiles_all.lua
        │   ├── dio_linux.lua
        │   ├── init.lua
        │   ├── mpc_all.lua
        │   ├── net_linux.lua
        │   ├── netcfg.lua
        │   ├── nvinf_all.lua
        │   ├── nvsmi_all.lua
        │   ├── openweather_all.lua
        │   ├── ossvol_linux.lua
        │   ├── pop_all.lua
        │   ├── pulse_all.lua
        │   ├── rss_all.lua
        │   ├── sensors_linux.lua
        │   └── wpa_all.lua
        ├── helpers.lua
        ├── init.lua
        ├── spawn.lua
        └── widgets
            ├── amdgpu_linux.lua
            ├── bat_freebsd.lua
            ├── bat_linux.lua
            ├── bat_openbsd.lua
            ├── cmus_all.lua
            ├── cpu_freebsd.lua
            ├── cpu_linux.lua
            ├── cpu_openbsd.lua
            ├── cpufreq_freebsd.lua
            ├── cpufreq_linux.lua
            ├── cpuinf_linux.lua
            ├── date_all.lua
            ├── dio_linux.lua
            ├── fanspeed_freebsd.lua
            ├── fs_all.lua
            ├── gmail_all.lua
            ├── hddtemp_linux.lua
            ├── hwmontemp_linux.lua
            ├── init.lua
            ├── mbox_all.lua
            ├── mboxc_all.lua
            ├── mdir_all.lua
            ├── mem_freebsd.lua
            ├── mem_linux.lua
            ├── mpd_all.lua
            ├── net_freebsd.lua
            ├── net_linux.lua
            ├── notmuch_all.lua
            ├── org_all.lua
            ├── os_bsd.lua
            ├── os_linux.lua
            ├── pkg_all.lua
            ├── raid_linux.lua
            ├── thermal_freebsd.lua
            ├── thermal_linux.lua
            ├── uptime_freebsd.lua
            ├── uptime_linux.lua
            ├── volume_freebsd.lua
            ├── volume_linux.lua
            ├── weather_all.lua
            ├── wifi_linux.lua
            └── wifiiw_linux.lua
```
The `$out/lib/<lua-version>/vicious.lua` in the "before" output seems redundant to me, since we have a ``$out/lib/<lua-version>/vicious/init.lua`.
But that might be something specific to awesomewm?

The luarocks build does not include directories that aren't needed by awesomewm, such as `templates/` or `tools/`.
The `doc/` directory is now included in the `$out/vicious-2.7.1-3-rocks/vicious/2.7.1-4/doc/` directory, where luarocks installs them to and expects to find them.

It's still not possible to just `require('vicious')` in a shell with `lua.withPackages (ps: [ps.vicious])` alone,
because it tries to `require('gears.timer')`, which [is an awesomewm module](https://awesomewm.org/doc/api/classes/gears.timer.html).
But I suppose if you have the awesomewm API on the Lua path, it works.

cc existing maintainers for testing with awesomewm: @makefu @Mic92 @McSinyx

If it doesn't work with awesomewm, we should either find a way to make it work or move it to another package set (something like `awesomwmPlugins`?).

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/525665
base-commit: 8e373466770c094b1c8e298cf45c539e3d5e5410
