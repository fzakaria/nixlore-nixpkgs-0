From: "arsylum" <arsylum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_Request:_libinput_1.29.2_=E2=86=92_1.31.1?=
Date: Fri, 01 May 2026 22:16:56 +0000
Message-ID: <515638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/515638
X-GitHub-Login: arsylum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Package name

libinput

### Upstream version

1.31.1

### Nixpkgs version

1.29.2

### Changelog

https://gitlab.freedesktop.org/libinput/libinput/-/releases

### Additional context

I successfully built libinput 1.31.1 on my NixOS system with this overlay:
```nix
(final: prev: {
      libinput = let
          version = "1.31.1";
        in prev.libinput.overrideAttrs (old: {
        version = version;
        patches = []; # might break stuff!
        src = pkgs.fetchFromGitLab {
          domain = "gitlab.freedesktop.org";
          owner = "libinput";
          repo = "libinput";
          rev = version;
          hash = "sha256-9Ko97vJyo4a9NUF7omqHTwzVV02sJ2EqpDIh+nPeLwk=";
        };
        nativeBuildInputs = with pkgs;[
          pkg-config
          meson
          ninja
          udevCheckHook
          lua5_4
        ];
      });
    })
```
3 changes:
* different version and hash, obviously
* `./udev-absolute-path.patch` is incompatible with the latest source and makes the build fail, so I just removed it (*but I'm not sure what it does in the first place..*)
* compile failed because of missing lua, so I added `lua5_4` to the nativeBuildInputs

I'm relatively new to nixOS and this is more or less a try and error poke in the dark kind of approach, so obviously I don't feel confident to open a PR. Despite that, after a very long rebuild of plasma & Co, everything seems to just work without issues on my system.

*My actuall hope was to get 3 finger drag working, but I now realize it is simply not supported to configure in current KDE/Plasma.*

### Notify maintainers

@jtojnar 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this package update does not yet exist in an [open pull request](https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+package+%28update%29%22) or in [Nixpkgs Unstable](https://search.nixos.org/packages?channel=unstable).
- [x] I assert that this is not a [duplicate of any known issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%229.needs%3A+package+%28update%29%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/515638
