From: "dafitt" <dafitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Improve NixOS module documentation / descriptions
Date: Mon, 09 Feb 2026 15:45:52 +0000
Message-ID: <488771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/488771
X-GitHub-Login: dafitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the problem

I was on my way on documenting my personal [modules](https://github.com/dafitt/dotfiles/tree/0ce8df596b1532b0d0dd8785dc6f79e00acf2b6d/modules) in my [dotfiles](https://github.com/dafitt/dotfiles/tree/main/modules). My idea was to add a small `meta.doc` line to every module, instead of just a comment:
```nix
meta.doc = "A module that does something.";
```
So i went, documented everything, but upon evaluation it threw me this error in my face:
```
error: A definition for option `meta.doc' is not of type `absolute path'.
```
Then I tried a workaround, without needing to make an extra file for every module:
```nix
meta.doc = builtins.toFile "doc.md" "A module that does something.";
```
And got another error:
```
       > RuntimeError: failed to render manual manual.md
       > error:
       >    failed to render manual manual.md
       >
       > caused by:
       > processing included file configuration/configuration.md
       >
       > At line 41:
       >   38 ┆
       >   39 ┆ ```{=include=} parts
       >   40 ┆ installation/installation.md
       >   41 ┃ configuration/configuration.md
       >   42 ┆ administration/running.md
       >   43 ┆ development/development.md
       >   44 ┆ ```
       >
       > caused by:
       > processing included file /nix/store/jgba06kiicpicfh3y95qdy9qn38nlwa3-doc.md
       >
       > At line 20:
       >   17 ┆ ```
       >   18 ┆
       >   19 ┆ ```{=include=} chapters
       >   20 ┃ /nix/store/jgba06kiicpicfh3y95qdy9qn38nlwa3-doc.md
       >   21 ┆ /nix/store/wlqk6hndybxjpc8kg7rgmsrc4bgglsiq-doc.md
       >   22 ┆ /nix/store/s0fhbc7p1n4yljbbf6dd8yl33rcgp1y2-doc.md
       >   23 ┆ /nix/store/7h21j6awbhjssp7h8wfk97mn8i7qhh4p-doc.md
       >
       > caused by:
       > expected title (h1) heading
       >
       > At lines 1-2:
       >    1 ┃ Enables system-wide theming.
       >    2 ┃ <https://stylix.danth.me/>
```
So now I think `meta.doc` is not the right option to add a description to my modules.

### Proposed solution

But documentation is important should be supported by the module system as easy and clean as possible.
Therefore i would like to propose two solutions that would satisfy my need:

- Add support to `meta.doc` for small descriptions with `lib.types.lines`
- Add a new option `meta.description`, intended for a smaller inline descriptions.

In [#9306](https://github.com/NixOS/nixpkgs/issues/9306#issuecomment-250070933) there was a similar proposal already:

> Maybe relying on the `meta.doc` attribute of the module, or introducing a new `meta.description` field could be a more generic way to address this?

### Notify maintainers

@nbp @roberth @ericsagnes @bjornfor @oxij @davidak

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this request is not already implemented in the latest [NixOS](https://nixos.org/manual/nixos/unstable/) or [Nixpkgs](https://nixos.org/manual/nixpkgs/unstable/) manuals.
- [x] I assert that this is not a [duplicate of an existing documentation issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%229.needs%3A+documentation%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/488771
