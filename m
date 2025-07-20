From: "sodiboo" <sodiboo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/continuwuity: no way to use `DynamicUser`
Date: Sun, 20 Jul 2025 22:07:50 +0000
Message-ID: <427025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/427025
X-GitHub-Login: sodiboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

The continuwuity module has this snippet:

https://github.com/NixOS/nixpkgs/blob/c87b95e25065c028d31a94f06a62927d18763fdf/nixos/modules/services/matrix/continuwuity.nix#L219-L221

That's all good; it will allocate a dynamic user and try to give it the configured name (instead of a random/default one). Unless the user already exists.

It also creates the user by default:

https://github.com/NixOS/nixpkgs/blob/c87b95e25065c028d31a94f06a62927d18763fdf/nixos/modules/services/matrix/continuwuity.nix#L194-L204

This is strange, because it immediately negates the effects of `DynamicUser=` by default? In particular, the `matrix-conduit` module never did this, which is the one i've been using and i'm trying to upgrade from.

But i guess i can just give it a garbage name and group, which isn't allocated? Then i get `DynamicUser=`? Well, no, because it also asserts that the user is statically allocated:

https://github.com/NixOS/nixpkgs/blob/c87b95e25065c028d31a94f06a62927d18763fdf/nixos/modules/services/matrix/continuwuity.nix#L184-L191

So there is literally no way to make it use a dynamic user. ????? . Why is it configuring `DynamicUser = true`?

I would normally just open a PR to fix this, but i'm actually not sure how best to do that. If i was reviewing the original PR, i would have said to remove the assertions that the user is statically allocated, as well as not statically allocating the default user either. But i don't think just removing that is necessarily backwards-compatible now? Some care has to be taken.

### Additional context

https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html#DynamicUser=

> If a statically allocated user or group of the configured name already exists, it is used and no dynamic user/group is allocated.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.34, NixOS, 25.11 (Xantusia), 25.11.20250708.9807714`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos"`
 - channels(sodiboo): `""`
 - nixpkgs: `/nix/store/bgl6ldj5ihbwcq8p42z3a0qzgqafgk2b-source`

### Notify maintainers

@nyabinary @snaakey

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
GitHub: https://github.com/NixOS/nixpkgs/issues/427025
