From: "AchmadFathoni" <AchmadFathoni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/calibre-server: libraries path can't contain space.
Date: Sun, 22 Feb 2026 14:24:31 +0000
Message-ID: <493041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493041
X-GitHub-Login: AchmadFathoni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

The `calibre-server --help` states _Whenever you pass arguments to .calibre-server-wrapped that have spaces in them, enclose the arguments in quotation marks. For example: "/some path/with spaces"_. But the module `libraries` option accept only `lib.types.listOf lib.types.path` so `libraries = [ "\"/home/toni/Calibre Library\"" ];` will cause error. Remember that `~/Calibre Library` is Calibre default library path.


### Steps to reproduce

I expect this to work
```
services.calibre-server = {
  enable = true;
  auth = { enable = true; };
  extraFlags = ["--disable-use-bonjour" ];
  user = "toni";
  libraries = [ "\"/home/toni/Calibre Library\"" ];
};
```
but got `A definition for option services.calibre-server.libraries."[definition 1-entry 1]"' is not of type absolute path'.`  the current work around is to set libraries to empty and set the library path in `extraFlags`

```
services.calibre-server = {
  enable = true;
  auth = { enable = true; };
  extraFlags = [ "\"/home/toni/Calibre Library\"" "--disable-use-bonjour" ];
  user = "toni";
  libraries = [];
};
```

Other `libraries` path variation I've tried
`libraries = ["/home/toni/Calibre Library"];`
`libraries = ["/home/toni/Calibre\ Library"];`
`libraries = ["/home/toni/Calibre\\ Library"];`

### Expected behaviour

The module should be able to handle libary path with space like Calibre default make without hack.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

well if don's set library path at all, it actually also works. But I must set the user:
```
services.calibre-server = {
  enable = true;
  auth = { enable = true; };
  extraFlags = [ "--disable-use-bonjour" ];
  user = "toni";
  libraries = [];
};
```

How about we set default libraries to empty path and default user to current user and the calibre-server handle the rest? I wish I have enough skill writing nix to do it mysel

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.70, NixOS, 25.11 (Xantusia), 25.11.20260220.c217913`
 - multi-user?: `yes`


### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/493041
