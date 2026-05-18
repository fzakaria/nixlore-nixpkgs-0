From: "non-bin" <non-bin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bluetooth: broken by unrelated commit
Date: Mon, 18 May 2026 10:43:12 +0000
Message-ID: <521528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/521528
X-GitHub-Login: non-bin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Bluetooth seems to have been broken by [this commit](https://github.com/NixOS/nixpkgs/compare/cfd61f84d3474d0d032e969d6d414d76e791ce80...e93bd80765e2397740d919a135afba321fb673c4) updating `dwproton`, which makes no sense at all.

On `cfd61f84`:
```console
$ bluetoothctl
[bluetoothctl]> scan on
No default controller available

$ sudo dmesg | grep -i bluetooth
[    6.077902] Bluetooth: Core ver 2.22
[    6.077924] NET: Registered PF_BLUETOOTH protocol family
[    6.077925] Bluetooth: HCI device and connection manager initialized
[    6.077930] Bluetooth: HCI socket layer initialized
[    6.077933] Bluetooth: L2CAP socket layer initialized
[    6.077940] Bluetooth: SCO socket layer initialized
[    6.099734] Bluetooth: hci0: HW/SW Version: 0x008a008a, Build Time: 20260224103448
[    6.239444] Bluetooth: hci0: Failed to send wmt func ctrl (-22)
[    6.240854] Bluetooth: hci0: HCI Enhanced Setup Synchronous Connection command is advertised, but not supported.
[    6.654537] Bluetooth: BNEP (Ethernet Emulation) ver 1.3
[    6.654546] Bluetooth: BNEP socket layer initialized
```

On `e93bd807`:
```console
$ bluetoothctl
[NEW] Media /org/bluez/hci0
        SupportedUUIDs: 0000110a-0000-1000-8000-00805f9b34fb
        SupportedUUIDs: 0000110b-0000-1000-8000-00805f9b34fb
Agent registered
[CHG] Controller 2C:9C:58:EB:9A:D8 Pairable: yes
hci0 new_settings: powered bondable ssp br/edr le secure-conn wide-band-speech cis-central cis-peripheral iso-broadcaster sync-receiver ll-privacy past-sender past-receiver
[bluetoothctl]> scan on
SetDiscoveryFilter success
Discovery started
...
$ sudo dmesg | grep -i bluetooth
[    6.163129] Bluetooth: Core ver 2.22
[    6.163142] NET: Registered PF_BLUETOOTH protocol family
[    6.163144] Bluetooth: HCI device and connection manager initialized
[    6.163147] Bluetooth: HCI socket layer initialized
[    6.163150] Bluetooth: L2CAP socket layer initialized
[    6.163152] Bluetooth: SCO socket layer initialized
[    6.183143] Bluetooth: hci0: HW/SW Version: 0x008a008a, Build Time: 20260224103448
[    6.384140] Bluetooth: hci0: Device setup in 199720 usecs
[    6.384147] Bluetooth: hci0: HCI Enhanced Setup Synchronous Connection command is advertised, but not supported.
[    6.714829] Bluetooth: BNEP (Ethernet Emulation) ver 1.3
[    6.714840] Bluetooth: BNEP socket layer initialized
[    6.717284] Bluetooth: MGMT ver 1.23
[    9.871190] Bluetooth: RFCOMM TTY layer initialized
[    9.871196] Bluetooth: RFCOMM socket layer initialized
[    9.871199] Bluetooth: RFCOMM ver 1.11
```

### Steps to reproduce

I haven't investigated yet, I'll try to narrow it down but all that comes up when I search my dotfiles for "blue" is this:

```nix
# home.nix
home.packages = with pkgs; [ blueman ];

# os.nix
hardware.bluetooth = {
  enable = true;
  powerOnBoot = true;
};
```

### Expected behaviour

not that

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.6, NixOS, 26.05 (Yarara), 26.05.20260514.e93bd80`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/k39bj48qffcg10pan3yvh64378gw5l4v-source`

### Notify maintainers

Neither Blueman, nor Bluez have any maintainers listed, so I guess @Renna42  of dwproton get a ping :P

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
GitHub: https://github.com/NixOS/nixpkgs/issues/521528
