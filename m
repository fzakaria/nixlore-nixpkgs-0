From: "JasonWoof" <JasonWoof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rust-analyser: should export bin/rust-analyzer-proc-macro-srv
Date: Sat, 01 Aug 2026 23:24:10 +0000
Message-ID: <548257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/548257
X-GitHub-Login: JasonWoof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

I'm setting up nvim with tree-sitter and lsp and all that, and it wants both `rust-analyzer` and `rust-analyzer-proc-macro-srv` in my `$PATH`.

Let me know if I'm missing something, but I'm not finding an obvious way to get the wrapped `rust-analyzer` and also `rust-analyzer-proc-macro-srv` (which is in -unwrapped, but not in the wrapped package) in my `$PATH` at the same time.

After some tinkering, this is the best workaround I've found to make nvim happy:

`environment.systemPackages = with pkgs; [cargo rustc rust-analyzer (linkFarm "rust-analyzer-proc-macro-srv" [{name = "bin/rust-analyzer-proc-macro-srv"; path = "${rust-analyzer-unwrapped}/bin/rust-analyzer-proc-macro-srv";}])]`

I'm not sure how this should be solved, but my guess is that the `rust-analyzer` package should export `bin/rust-analyzer-proc-macro-sr`

### Steps to reproduce

`nix shell 'nixpkgs#rust-analyzer' --command rust-analyzer-proc-macro-srv`

or install these for nvim:

```lang=nix
    environment.systemPackages = with pkgs; [
        cargo rustc rust-analyzer
    ];
```

enable rust LSP in your `~/.config/init.lua`:

```lang=lua
vim.lsp.enable('rust_analyzer')
```

and edit `lib.rs` with this in it:

```lang=rust
use wasm_bindgen::prelude::*;

#[wasm_bindgen]
pub fn greet(name: &str) -> String {
    format!("Hello, {}!", name)
}
```

### Expected behaviour

My expectation is that it should be easy to install the dependencies for the rust LSP so I can edit files without large sections of it getting underlined due to missing deps. I'm assuming the solution to that is to get both those binaries in '$PATH'.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.5, NixOS, 26.05 (Yarara), 26.05.20260731.5b4f72e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/86byf0qaz7f0vgj7x4km4zc9q446skd0-source`

### Notify maintainers

@oxalica

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/548257
