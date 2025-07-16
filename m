From: "BryceBeagle" <BryceBeagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/pam/gdm-password: Unable to set `pam` `failDelay` for `gdm-password`
Date: Wed, 16 Jul 2025 16:11:54 +0000
Message-ID: <425827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425827
X-GitHub-Login: BryceBeagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Setting `failDelay` for the `gdm-password` service does nothing.

### Steps to reproduce

Setting
```nix
security.pam.services.gdm-password = {
  nodelay = true;
  failDelay = {
    enable = true;
    delay = 500000;
  };
};
```
does not change the `pam` file:
```shell
# /etc/pam.d/gdm-password 
auth      substack      login
account   include       login
password  substack      login
session   include       login
```
Using a similar config for `security.pam.services.sudo` _does_ set the configuration properly:
```shell
# /etc/pam.d/sudo
...
auth optional /nix/store/6r4zqb04fq5l5l4zghq76wvcpz7dwd35-linux-pam-1.6.1/lib/security/pam_faildelay.so delay=500000 # faildelay (order 12500)
...
```
### Expected behaviour

Setting the configuration should result in a shorter `failDelay` for incorrect GDM login attempts

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

I _think_ this is because `security.pam.services.gdm-password.text` is set [here](https://github.com/NixOS/nixpkgs/blob/792fafb61ffed391d27d67796e26e03c96e37ff6/nixos/modules/services/display-managers/gdm.nix#L371-L376) and it's taking precedence.
```nix
gdm-password.text = ''
  auth      substack      login
  account   include       login
  password  substack      login
  session   include       login
'';
```
Perhaps `pam.services.<name>` should merge `.text` with other config, or the `gdm` config should use something other then `.text`, or if using both should be an error.

### System metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.35, NixOS, 25.11 (Xantusia), 25.11.20250704.5c724ed`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/cd7fkv2r1nflz758r8bsnqfvkq7f72wj-source`
```
### Notify maintainers

@Majiir

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/425827
