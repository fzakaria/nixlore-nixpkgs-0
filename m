From: "StrawbDevEmma" <StrawbDevEmma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: niri: black screen/no output when started from display manager
Date: Sat, 09 May 2026 06:04:21 +0000
Message-ID: <518280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/518280
X-GitHub-Login: StrawbDevEmma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

when niri is started from a display manager (sddm) the monitors go blank and stop receiving a signal. the same happens when niri is started from a tty with the `niri-session` script, but niri starts fine when started directly via `niri --session`.

### Steps to reproduce

log in via sddm with niri as the selected environment
OR
launch niri via the `niri-session` script

### Expected behaviour

niri starts normally from a dm or via niri-session

### Screenshots

_No response_

### Relevant log output

```console
May 08 14:31:52 polaris-nix sddm-greeter-qt6[2103]: Reading from "/nix/store/rivh2hmy18b6hr00gj33n9i1g7ykp1jm-desktops/share/wayland-sessions/niri.desktop"
May 08 14:31:52 polaris-nix sddm[1850]: Reading from "/nix/store/rivh2hmy18b6hr00gj33n9i1g7ykp1jm-desktops/share/wayland-sessions/niri.desktop"
May 08 14:31:52 polaris-nix sddm[1850]: Session "/nix/store/rivh2hmy18b6hr00gj33n9i1g7ykp1jm-desktops/share/wayland-sessions/niri.desktop" selected, command: "niri-session" for VT 3
May 08 14:31:52 polaris-nix sddm-helper[488250]: Starting Wayland user session: "/nix/store/kh444rvla6is48kql96d6k55zz7n2njq-sddm-unwrapped-0.21.0/share/sddm/scripts/wayland-session" "niri-session"
May 08 14:31:53 polaris-nix niri[488388]: 2026-05-08T18:31:53.004288Z  WARN niri: running as a session but DISPLAY is set, removing it
May 08 14:31:53 polaris-nix niri[488388]: 2026-05-08T18:31:53.004311Z  WARN niri: running as a session but WAYLAND_DISPLAY is set, removing it
May 08 14:31:53 polaris-nix niri[488388]: 2026-05-08T18:31:53.004327Z  INFO niri: starting version 25.08 (Nixpkgs)
May 08 14:31:53 polaris-nix niri[488388]: 2026-05-08T18:31:53.048973Z DEBUG niri_config: loaded config from "/home/emily/.config/niri/config.kdl"
May 08 14:31:53 polaris-nix niri[488388]: 2026-05-08T18:31:53.157224Z  INFO niri::backend::tty: using as the render node: "/dev/dri/renderD128"
May 08 14:31:53 polaris-nix niri[488388]: 2026-05-08T18:31:53.192647Z DEBUG niri::backend::tty: device added: 57857 "/dev/dri/card1"
May 08 14:31:53 polaris-nix niri[488388]: MESA-LOADER: failed to open dri: /nix/store/776irwlgfb65a782cxmyk61pck460fs9-glibc-2.40-66/lib/libc.so.6: version `GLIBC_ABI_GNU2_TLS' not found (required by /nix/store/b793hmy0383vxaax7hiaslzmizzd3pmg-mesa-26.0.6/lib/libgallium-26.0.6.so) (search paths /run/opengl-driver/lib/gbm, suffix _gbm)
May 08 14:31:53 polaris-nix niri[488388]: 2026-05-08T18:31:53.515869Z  WARN niri::backend::tty: error adding device: No such file or directory (os error 2)
May 08 14:31:53 polaris-nix niri[488388]: 2026-05-08T18:31:53.515911Z  INFO niri: listening on Wayland socket: wayland-2
May 08 14:31:53 polaris-nix niri[488388]: 2026-05-08T18:31:53.515915Z  INFO niri: IPC listening on: /run/user/1000/niri.wayland-2.488388.sock
May 08 14:31:53 polaris-nix niri[488388]: 2026-05-08T18:31:53.518793Z  INFO niri: listening on X11 socket: :1
May 08 14:31:53 polaris-nix systemd[2347]: Started app-niri-kdeconnect\x2dindicator-488567.scope.
May 08 14:31:53 polaris-nix systemd[2347]: Started app-niri-kdeconnectd-488569.scope.
May 08 14:31:53 polaris-nix systemd[2347]: Started app-niri-noctalia\x2dshell-488562.scope.
May 08 14:31:54 polaris-nix niri[488388]: 2026-05-08T18:31:54.548700Z DEBUG niri::utils::xwayland::satellite: connection to X11 abstract socket; spawning xwayland-satellite
May 08 14:31:55 polaris-nix niri[488388]: 2026-05-08T18:31:55.944514Z  WARN niri::handlers::layer_shell: no output for new layer surface, closing
May 08 14:31:55 polaris-nix niri[488388]: 2026-05-08T18:31:55.944643Z  WARN niri::backend::tty: error doing early import: Error::DeviceMissing
May 08 14:31:55 polaris-nix niri[488388]: 2026-05-08T18:31:55.944692Z  WARN niri::handlers::layer_shell: no output for new layer surface, closing
May 08 14:31:55 polaris-nix niri[488388]: 2026-05-08T18:31:55.944723Z  WARN niri::backend::tty: error doing early import: Error::DeviceMissing
May 08 14:31:55 polaris-nix niri[488388]: 2026-05-08T18:31:55.953439Z  WARN niri::backend::tty: error doing early import: Error::DeviceMissing
May 08 14:31:55 polaris-nix niri[488388]: 2026-05-08T18:31:55.953499Z  WARN niri::backend::tty: error doing early import: Error::DeviceMissing
May 08 14:31:56 polaris-nix niri[488388]: 2026-05-08T18:31:56.032658Z  WARN niri::handlers::layer_shell: no output for new layer surface, closing
May 08 14:31:56 polaris-nix niri[488388]: 2026-05-08T18:31:56.032720Z  WARN niri::backend::tty: error doing early import: Error::DeviceMissing
May 08 14:31:56 polaris-nix niri[488388]: 2026-05-08T18:31:56.033574Z  WARN niri::backend::tty: error doing early import: Error::DeviceMissing
May 08 14:31:56 polaris-nix niri[488388]: 2026-05-08T18:31:56.157266Z  WARN niri::handlers::layer_shell: no output for new layer surface, closing
May 08 14:31:56 polaris-nix niri[488388]: 2026-05-08T18:31:56.157310Z  WARN niri::backend::tty: error doing early import: Error::DeviceMissing
May 08 14:31:56 polaris-nix niri[488388]: 2026-05-08T18:31:56.157467Z  WARN niri::backend::tty: error doing early import: Error::DeviceMissing
May 08 14:31:56 polaris-nix niri[488388]: 2026-05-08T18:31:56.173812Z  WARN niri::handlers::layer_shell: no output for new layer surface, closing
May 08 14:31:56 polaris-nix niri[488388]: 2026-05-08T18:31:56.173861Z  WARN niri::backend::tty: error doing early import: Error::DeviceMissing
May 08 14:31:56 polaris-nix niri[488388]: 2026-05-08T18:31:56.174017Z  WARN niri::backend::tty: error doing early import: Error::DeviceMissing
May 08 14:31:56 polaris-nix niri[488388]: 2026-05-08T18:31:56.629607Z  WARN niri::handlers::layer_shell: no output for new layer surface, closing
May 08 14:31:56 polaris-nix niri[488388]: 2026-05-08T18:31:56.629660Z  WARN niri::backend::tty: error doing early import: Error::DeviceMissing
May 08 14:31:56 polaris-nix niri[488388]: 2026-05-08T18:31:56.629835Z  WARN niri::backend::tty: error doing early import: Error::DeviceMissing
May 08 14:31:59 polaris-nix niri[488388]: 2026-05-08T18:31:59.259969Z  WARN niri::handlers::layer_shell: no output for new layer surface, closing
May 08 14:31:59 polaris-nix niri[488388]: 2026-05-08T18:31:59.260020Z  WARN niri::backend::tty: error doing early import: Error::DeviceMissing
May 08 14:31:59 polaris-nix niri[488388]: 2026-05-08T18:31:59.260196Z  WARN niri::backend::tty: error doing early import: Error::DeviceMissing
```

### Additional context

likely related to this error:
`MESA-LOADER: failed to open dri: /nix/store/776irwlgfb65a782cxmyk61pck460fs9-glibc-2.40-66/lib/libc.so.6: version 'GLIBC_ABI_GNU2_TLS' not found (required by /nix/store/b793hmy0383vxaax7hiaslzmizzd3pmg-mesa-26.0.6/lib/libgallium-26.0.6.so) (search paths /run/opengl-driver/lib/gbm, suffix _gbm)`

possibly some weirdness with env variables given the way the `niri-session` script calls  `systemctl --user import-environment`?

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.3-zen1, NixOS, 26.05 (Yarara), 26.05.20260505.549bd84`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/h9wn92hv33sizprch7fcp16lfs1k3w5j-source`

### Notify maintainers

@sodiboo 
@getchoo 
@zimward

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
GitHub: https://github.com/NixOS/nixpkgs/issues/518280
