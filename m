From: "blm768" <blm768@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxkbcommon: fix configuration path
Date: Wed, 29 Oct 2025 04:33:47 +0000
Message-ID: <451426.c3459589046@nixpkgs.nixlore.dev>
In-Reply-To: <451426@nixpkgs.nixlore.dev>
References: <451426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451426#issuecomment-3459589046
X-GitHub-Login: blm768
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Those serve different purposes, though. See https://xkbcommon.org/doc/current/release-notes.html#libxkbcommon-100--2020-09-05 and https://xkbcommon.org/doc/current/user-configuration.html#user-config-locations:
> 
>  -  `/etc/xkb` allows users to register extra layouts e.g. using `environment.etc` NixOS option.

It _would_, but the NixOS options all write their files to `/etc/X11/xkb` (since that pulls its contents from `config.services.xserver.xkb.dir`), so there's never anything in `/etc/xkb`.

> - I believe `/etc/X11/xkb` is meant to correspond to `/usr/share/X11/xkb`, though not sure if it is used, see next:

My understanding of the hierarchy is as follows:

- `/usr/share/X11/xkb`: files shipped by upstream XKB itself or by the distribution. In a conventional distro, only the package manager would write here. NixOS puts these kinds of files in the Nix store instead, so we [redirect this into the Nix store](https://github.com/NixOS/nixpkgs/blob/94a6ca907fcf96368e221bfe1737c8337d538fc2/pkgs/development/libraries/libxkbcommon/default.nix#L41) under the `xkeyboard_config` derivation's output. _By default_, that will contain the same files as `/etc/X11/xkb`, but see below for why that's (1) more an artifact of NixOS's unusual file system hierarchy than a reflection of any upstream intent, and (2) not actually helpful for `kmscon`.
- `/etc/xkb`: system-wide overrides and additions. It makes sense that we'd put system configuration files (e.g. as configured via NixOS options) here.
- `$XDG_CONFIG_HOME/xkb/`: per-user configuration.

`xkbcommon` doesn't seem to assign any special meaning to any of those directories except for the search order (`$HOME`, `/etc`, `/usr`). It's not that any one of them "corresponds" to any other directory in that there are any one-to-one relationships; they're all just increasingly local layers of the same configuration hierarchy.

That brings us to this:

> NixOS should not care about file system paths, as it is controlled through environment variable […]

The environment variable does exist, but:

1. That's not the _only_ place the configuration goes. By default, `services.xserver.xkb.dir` pulls from the unpatched `xkeyboard_config` derivation. That directory [is copied into `/etc/X11/xkb`](https://github.com/NixOS/nixpkgs/blob/8959daafecffc2fce87d70ec7d79bc3c0296c1dc/nixos/modules/services/x11/xserver.nix#L697) and also placed in the `XKB_CONFIG_ROOT` environment variable. When you define a custom layout, [we override `xkb.dir`](https://github.com/NixOS/nixpkgs/blob/8959daafecffc2fce87d70ec7d79bc3c0296c1dc/nixos/modules/services/x11/extra-layouts.nix#L136), which affects `/etc/X11/xkb` and `$XKB_CONFIG_ROOT`. This _doesn't_ change the compiled-in configuration root in `xkbcommon`, which still points at the unpatched `xkeyboard_config`.

2. Normally, `$XKB_CONFIG_ROOT` would apply to applications that use `xkbcommon`, giving us a place to configure the layout, but `kmscon` apparently doesn't pick up any variables from `environment.sessionVariables` because it's started outside a user session, so `/etc/pam/environment` doesn't apply. `kmscon` could just fall back to `/etc` if not for the fact that `xkbcommon` and NixOS disagree as to whether the system-level configuration directory should be `/etc/xkb` or `/etc/X11/xkb`.
