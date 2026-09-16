From: "nacno-toporiame" <nacno-toporiame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/iwd: iwd should load pkcs8_key_parser kernel module
Date: Wed, 16 Sep 2026 20:20:49 +0000
Message-ID: <564013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/564013
X-GitHub-Login: nacno-toporiame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

With a reasonable minimal configuration, iwd cannot activate a 802.1x connection using EAP-TLS, and reports `Error loading encrypted client private key ...` to the journal.

### Steps to reproduce

1. Configure iwd using merely the NixOS module `networking.wireless.iwd.enable = true;`, and setup a connection `/var/lib/iwd/SSID.8021x` using `EAP-TLS-ClientKey`.
2. Run `iwctl station wlan0 connect SSID`, reports `Operation failed`
3. Run `modprobe pkcs8_key_parser`.
4. Repeat 2., the issue is resolved.

### Expected behaviour

On most distros, an out-of- the-box iwd installation loads the module `pkcs8_key_parser` using [a file](https://git.kernel.org/pub/scm/network/wireless/iwd.git/tree/src/pkcs8.conf) under `/etc/modules-load.d/`.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.6, NixOS, 26.11 (Zokor), 26.11.20260914.efe6f07`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/spcxcjas8xi4j1np57cmabcl0vxhsiw7-source`

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/564013
