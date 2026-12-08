From: "nipsy" <nipsy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: linux-firmware: rtw89 firmware broken under 7.3.8 kernel using rtw89_8852ce
Date: Tue, 08 Dec 2026 18:15:06 +0000
Message-ID: <599519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599519
X-GitHub-Login: nipsy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Describe the bug

Problem has been reported upstream starting at: https://lore.kernel.org/linux-wireless/P7cz2aH----9@tuta.io/

Looking through the wireless list, it seems a fix is still pending currently.  Mostly reporting this just for awareness on this end.

### Steps to reproduce

Upgrade to 7.3 kernel.

### Expected behaviour

The network driver should work at least somewhat reliably.

### Relevant log output

```console
Dec 08 09:53:30 caladan.bitgnome.net kernel: rtw89_8852ce 0000:0f:00.0: FW status = 0x2a001228
Dec 08 09:53:30 caladan.bitgnome.net kernel: rtw89_8852ce 0000:0f:00.0: FW BADADDR = 0x0
Dec 08 09:53:30 caladan.bitgnome.net kernel: rtw89_8852ce 0000:0f:00.0: FW EPC/RA = 0x20148bb2
Dec 08 09:53:30 caladan.bitgnome.net kernel: rtw89_8852ce 0000:0f:00.0: FW MISC = 0x0
Dec 08 09:53:30 caladan.bitgnome.net kernel: rtw89_8852ce 0000:0f:00.0: R_AX_HALT_C2H = 0x30000036
Dec 08 09:53:30 caladan.bitgnome.net kernel: rtw89_8852ce 0000:0f:00.0: R_AX_HALT_C2H_CTRL = 0x0
Dec 08 09:53:30 caladan.bitgnome.net kernel: rtw89_8852ce 0000:0f:00.0: R_AX_HALT_H2C = 0x0
Dec 08 09:53:30 caladan.bitgnome.net kernel: rtw89_8852ce 0000:0f:00.0: R_AX_HALT_H2C_CTRL = 0x0
Dec 08 09:53:30 caladan.bitgnome.net kernel: rtw89_8852ce 0000:0f:00.0: R_AX_SER_DBG_INFO = 0x0
Dec 08 09:53:30 caladan.bitgnome.net kernel: rtw89_8852ce 0000:0f:00.0: [ERR]fw PC = 0x20150b6a
Dec 08 09:53:30 caladan.bitgnome.net kernel: rtw89_8852ce 0000:0f:00.0: [ERR]fw PC = 0x20150b6a
Dec 08 09:53:30 caladan.bitgnome.net kernel: rtw89_8852ce 0000:0f:00.0: [ERR]fw PC = 0x20150b6a
Dec 08 09:53:30 caladan.bitgnome.net kernel: rtw89_8852ce 0000:0f:00.0: [ERR]fw PC = 0x20150b6a
Dec 08 09:53:30 caladan.bitgnome.net kernel: rtw89_8852ce 0000:0f:00.0: [ERR]fw PC = 0x20150b6a
Dec 08 09:53:30 caladan.bitgnome.net kernel: rtw89_8852ce 0000:0f:00.0: [ERR]fw PC = 0x20150b6a
Dec 08 09:53:30 caladan.bitgnome.net kernel: rtw89_8852ce 0000:0f:00.0: [ERR]fw PC = 0x20150b6a
Dec 08 09:53:30 caladan.bitgnome.net kernel: rtw89_8852ce 0000:0f:00.0: [ERR]fw PC = 0x20150b6a
Dec 08 09:53:30 caladan.bitgnome.net kernel: rtw89_8852ce 0000:0f:00.0: [ERR]fw PC = 0x20150b6a
Dec 08 09:53:30 caladan.bitgnome.net kernel: rtw89_8852ce 0000:0f:00.0: [ERR]fw PC = 0x20150b6a
Dec 08 09:53:30 caladan.bitgnome.net kernel: rtw89_8852ce 0000:0f:00.0: [ERR]fw PC = 0x20150b6a
Dec 08 09:53:30 caladan.bitgnome.net kernel: rtw89_8852ce 0000:0f:00.0: [ERR]fw PC = 0x20150b6a
Dec 08 09:53:30 caladan.bitgnome.net kernel: rtw89_8852ce 0000:0f:00.0: [ERR]fw PC = 0x20150b6a
Dec 08 09:53:30 caladan.bitgnome.net kernel: rtw89_8852ce 0000:0f:00.0: [ERR]fw PC = 0x20150b6a
Dec 08 09:53:30 caladan.bitgnome.net kernel: rtw89_8852ce 0000:0f:00.0: [ERR]fw PC = 0x20150b6a
Dec 08 09:53:30 caladan.bitgnome.net kernel: rtw89_8852ce 0000:0f:00.0: SER catches error: 0x4000
Dec 08 09:53:30 caladan.bitgnome.net kernel: rtw89_8852ce 0000:0f:00.0: firmware failed to ack for leaving ps mode
Dec 08 09:53:30 caladan.bitgnome.net kernel: rtw89_8852ce 0000:0f:00.0: SER catches error: 0x4000
Dec 08 09:53:30 caladan.bitgnome.net kernel: rtw89_8852ce 0000:0f:00.0: c2h reg timeout
Dec 08 09:53:30 caladan.bitgnome.net kernel: rtw89_8852ce 0000:0f:00.0: rtw89: failed to leave lps state
Dec 08 09:53:30 caladan.bitgnome.net kernel: ieee80211 phy0: Hardware restart was requested
```

### System metadata

This is from my currently stable kernel, same OS otherwise:

```
# nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.15, NixOS, 27.05 (Axolotl), 27.05.20261201.c555305`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/59pnz1gpkii5dk7yqicznp9b4rxcnp63-source`
```

### Notify maintainers

@fpletz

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
GitHub: https://github.com/NixOS/nixpkgs/issues/599519
