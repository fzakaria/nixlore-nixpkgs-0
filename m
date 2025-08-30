From: "tjkeller-xyz" <tjkeller-xyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Neovim: desktop entry is broken when trying to open files in graphical file manager
Date: Sat, 30 Aug 2025 22:02:21 +0000
Message-ID: <438730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/438730
X-GitHub-Login: tjkeller-xyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

When trying to open a text file with neovim's desktop entry (such as from a graphical file manager), it attempts to open the file with quotes wrapped around the file name

### Steps to reproduce

Attempt to open a text file in a graphical text editor with neovim

### Expected behaviour

the file should open in neovim

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

This override fixes the issue:
```
final: prev: {
	neovim = prev.neovim.overrideAttrs (finalAttrs: previousAttrs: {
		postBuild = previousAttrs.postBuild + ''
			substituteInPlace $out/share/applications/nvim.desktop \
				--replace-fail 'Exec=nvim "%F"' 'Exec=nvim %F'
		'';
	});
}
```

The problem occurs because the `Exec=` has its `%F` parameter wrapped in quotes.

I have no idea where this is added, neovim's upstream nvim.desktop is correct.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.30, NixOS, 25.05 (Warbler), 25.05.20250525.7c43f08`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/vj980b72z6zb0yg6v0a7nzc9rcww3jmn-source`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/438730
