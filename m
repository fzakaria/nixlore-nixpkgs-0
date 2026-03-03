From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: crosswords: duplicate puzzle sources
Date: Tue, 03 Mar 2026 11:26:31 +0000
Message-ID: <496182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/496182
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

It looks like the current setup is hitting a [known issue](https://gitlab.gnome.org/jrb/crosswords/-/issues/256), where specifying duplicate `XDG_DATA_DIRS` entries results in duplicate UI elements.

### Steps to reproduce

1. Run `crosswords`

### Expected behaviour

Each puzzle source should show up only once

### Screenshots

https://github.com/user-attachments/assets/b819e6ff-cf50-4193-84b5-69edb47cb783

### Relevant log output
```console

```
### Additional context

Workaround: `env XDG_DATA_DIRS= crosswords`.

`XDG_DATA_DIRS` entries:
```console
❯ crosswords &
❯ rg --no-line-number --null-data XDG_DATA_DIRS= /proc/$!/environ | cut --delimiter== --fields=2 | tr : '\n' | sed "s/$USER/username/g"
/nix/store/59sfw4bgbd2swrzbhd0fdp3rm32zigjd-crosswords-0.3.15/share
/nix/store/ardc48431c6fl1wjqcvjdngp2wd7aqpq-gsettings-desktop-schemas-49.1/share/gsettings-schemas/gsettings-desktop-schemas-49.1
/nix/store/lr2pkj2kcxiw6pppnknn3szkg8h9kl4x-gtk4-4.20.3/share/gsettings-schemas/gtk4-4.20.3
/nix/store/59sfw4bgbd2swrzbhd0fdp3rm32zigjd-crosswords-0.3.15/share/gsettings-schemas/crosswords-0.3.15
/nix/store/0550j0i8bmzxbcnzrg1g51zigj7y12ih-bash-interactive-5.3p9/share
/nix/store/a2isvkhvgs7b4755ci179srbj91fp67d-git-with-svn-2.53.0/share
/nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/share
/nix/store/d0irz6jq0d16h6iggq1mcwwvvxzi4lvy-gnumake-4.4.1/share
/nix/store/bv3wp5zm9vp5rk8d434qn60wpv99ws37-graphviz-12.2.1/share
/nix/store/qj10ldmx1jg62bbqcmwigkmwj8d5dngw-moreutils-0.70/share
/nix/store/2imns8c6aiyxrnhwani3srv9ygk0d65f-nix-2.31.3/share
/nix/store/adv73gqmglkg48w5ql70s778ba6wpbs4-boost-1.89.0-dev/share
/nix/store/wrwzn9h21jzg24dilb15wsh0010idkk6-boost-1.89.0/share
/nix/store/7ssfvw8z4ylzjkw73z1y78svbhkdlkvb-attr-2.5.2/share
/nix/store/vfa8fqz4k8dnlwivphif88qai54nxnqf-acl-2.3.2/share
/nix/store/mhplfdspxq1ic3hryij5qbmsxnk2xs0z-libarchive-3.8.4/share
/nix/store/kif6rv3f5p3nqfvvmp0z269ip55qaarq-nlohmann_json-3.12.0/share
/nix/store/waar2jhcidhmcc0bzfrfh74d19k16fyy-boehm-gc-8.2.8/share
/nix/store/ihzhi2cgjfhvqbap36fx91hbj524ym5l-nixfmt-1.2.0/share
/nix/store/gxpfps02rsjn4nzjs6ys0d22g4ym7xp1-nixos-rebuild-ng-26.05/share
/nix/store/6gzykc5bg094n1jjfxdgwmh5wz0zbh38-nix-2.31.3/share
/nix/store/822axjnnxnscgxwval6lrc1bp5q4n9li-shfmt-3.12.0/share
/nix/store/590yx3aynyhs48jyk8ip37fk1mjqfhkb-patchelf-0.15.2/share
/nix/store/4n2gh29y4xarl0hipc71j7m8w7hdf74q-gnome-settings-daemon-49.1/share
/nix/store/ardc48431c6fl1wjqcvjdngp2wd7aqpq-gsettings-desktop-schemas-49.1/share/gsettings-schemas/gsettings-desktop-schemas-49.1
/nix/store/cg89xd93ldyjwxjw05zzpgs1yr3nzj9c-gtk+3-3.24.51/share/gsettings-schemas/gtk+3-3.24.51
/nix/store/gb8vfjdzq5zq5xkpsqfqqk95g5awxiy9-libgnomekbd-3.28.1/share/gsettings-schemas/libgnomekbd-3.28.1
/nix/store/k5i7zxq3j7x3s0m04mfxnpcv0j5v73fj-colord-1.4.6/share/gsettings-schemas/colord-1.4.6
/nix/store/3k3nqhphl6jdlanzdjczqlcf8rhvkyvi-libgweather-4.4.4/share/gsettings-schemas/libgweather-4.4.4
/nix/store/4n2gh29y4xarl0hipc71j7m8w7hdf74q-gnome-settings-daemon-49.1/share/gsettings-schemas/gnome-settings-daemon-49.1
/nix/store/hc1zyfass3s9llavjgcarqrv7mdznba0-gnome-session-49.2/share
/nix/store/lr2pkj2kcxiw6pppnknn3szkg8h9kl4x-gtk4-4.20.3/share/gsettings-schemas/gtk4-4.20.3
/nix/store/hc1zyfass3s9llavjgcarqrv7mdznba0-gnome-session-49.2/share/gsettings-schemas/gnome-session-49.2
/nix/store/3ipz3b72dlxhxqwv4641159jb6rlbsyh-gnome-mimeapps/share
/nix/store/71mb1isfpdn85py1zj4y5j4vajyn0wcb-desktops/share
/home/username/.local/share/flatpak/exports/share
/var/lib/flatpak/exports/share
/home/username/.nix-profile/share
/home/username/.local/state/nix/profile/share
/etc/profiles/per-user/username/share
/nix/var/nix/profiles/default/share
/run/current-system/sw/share
/nix/store/v1d8j5m3xjjs3ikf313m0k89syx516zh-gnome-shell-49.3/share/gsettings-schemas/gnome-shell-49.3
/nix/store/v1d8j5m3xjjs3ikf313m0k89syx516zh-gnome-shell-49.3/share
```
Based on a quick test of the above, it looks like the offending entries are `/nix/store/59sfw4bgbd2swrzbhd0fdp3rm32zigjd-crosswords-0.3.15/share` and `/run/current-system/sw/share`. Removing both of those resulted in a reasonable UI.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.68, NixOS, 26.05 (Yarara), 26.05.20260204.00c21e4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - channels(root): `"home-manager, nixos, nixos-hardware, nixos-stable-24.05"`
 - nixpkgs: `/nix/store/ih9vmk2a3mrk6vhmibqzji6kjc6parzp-source`

### Notify maintainers

@Aleksanaa @l0b0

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
GitHub: https://github.com/NixOS/nixpkgs/issues/496182
