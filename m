From: "antifuchs" <antifuchs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/vmalert: instances.<name>.settings.rule somehow accepts non-existing paths
Date: Mon, 27 Apr 2026 20:21:12 +0000
Message-ID: <514178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/514178
X-GitHub-Login: antifuchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

When using non-existent store paths as vmalert rule files, the system builds (even using flakes, in pure mode) but generated systemd unit command line contains paths that don't exist. I would expect a non-existent path to cause an evaluation error, at least in pure eval mode.

### Steps to reproduce

1. Define a vmalert instance and use a file that doesn't exist:
```nix
    services.vmalert.instances.bug = {
      enable = true;
      settings =
        {
          "datasource.url" = "http://localhost:8428";
          rule = [ ./does-not-exist.yml ]; # Note this is a path literal, not a string. If you change that to "${./does-not-exist.yml}", a string with an interpolated path, the build fails as expected.
          "notifier.url" = [ "http://127.0.0.1:9093" ];
        };
    };
```

2. Build the system; build succeeds

### Expected behaviour

Build should fail

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

I'm not completely sure *how* the vmalert module manages this, maybe it's some magic in the `freeformType` that it uses? There's another weird behavior I see, which is that the unit gets restarted on every system switch, even though nothing changed. I'd guess this is due to the generated rules file.

Also note that the _way_ you reference the file matters: When using `"${./does-not-exist.yml}"` (a string with an interpolated path name) the evaluator will fail to find that file and fails the build, as it should.

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.12.68, NixOS, 26.05 (Yarara), 26.05.20260409.4c1018d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.95.1
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/asf/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/asf/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/asf/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/asf/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/m1srmdgh3bf4rd0wv0wcib7bqr9xxrwz-lix-2.95.1/share`
 - nixpkgs: `/nix/store/anvdcc2arw7kqrvwnidvhw6ypkkvws68-source`

### Notify maintainers

Sorry I can only guess at who might maintain this, but @Ma27 and @ryan4yin might be interested.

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
GitHub: https://github.com/NixOS/nixpkgs/issues/514178
