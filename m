From: "pvgoran" <pvgoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-install: Fails when multiple 'nixos*' channels exist
Date: Sat, 20 Dec 2025 10:49:05 +0000
Message-ID: <472670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/472670
X-GitHub-Login: pvgoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

nixos-install fails with "error: path '...' is not a valid store path" if there are multiple 'nixos*' channels (for example, `nixos` and `nixos-24.11`) and `--channel` is not specified in the command line.

### Steps to reproduce

```
nix-channel add https://nixos.org/channels/nixos-25.11 nixos
nix-channel add https://nixos.org/channels/nixos-24.11 nixos-24.11
mkdir -p /_root/etc/nixos
cp /etc/nixos/configuration.nix /_root/etc/nixos/
nixos-install --no-bootloader --no-root-passwd --root /_root
```

### Expected behaviour

nixos-install completes successfully.

### Screenshots

_No response_

### Relevant log output

```console
$ nixos-install --no-bootloader --no-root-passwd --root /_root
copying channel...
error: path '1j3rr02wz68qvwz0ajl6lzxn512avxlq-nixos-24.11-24.11
       ' is not a valid store path: name 'nixos-24.11-24.11
       ' contains illegal character '
       '
```

### Additional context

The failure happens because `nixos-install` determines the channel path in the following way:

```
channelPath="$(nix-env -p /nix/var/nix/profiles/per-user/root/channels -q nixos --no-name --out-path 2>/dev/null || echo -n "")"
```

`nix-env -q` apparently treats channel names like `nixos-24.11` as "name is `nixos`, version is `24.11`" (probably even more complicated, but the principle is the same), and finds all channels whose "name" component is `nixos`. That is, both `nixos` and `nixos-24.11` are found and listed, rather than just `nixos`. `nixos-install` doesn't expect multiple lines of output from `nix-env -q`, and `channelPath` gets assigned the path of the first found channel with the trailing `\n`, which subsequently causes the observed failure.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.60, NixOS, 25.11 (Xantusia), 25.11.1056.d9bc5c7dceb3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos-24.11-24.11, nixos-25.11"`
 - nixpkgs: `/nix/store/kms1ymkz63ijkfjnl6803dx2mynmdwji-nixos-25.11/nixos`


### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/472670
