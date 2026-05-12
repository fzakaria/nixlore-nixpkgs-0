From: "Merikei" <Merikei@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nrfutil: ble-sniffer cannot bootstrap wireshark plugin
Date: Tue, 12 May 2026 04:10:46 +0000
Message-ID: <519241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/519241
X-GitHub-Login: Merikei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Installing `"nrfutil-ble-sniffer"` extension does not install the Wireshark plugin in a way Wireshark can see.

`wireshark -D` shows the interface isn't found and the bootstrap command per [docs.nordicsemi.com](https://docs.nordicsemi.com/bundle/nrfutil/page/guides/installing_wireshark.html#installing-nrf-util-plugins) also fails
```
> ᴗ < nrfutil ble-sniffer bootstrap
Error: Failed to get overview of supported sniffer devices. This may indicate that something wrong with your installation.

Caused by:
    0: Failed to read directory /home/merikei/.nrfutil/share/nrfutil-ble-sniffer/firmware
    1: No such file or directory (os error 2)

•`ᴖ´• nrfutil ble-sniffer --help-extended
Error: No doc for nrfutil-ble-sniffer available at path /home/merikei/.nrfutil/share/doc/nrfutil-ble-sniffer/html/index.html

•`ᴖ´• 
```
`nrfutil device --help-extended` likewise, but
`nrfutil --help-extended` & `nrfutil completion --help-extended` both work

Capturing data works fine (`nrfutil ble-sniffer sniff --log-output=stdout --json --port /dev/ttyACM0`)

### Steps to reproduce
```nix
config.allowUnfree = true;
config.segger-jlink.acceptLicense = true;

environment.systemPackages = with pkgs; [

  wireshark

  (nrfutil.withExtensions [
    "nrfutil-ble-sniffer"
    "nrfutil-completion"
    "nrfutil-device"
  ])

  …
];

programs.wireshark = {
  enable = true;
  usbmon.enable = true;
};

users.users.merikei.extragroups = ["dialout" "wireshark" … ];
…
```
### Expected behaviour

My configuration installs Wireshark with ble-sniffer plugin (without needing to run `nrfutil ble-sniffer bootstrap`)

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

fetching path input 'path:/nix/store/43jk2n1njqk5hqb043r6rhjriav6fyb2-source'
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.87, NixOS, 25.11 (Xantusia), 25.11.20260510.8fd9daa`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.4
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/merikei/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/merikei/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/merikei/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/merikei/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/merikei/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf:/nix/store/lkgz296gqplir9ins76prsflcp9rdcpy-gnome-settings-daemon-49.1/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/04fzclc8sa1ziv056i3ljnj9qy5kabay-lix-2.93.4/share`
 - channels(root): `"nixos-23.05"`
 - nixpkgs: `/nix/store/43jk2n1njqk5hqb043r6rhjriav6fyb2-source`

### Notify maintainers

@h7x4 @ezrizhu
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
GitHub: https://github.com/NixOS/nixpkgs/issues/519241
