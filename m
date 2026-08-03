From: "voronind-com" <voronind-com@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/networkmanager: wireless autoconnect not working on boot with ensureProfiles
Date: Mon, 03 Aug 2026 10:20:42 +0000
Message-ID: <548751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/548751
X-GitHub-Login: voronind-com
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

When I use plain Network Manager to connect to my wifi it autoconnects on boot with no issues. When I enable the `networking.networkmanager.ensureProfiles` option, the autoconnect on boot is no longer working. I couldn't find anything relevant in my system log, so I create this issue here. Connecting manually works fine.

My full config can be found [here](https://git.voronind.com/voronind/nix/src/commit/8744685697651f9dd3ffeca84d4566af7355d730/module/network.nix#L27-L75), but the relevant part is this:

```nix
      networking.networkmanager.ensureProfiles = {
        environmentFiles = [ "/secret/wifi.txt" ];
        profiles = {
          home-2 = {
            connection = {
              autoconnect-priority = 0;
              id = "home-2";
              type = "wifi";
            };
            ipv4 = {
              method = "auto";
            };
            ipv6 = {
              addr-gen-mode = "eui64";
              method = "auto";
            };
            wifi = {
              mode = "infrastructure";
              ssid = "home-6";
            };
            wifi-security = {
              key-mgmt = "wpa-psk";
              psk = "$home";
            };
          };
...
```

### Steps to reproduce

1. Use the `ensureProfiles` config with an `environmentFiles` option
2. Reboot
3. Wireless not connected on boot

### Expected behaviour

Autoconnect working on boot, just like when using NetworkManager without `ensureProfiles`.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.38, NixOS, 26.05 (Yarara), 26.05.20260707.0ad6f47`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/7blcfay1hap81n2bc9j4d8b1cxrvng50-source`

### Notify maintainers

@Janik-Haag 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/548751
