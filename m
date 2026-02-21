From: "gabyx" <gabyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: electron: missing `xdg-utils` in runtime dependencies
Date: Sat, 21 Feb 2026 19:10:06 +0000
Message-ID: <492841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/492841
X-GitHub-Login: gabyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

I think Electron is missing `xdg-utils` as runtime dependency.

In pullrequest https://github.com/NixOS/nixpkgs/pull/492624
I found that when I jail `signal-desktop` (jail.nix) it is somehow launching `xdg-settings` in the node execution and fails (`signal-desktop-bin` however adds this to the runtimeDependencies, and I see it with `nix-store --tree ...`.)

Actually I think this missing dependency is not related to `signal-desktop` but to Electron itself which provides `shell.openExternal` which then calls out to `xdg-open` and also settings like `app.isDefaultProtocolClient() / setAsDefaultProtocolClient() ` apparently call out to `xdg-settings`.

I dont know how runtime dependencies are added to the electron build. Somebody might enlighten me and also maybe if that is really a bug, make a fix =) cause `nix-store --tree -q /nix/store/4asyvl5cqcckkh1gpvdd4fbp14wgq6i6-electron-39.5.2 | grep xdg-utils` reports nothing





### Steps to reproduce

Not so helpful but here is the flake-parts thing which builds signal jailed.

```
{
  inputs,
  lib,
  ...
}:
{
  perSystem =
    { pkgs, pkgsUnstable, ... }:
    let
      jailIt = inputs.jail-nix.lib.init pkgsUnstable;

      jailApp =
        {
          name,
          pkg,
          args,
          jail,
          desktop,
        }:
        let
          jailed = jailIt name pkg jail;
        in
        pkgs.runCommand name { } ''
          mkdir $out
          ln -s ${jailed}/bin $out/bin
          mkdir -p $out/share
          # ln -s ${pkg}/share/icon $out/share/icon

          ln -s ${
            pkgs.writeTextFile {
              name = "${name}-desktop";
              destination = "/applications/${name}.desktop";
              text = ''
                [Desktop Entry]
                Name=${name} (jailed)
                Exec=${lib.getExe jailed} ${args}
                Terminal=false
                Type=Application
                ${lib.concatStringsSep "\n" (lib.mapAttrsToList (k: v: "${k}=${v}") desktop)}
              '';
            }
          } $out/share/
        '';

      signal-jailed = jailApp {
        name = "signal-jailed";
        pkg = pkgsUnstable.signal-desktop;
        args = "-s %U";
        desktop = {
          Terminal = "false";
          Icon = "signal-desktop";
          StartupWMClass = "signal";
          Comment = "Private messaging from your desktop";
          MimeType = "x-scheme-handler/sgnl;x-scheme-handler/signalcaptcha;";
          Categories = "Network;InstantMessaging;Chat;";
        };
        jail = (
          combinators: with combinators; [
            network
            gui
            gpu
            camera
            open-urls-in-browser
            (readwrite "/run/dbus/system_bus_socket")
            (readwrite (noescape "~/.config/Signal"))
            (try-readwrite (noescape "~/Downloads"))

            (dbus {
              talk = [
                "org.freedesktop.DBus"
                "org.freedesktop.portal.*"
              ];
            })
          ]
        );
      };
    in
    {
      packages = {
        inherit signal-jailed;
      };
    };
}
```

### Expected behaviour

Electron should have a runtime dependency on `xdg-utils`

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

Could be related: https://github.com/NixOS/nixpkgs/issues/166202

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.70-xanmod1, NixOS, 25.11 (Xantusia), 25.11.20260216.fa56d7d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/store/mkclb2h4khircsldp4ijyx3p8g6xpwqd-source`

### Notify maintainers

@TomaSajt 
 @yayayayaka 
  @teutat3s 

Could you comment on this issue? Thanks for your efforts.
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/492841
