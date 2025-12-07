From: "affhp" <affhp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/nginx: `recommendedTlsSettings` makes `nginx` failed to start when `openssl` was overriden by `libressl`
Date: Sun, 07 Dec 2025 17:16:39 +0000
Message-ID: <468731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/468731
X-GitHub-Login: affhp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

I use nginxMainline with openssl overriden by libressl, according to nixos wiki:
https://wiki.nixos.org/wiki/Nginx#Replace_dependencies_like_openssl

Today I update to 25.11 it broke my nginx with error in journalctl:
```
nginx: [emerg] "ssl_conf_command" directive is not supported on this platform in /nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-nginx.conf:21
nginx: configuration file /nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-nginx.conf test failed
```
After throughout testing (using imports = [ ] and disabledMoudles = [ ]), I can confirmed it was only caused by this commit:

https://github.com/NixOS/nixpkgs/commit/2d88be7007c747c88e4c26e2ceb28d632e8b0a23

After commenting this line `ssl_conf_command Groups "X25519MLKEM768:X25519:P-256:P-384";`, nginx start fine.

### Steps to reproduce

```nix
nixpkgs.overlays = [ 
   (final: prev: { 
        nginxMainline = prev.nginxMainline.override { openssl = prev.libressl; }; 
    } ) 
];
services.nginx = {
  enable = true;
  package = pkgs.nginxMainline;
  recommendedTlsSettings = true;
  ...
};
```

### Expected behaviour

nginx succussfully launch

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.56-hardened1, NixOS, 25.11 (Xantusia), 25.11.20251204.c97c47f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"home-manager-23.11.tar.gz, nixos-23.11, nixos-unstable"`

### Notify maintainers

@mweinelt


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
GitHub: https://github.com/NixOS/nixpkgs/issues/468731
