From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/networking: Wake on WLAN requires manual enabling after every boot
Date: Sun, 15 Mar 2026 18:35:38 +0000
Message-ID: <500173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/500173
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

See below.

### Steps to reproduce

1. Configure WoWLAN for wireless interface:

   ```nix
   {
     config.networking = {
       firewall.allowedUDPPorts = [9];
       interfaces.wlo1.wakeOnLan.enable = true;
     };
   }
   ```
2. Deploy & reboot the machine with the above configuration
3. Verify that `iw phy phy0 wowlan show` says "WoWLAN is disabled."

### Expected behaviour

```console
❯ iw phy phy0 wowlan show
WoWLAN is enabled:
 * wake up on disconnect
 * wake up on magic packet
```

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

Workaround: `sudo iw phy phy0 wowlan enable magic-packet disconnect` after every boot

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.16, NixOS, 26.05 (Yarara), 26.05.20260312.fe416aa`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - channels(root): `""`
 - nixpkgs: `/nix/store/mwcrzj9jvaynxp7qdv6cijl2sid61bbk-source`

### Notify maintainers

@rnhmjoj

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/500173
