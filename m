From: "chrichrichri" <chrichrichri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixpkgs/odoo: Spawning multiple workers does not work
Date: Tue, 26 Aug 2025 20:36:06 +0000
Message-ID: <437260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437260
X-GitHub-Login: chrichrichri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

Generally odoo using the `services.odoo` config works fine, thanks for making it so easy to use! But when I configure it to spawn multiple workers, this does not seem to work, see stacktrace below

### Steps to reproduce

Activate odoo with this config:

```
   services.odoo = {
    enable = true;
    package = pkgs.odoo;
    settings={
        options = {
          workers = 2;
        };
    };
   };
```

### Expected behaviour

All workers are started properly

### Screenshots

_No response_

### Relevant log output

```console
Aug 26 22:02:45 databee odoo[1954802]:   File "/nix/store/3rfmk8p293089rq87l8789iq5j8ifdpr-odoo-18.0.20250506/bin/odoo", line 2
Aug 26 22:02:45 databee odoo[1954802]:     PATH=${PATH:+':'$PATH':'}
Aug 26 22:02:45 databee odoo[1954802]:          ^
Aug 26 22:02:45 databee odoo[1954802]: SyntaxError: invalid syntax
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.0-zen1, NixOS, 25.05 (Warbler), 25.05.20250817.48f4c98`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/k8cpz9rqc5wqxc9nvc1zsimlk6w0vijd-source`

### Notify maintainers

@mkg20001
@siriobalmelli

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
GitHub: https://github.com/NixOS/nixpkgs/issues/437260
