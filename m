From: "behrangsa" <behrangsa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: input-fonts: shell-init: error retrieving current directory: getcwd: cannot access parent directories: No such file or directory
Date: Tue, 13 Jan 2026 17:43:28 +0000
Message-ID: <479759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/479759
X-GitHub-Login: behrangsa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

When I add `input-fonts` to the fonts to be installed on my system, in `configuration.nix`:

```nix
  fonts.packages = with pkgs; [
   input-fonts
  ];
```

and run `sudo nixos-rebuild switch`, the installation log shows this error, without failing the installation:

```
Dumping 'GSUB' table...
shell-init: error retrieving current directory: getcwd: cannot access parent directories: No such file or directory
Compiling "/nix/store/dspy1a7my14njvhd0sfjsk761i1cv9nd-input-fonts-1.2/Input_Fonts/InputSans/InputSansCondensed/InputSansCondensed-Black.ttx" to "/nix/store/dspy1a7my14njvhd0sfjsk761i1cv9nd-input-fonts-1.2/Input_Fonts/InputSans/InputSansCondensed/InputSansCondensed-Black.ttf"...
Parsing 'GlyphOrder' table...
Parsing 'head' table...
Parsing 'hhea' table...
Parsing 'maxp' table...
Parsing 'OS/2' table...
Parsing 'hmtx' table...
Parsing 'cmap' table...
Parsing 'fpgm' table...
Parsing 'prep' table...
Parsing 'cvt ' table...
Parsing 'loca' table...
Parsing 'glyf' table...
Parsing 'name' table...
Parsing 'post' table...
Parsing 'gasp' table...
Parsing 'GPOS' table...
Parsing 'GSUB' table...
shell-init: error retrieving current directory: getcwd: cannot access parent directories: No such file or directory
shell-init: error retrieving current directory: getcwd: cannot access parent directories: No such file or directory
shell-init: error retrieving current directory: getcwd: cannot access parent directories: No such file or directory
Dumping "/nix/store/dspy1a7my14njvhd0sfjsk761i1cv9nd-input-fonts-1.2/Input_Fonts/InputSans/InputSansCondensed/InputSansCondensed-ExtraLight.ttf" to "/nix/store/dspy1a7my14njvhd0sfjsk761i1cv9nd-input-fonts-1.2/Input_Fonts/InputSans/InputSansCondensed/InputSansCondensed-ExtraLight.ttx"...
```

### Steps to reproduce

1. Add `input-fonts` to fonts.packages

```nix
fonts.packages = with pkgs; [
 input-fonts
];
```

2. Run `sudo nixos-rebuild switch`

### Expected behaviour

No `shell-init: error retrieving current directory: getcwd: cannot access parent directories: No such file or directory` appearing in installation logs

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.63, NixOS, 25.11 (Xantusia), 25.11.3695.d03088749a11`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos-25.11"`
 - nixpkgs: `/nix/store/vxz0kx0crh7k4mp2zcrjihb8myj4a9h2-nixos-25.11/nixos`

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/479759
