From: "OneDeuxTriSeiGo" <OneDeuxTriSeiGo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dyalog: download url change
Date: Mon, 16 Nov 2026 02:38:13 +0000
Message-ID: <588857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/588857
X-GitHub-Login: OneDeuxTriSeiGo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

The download URL for dyalog install packages changed and the old URL no longer exists.

Old URL: https://download.dyalog.com/download.php?file=20.0/linux_64_20.0.53963_unicode.x86_64.deb
New URL: https://dyalog.com/uploads/php/download.dyalog.com/download.php?file=20.0/linux_64_20.0.53963_unicode.x86_64.deb

### Steps to reproduce

`NIXPKGS_ALLOW_UNFREE=1 nix build --impure nixpkgs#dyalog`

### Minimal reproducer

```nix
{
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/REVISION";

  outputs =
    { nixpkgs, ... }:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
    in
    {
      packages.${system}.default = pkgs.dyalog;
    };
}
```

### Expected behaviour

Package should build instead of the fetcher failing due to timeouts.

### Screenshots

_No response_

### Relevant log output

```console
trying https://download.dyalog.com/download.php?file=20.0/linux_64_20.0.53963_unicode.x86_64.deb
curl: (6) Could not resolve host: download.dyalog.com
Warning: Problem : timeout. Retrying in 1 second. 3 retries left.
curl: (6) Could not resolve host: download.dyalog.com
Warning: Problem : timeout. Retrying in 2 seconds. 2 retries left.
curl: (6) Could not resolve host: download.dyalog.com
Warning: Problem : timeout. Retrying in 4 seconds. 1 retry left.
curl: (6) Could not resolve host: download.dyalog.com
error: cannot download linux_64_20.0.53963_unicode.x86_64.deb from any mirror
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.58.1-microsoft-standard-WSL2, NixOS, 26.11 (Zokor), 26.11.20261107.f4a03c0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - channels(root): `"nixos-25.05, nixos-wsl-25.05.tar.gz"`
 - nixpkgs: `/nix/store/02h6ym8j8qvxpjps56n9gx4gxqpg26a0-source`

### Notify maintainers

@TomaSajt @markus1189 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/588857
