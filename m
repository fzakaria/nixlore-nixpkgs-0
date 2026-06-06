From: "wneessen" <wneessen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: QBZ: TLS support not available / missing gio-tls-backend
Date: Sat, 06 Jun 2026 20:41:09 +0000
Message-ID: <528935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/528935
X-GitHub-Login: wneessen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

When trying to sign in with QBZ' built-in browser, a white page with the message "TLS support not available" appears. Meanwhile the login via the system's browser works fine.

After some research, I found some people with a similar message, in which the reason was a missing gio-tls-backend (i.e. glib-networking) on the apps GIO module path.

As temporary workaround, I tried to run: `GIO_EXTRA_MODULES="$(nix eval --raw nixpkgs#glib-networking)/lib/gio/modules" qbz` which seems to work fine. Furthermore this seems to also fix another issue in which the cover-art of the "Qobuz Playlists" category would not show.

For now I've updated my home-manager flake with the following:
(winnios is my local variable for some options in my flake - please ignore)
```nix
{ winnios, pkgs, inputs, lib, ... }:

let
  cfg = winnios.programs.qbz;

  # Wrap qbz so GIO can always find the glib-networking TLS backend.
  qbz = pkgs.qbz.overrideAttrs (old: {
    nativeBuildInputs = (old.nativeBuildInputs or [ ]) ++ [ pkgs.makeWrapper ];
    buildInputs = (old.buildInputs or [ ]) ++ [ pkgs.glib-networking ];
    postFixup = (old.postFixup or "") + ''
      wrapProgram $out/bin/qbz \
        --prefix GIO_EXTRA_MODULES : "${pkgs.glib-networking}/lib/gio/modules"
    '';
  });
in
{
  config = lib.mkIf cfg.enable {
    home.packages = [
      qbz
      pkgs.pulseaudio
    ];
  };
}
```
This seems to work for now, but I would like to request that the nixpkgs QBZ package gets a similar fix.

### Steps to reproduce

- Enable flakes and nix-shell
- Subscribe to the unstable channel (might affect stable as well)
- Install pkgs.qbz
- Start qbz
- On the inital page, choose the "Sign in to Qobuz" option (not the "use system browser)
- A white window pops up, saying "TLS support not available"

Additionally after being signed in:
- In the "Qobuz playlists" row click on "Show all ->"
- All playlist art are not displayed but replaced with a generic blank image

### Expected behaviour

- The internal browser shows the login page
- The "Qobuz playlists" -> "Show all" page shows playlist cover art

### Screenshots

Original nixpkgs:
https://github.com/user-attachments/assets/7944d9ae-1d2b-4bcb-8010-6ecbfd46619a

With my workaround:
https://github.com/user-attachments/assets/44804ac6-6eb0-40e3-b77c-64ced2d69bbe

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.10-zen1, NixOS, 26.11 (Zokor), 26.11.20260531.331800d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/3a2vdn5i7vd2wl654xs8nb52jf1v6cbh-source`

### Notify maintainers

@felixsinger

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/528935
