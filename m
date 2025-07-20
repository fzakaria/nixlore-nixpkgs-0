From: "Sewer56" <Sewer56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: catppuccin-papirus-folders: Build is stuck when any overrides are used. (flavor != 'mocha' && accent != 'blue')
Date: Sun, 20 Jul 2025 14:47:26 +0000
Message-ID: <426952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426952
X-GitHub-Login: Sewer56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Building `catppucin-papyrus-folders` with an override that specifies non-default theme:

```
# Icons
(catppuccin-papirus-folders.override {
  flavor = "mocha"; # (default: "mocha") or "latte", "frappe", "macchiato"
  accent = "lavender"; # (default: "blue") or other catppuccin accent colors
})
```

(Here I changed `blue` to `lavender`)
Causes a hang during the build process.

### Steps to reproduce

Using the configuration above, try a build of the system with 
```
sudo nixos-rebuild build
```

(Note: `dry-build` does not hang)
The CLI will show:

```
[1/0/10 built] building catppuccin-papirus-folders-unstable-2023-08-02 (fixupPhase): patching script interpreter paths in /nix/store/44m2z50jay3i5gpary7474cxbpc55adx-catppuccin-papirus-folders-unstable-2023-08-02
```

Checking the process list, it's trying to run the command

`find /nix/store/44m2z50jay3i5gpary7474cxbpc55adx-catppuccin-papirus-folders-unstable-2023-08-02`

but the folder does not exist- and so the build hangs during the `fixupPhase`.

### Expected behaviour

The build does not hang when changing the flavour.

### Additional context

Does not appear to be a duplicate of:
- https://github.com/NixOS/nixpkgs/issues/306394

In this case, it happens on clean builds.
I'm 2 days old, when it comes to Nix; any steps I can take to try help fix the package would be appreciated.
I've not yet figured out how to properly debug this.

### System metadata

```
this path will be fetched (0.02 MiB download, 0.06 MiB unpacked):
  /nix/store/a13rl87yjhzqrbkc4gb0mrwz2mfkivcf-stdenv-linux
copying path '/nix/store/a13rl87yjhzqrbkc4gb0mrwz2mfkivcf-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.6, NixOS, 25.11 (Xantusia), 25.11.20250719.c87b95e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/182c2qj20sfspzxcshd6p051qdx3mx5j-source`
```

### Notify maintainers

@rubyowo 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/426952
