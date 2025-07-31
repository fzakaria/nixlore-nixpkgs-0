From: "janfrode" <janfrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: static-web-server: no way to order advanced options
Date: Thu, 31 Jul 2025 16:36:29 +0000
Message-ID: <429893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429893
X-GitHub-Login: janfrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

With static-web-server we're supposed to be able to configure headers like this:

```
[advanced]

[[advanced.headers]]
source = "**/*.{js,css}"
headers = { Access-Control-Allow-Origin = "*" }
```

but there doesn't seem to be any ways of configuring this with this nix-package. If we do:

```
  services.static-web-server = {
    enable = true;
    listen = "[::]:80";
    root = "/srv/www";
    configuration = {
        general = {
             directory-listing = false;
        };
        advanced = {
             headers = {
                source = "/.well-known/openpgpkey/*"; 
                headers = "{Access-Control-Allow-Origin: *}";
             };
        };
    };
  };

```

it ends up with the configuration in the wrong order, with the "headers" before the "source" option:

```
[advanced.headers]
headers = "{Access-Control-Allow-Origin: *}"
source = "/.well-known/openpgpkey/*"

[general]
directory-listing = false

```

If TOML can't handle ordering, we need to have a way of importing a raw config file section.

### Steps to reproduce

All in the above description.

### Expected behaviour

Service should work, advanced setting should be in source, header order.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

# nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.34, NixOS, 25.05 (Warbler), 25.05.804936.a676066377a2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixos-25.05, unstable"`
 - nixpkgs: `/nix/store/zlc6g9gnww4c7ab6pyl16abql29wi3df-nixos-25.05/nixos`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/429893
