From: "yelite" <yelite@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vimPlugins.nvim-treesitter: incomplete queries for javascript/typescript
Date: Fri, 09 Jan 2026 23:03:12 +0000
Message-ID: <478561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/478561
X-GitHub-Login: yelite
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

With the recent nvim-treesitter master->main update #470883 , we now have a `nvim-treesitter-grammars` package for parsers and queries for installed grammars. Based on https://github.com/NixOS/nixpkgs/blob/45a1530683263666f42d1de4cdda328109d5a676/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix#L91-L92 for each installed grammar, it will symlink at most one query into the `nvim-treesitter-grammars` package. There are special cases, like js/ts queries, which inherit the `ecma` query (https://github.com/nvim-treesitter/nvim-treesitter/blob/2ba5ec184609a96b513bf4c53a20512d64e27f39/runtime/queries/javascript/highlights.scm#L1). The `ecma` query is just a base query with no corresponding grammar.

This means the following package will miss the `ecma` query in nvim's runtime paths. The syntax highlighting will just fail silently.
```
pkgs.vimPlugins.nvim-treesitter.withPlugins (p: [p.javascript])
```

For now, I am manually adding the `${nvim-treesitter}/runtime` to rtp
```
      {
        plugin = my-treesitter;
        config = ''vim.opt.rtp:prepend("${my-treesitter}/runtime/")'';
        type = "lua";
      }
```
in my home manager neovim config to workaround this problem.

### Steps to reproduce

use `pkgs.vimPlugins.nvim-treesitter.withPlugins (p: [p.javascript])`, open a javascript file, turn on treesitter highlight. There will be no syntax highlighting and no error message.

### Expected behaviour

the `ecma` query should be included when javascript/typescript grammar is installed

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.1.0, macOS 26.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.31.2+1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/0yj36irhwn225ywy1saz0gf5wr2ciz50-source`

### Notify maintainers

@HeitorAugustoLN @PerchunPak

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
GitHub: https://github.com/NixOS/nixpkgs/issues/478561
