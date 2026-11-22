From: "tjswysqh-afk" <tjswysqh-afk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] gamescope-session: init
Date: Sun, 22 Nov 2026 09:11:52 +0000
Message-ID: <591655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591655
X-GitHub-Login: tjswysqh-afk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds `gamescope-session`, the common layer of the ChimeraOS gamescope sessions.

## Naming

The package is named after the upstream repository, `ChimeraOS/gamescope-session`,
and after the AUR package `gamescope-session-git`. The `plus` suffix is not part of
the package name: upstream uses it for the interface it installs, i.e. the
`gamescope-session-plus` binary, the `gamescope-session-plus@.service` unit and the
`/usr/share/gamescope-session-plus` data directory. Those names are kept verbatim in
the installation, and the desktop entries of the session packages call
`gamescope-session-plus <client>`.

## Scope

This package provides the common layer only:

- `bin/gamescope-session-plus`, the entry point that starts the session unit
- `share/gamescope-session-plus/gamescope-session-plus`, the session script
- `share/gamescope-session-plus/device-quirks`
- `lib/systemd/user/gamescope-session-plus@.service`
- `share/gamescope/scripts/50-custom/50-disable-explicit-sync.lua`

It does not provide a login session by itself. The actual sessions come from other
repositories -- `ChimeraOS/gamescope-session-steam` and
`ShadowBlip/OpenGamepadUI-session` -- which drop their session definitions into
`sessions.d/<client>`.

## Sessions directory

The session script looks for its session definition in three places:
```sh
declare -r CLIENT_CONFIG_DIR_USR=/usr/share/gamescope-session-plus/sessions.d
declare -r CLIENT_CONFIG_DIR_ETC=/etc/gamescope-session-plus/sessions.d
declare -r CLIENT_CONFIG_DIR_LOCAL="${XDG_CONFIG_HOME:-$HOME/.config}/gamescope-session-plus/sessions.d"
```
These are left untouched on purpose. `CLIENT_CONFIG_DIR_USR` is the interface
between the common layer and the session packages, and the other two are real paths
that users and `environment.etc` can write to. Rewriting `CLIENT_CONFIG_DIR_USR`
into this package's private store path would make it impossible for the session
packages to register a session, so session files are looked up in
`/etc/gamescope-session-plus/sessions.d` or in the user's configuration directory
instead.

## Other adjustments

- `device-quirks` is shipped by this package, so the session script sources it from
  the store.
- The systemd unit runs the session script from the store. Since systemd does not
  inherit the environment of the caller, the unit itself provides `GAMESCOPE_BIN`
  and a `PATH` with the tools the session script uses (`flock`, `grep`, `ps`, ...).
- The entry point is wrapped with `GAMESCOPE_BIN` and a `PATH` containing
  `systemctl` and `dbus-update-activation-environment`. The upstream launcher is
  installed as `libexec/gamescope-session-plus` and the wrapper in
  `bin/gamescope-session-plus` execs it, so the launcher itself is still the
  upstream script that starts `gamescope-session-plus@<client>.service`.
- The default `/usr/bin/gamescope` in the session script is left as it is.
- The `gamescope` argument is the regular `pkgs.gamescope`; `gamescope-wsi` is a
  different package and is not used here.

## Maintainer

The maintainer entry added in `maintainers: add tjswysqh-afk` uses the GitHub
noreply address, because no public email address was available. It can be
replaced before merge.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/591655
base-commit: 283fc86099a2fea154b05cc6430690688f4d69d4
