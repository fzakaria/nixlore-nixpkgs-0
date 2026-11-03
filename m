From: "Amphiboly" <Amphiboly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/noctalia-greeter: greeter finds no sessions (session dirs not passed via XDG_DATA_DIRS)
Date: Tue, 03 Nov 2026 22:44:16 +0000
Message-ID: <582861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/582861
X-GitHub-Login: Amphiboly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

With `services.displayManager.noctalia-greeter.enable = true`, the greeter
offers no desktop sessions, only its built-in "Shell" entry.

noctalia-greeter looks for session files in
`/run/current-system/sw/share/{wayland-sessions,xsessions}` and in
`$XDG_DATA_DIRS` (`src/greeter/greeter_sessions.cpp`). On NixOS the session
`.desktop` files live only in `services.displayManager.sessionData.desktops`,
and neither location contains them. The module sets greetd's command to plain
`noctalia-greeter-session`:
```nix
settings.default_session.command = mkDefault "${getExe' cfg.package "noctalia-greeter-session"} ${escapeShellArgs cfg.extraArgs}";
```
so nothing points the greeter at `sessionData.desktops`.

Upstream's own flake module (`nix/nixos-module.nix` in
noctalia-dev/noctalia-greeter) already does this:
```nix
settings.default_session.command = lib.mkDefault (
  "${lib.getExe' pkgs.coreutils "env"} "
  + "XDG_DATA_DIRS=${config.services.displayManager.sessionData.desktops}/share "
  + "${cfg.package}/bin/noctalia-greeter-session -- ${cfg.greeter-args}"
);
```
### Steps to reproduce

1. Enable `services.displayManager.noctalia-greeter` and any session package
   (here `programs.umbriel`, via `services.displayManager.sessionPackages`).
2. Note that `/run/current-system/sw/share/wayland-sessions` does not exist,
   while `${config.services.displayManager.sessionData.desktops}/share/wayland-sessions/`
   contains the session's `.desktop` file.
3. Run the greeter's session discovery with and without that directory:

   ```console
   $ env -i HOME=/tmp noctalia-greeter sessions
   Shell
   $ env -i HOME=/tmp XDG_DATA_DIRS=<sessionData.desktops>/share noctalia-greeter sessions
   Umbriel
   ```
### Expected behaviour

The greeter lists the sessions from `services.displayManager.sessionPackages`,
as other greetd greeters on NixOS do.

### Suggested fix

Prefix the module's command with
`env XDG_DATA_DIRS=${config.services.displayManager.sessionData.desktops}/share`,
as upstream's flake module does. I'm using exactly that override locally (a
plain `services.greetd.settings.default_session.command` assignment) on
nixos-unstable, and the greeter lists the session and logs in.

Open PR #560780 (autologin) also rewrites `default_session.command` and would
need the same prefix.

### Notify maintainers

@dtomvan @samiser

### Metadata

- system: `"x86_64-linux"`
- host os: `Linux 7.3.1, NixOS, 26.11 (Zokor), 26.11.20261101.0bb2eed`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.34.9`
- noctalia-greeter: 1.7.0 (nixpkgs)
- module source checked against nixpkgs master on 2026-11-03 (last change
  79b249f686, 2026-09-16)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/582861
