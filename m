From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: plausible: `postFetch` `sed` expression doesn't edit in-place
Date: Sun, 07 Sep 2025 17:12:29 +0000
Message-ID: <440996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/440996
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Creating a bug report instead of a PR because I'm not sure what the change should be, as plausible still seemingly works fine without the sed expression being applied.
I'm pretty sure this https://github.com/NixOS/nixpkgs/blob/0b9193275da059de5d836db9aa69bf452bc8ca51/pkgs/by-name/pl/plausible/package.nix#L30-L36

should be `sed -i -e` instead, since `-ie` creates a `mix.exse` instead of editing `mix.exs` in-place.

### Steps to reproduce

`nix-build -A plausible.src && ls result/mix.exs*` to see the two outputs. `mix.exse` does have `rustler` patched out.

### Expected behaviour

I assume the `mix.exs` should actually get edited.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

Found while grepping nixpkgs because I ran into this sed gotcha myself.

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.3, NixOS, 25.11 (Xantusia), 25.11.20250827.8a6d542`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/r6g8ksyz42q28va8qjd021fwlxs010xw-source`
```

### Notify maintainers

@xanderio @blitz @snue 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/440996
