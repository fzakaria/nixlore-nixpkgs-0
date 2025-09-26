From: "kwinz" <kwinz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ccache: Ability to set `max_size`, cache `sloppiness`, and other parameters with `extraConfig`
Date: Fri, 26 Sep 2025 13:45:39 +0000
Message-ID: <446353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/446353
X-GitHub-Login: kwinz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

I have successfully overriden my Linux `baseKernel` so it's being built with CCACHE.

Howere I am running out of space with everything that I am building, 5GB of ccache size is not enough for me. I am also having a poor hitrate, so I want to tune my cache `sloppiness`.

Unfortunately right now there seems to be no way to set those parameters with [the current ccache options](https://search.nixos.org/options?channel=unstable&show=programs.ccache.group&query=programs.ccache).


I have tried to set the size directly via `/etc/ccache.conf` config file:
```
  environment.etc."ccache.conf".text = ''
    max_size = 20G
  '';
```

or with overrides such as

```
nixpkgs.overlays = [
  (self: super: {
    ccacheWrapper = super.ccacheWrapper.override {
      extraConfig = ''
export CCACHE_MAXSIZE=20G
...'';
];
```

But this is error prone, and not successful, as

```
sudo /nix/store/zkkxwl2sq6r4drnrng91f1xi5n5j3sm6-ccache-4.11.3/bin/ccache -p
[..]
(default) max_size = 5.0 GiB
```

Please make a new feature where you offer
* `max_size`,
* `sloppiness`,
* `extraConfig`

as options for `programs.ccache` in the `configuration.nix`.


### Steps to reproduce

Try to set parameters via nix configuration. Parameters don't exist.

Manually overriding is error prone and doesn't work for me with my ability.

### Expected behaviour

`programs.ccache` has options `max_size`,  `sloppiness`, and  `extraConfig`

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.43-bisect, NixOS, 25.05 (Warbler), 25.05.20250904.fe83bbd`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/7xjjbj14r58g4k9iihcrb9r6j6ib9mi2-source`

### Notify maintainers

@kira-bruneau @r-burns 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/446353
