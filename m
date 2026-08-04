From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: harmful `jq`/`sponge` for VS Code extensions
Date: Tue, 04 Aug 2026 04:41:26 +0000
Message-ID: <548951.c5174691197@nixpkgs.nixlore.dev>
In-Reply-To: <548951@nixpkgs.nixlore.dev>
References: <548951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/548951#issuecomment-5174691197
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, so, here's the long version. (Sorry for the delay, it took me a while to write all this up.)

For context, I originally opened #429239 because I hit this issue in an actual project I was working on: I had a certain version of Prettier in my project's `package.json` / `yarn.lock` / `node_modules`, and before I started using Nix, the Prettier VS Code extension just used that same Prettier version. But then once I switched to managing my VS Code extensions with Nix, suddenly my editor was formatting files differently from how my CI was formatting them. It turned out that this was because Nixpkgs was modifying the default value for the `prettier.prettierPath` setting in `package.json`, which the extension then gave higher priority because it thought that meant I was manually setting it in my VS Code `settings.json`. So that's the kind of bug I'm hoping to prevent.

To clarify: I am _not_ suggesting that we simply _remove_ these `package.json` modification scripts and call it a day. That worked for the Prettier extension only as a special case. In the general case, we need to replace it with something that serves the same purpose of providing the binary by default, but doesn't have the same pitfalls of messing up the resolution order.

Now, regarding your specific packages... (disclaimer: all the writing here is my own but I did get Claude to help me come up with code examples)

## `chrischinchilla.vscode-pandoc`

As an example, let's say you're dusting off an old flake that's still on the NixOS 24.11 release.

In your `flake.nix` you have a dev shell providing the `pandoc` and `texliveSmall` packages.
```nix
{
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-24.11";
  outputs =
    { nixpkgs, ... }:
    let
      systems = [
        "x86_64-linux"
        "aarch64-linux"
        "aarch64-darwin"
      ];
      forAllSystems = f: nixpkgs.lib.genAttrs systems (system: f nixpkgs.legacyPackages.${system});
    in
    {
      devShells = forAllSystems (pkgs: {
        default = pkgs.mkShell {
          packages = [
            pkgs.pandoc
            pkgs.texliveSmall
          ];
        };
      });
    };
}
```
You have a template:
```sh
pandoc -D latex > template.tex
```
In your `.vscode/settings.json` for the project, you tell the VS Code extension to use that template:
```jsonc
{ "pandoc.pdfOptString": "--template=template.tex" }
```
You also have an image:
```sh
magick -size 400x200 plasma: image.png
```
And you have an `example.md` file referencing that image:
```md
![this is alt text](image.png)
```
If you have the direnv VS Code extension, and you have version 0.7.3 of `chrischinchilla.vscode-pandoc` directly from the VS Code Marketplace, you can do **Pandoc Render**, select "pdf", and it'll generate an `example.pdf` file and open it in your web browser.

If you instead have `vscode-extensions.chrischinchilla.vscode-pandoc` from, e.g., a5cbcfe954791221bfffe2307f7d1a1bf61a871e, you'll get two popups with a pdflatex error message, because the modified extension is choosing its own pinned pandoc version over the one from the project's dev shell:

> Error producing PDF. ! Undefined control sequence. l.73 \pandocbounded

One option to fix this is, instead of putting the fallback pandoc binary into `package.json`, patch the extension's resolution logic and put it directly into there:

- #549024

## `reditorsupport.r`

This one is actually just broken in Nixpkgs currently.

Let's say you have a `flake.nix` with the `languageserver` and `data_table` R packages in its dev shell.
```nix
{
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/a5cbcfe954791221bfffe2307f7d1a1bf61a871e";
  outputs =
    { nixpkgs, ... }:
    let
      systems = [
        "x86_64-linux"
        "aarch64-linux"
        "aarch64-darwin"
      ];
      forAllSystems = f: nixpkgs.lib.genAttrs systems (system: f nixpkgs.legacyPackages.${system});
    in
    {
      devShells = forAllSystems (pkgs: {
        default = pkgs.mkShell {
          packages = [
            (pkgs.rWrapper.override {
              packages = with pkgs.rPackages; [
                languageserver
                data_table
              ];
            })
          ];
        };
      });
    };
}
```
You have an `example.R` file:
```R
library(data.table)

dt <- data.table(x = 1:3, y = c("a", "b", "c"))
print(dt[x > 1])
```
If you have the direnv VS Code extension, and you have versions 0.1.4 and 2.8.8 of `reditorsupport.r-syntax` and `reditorsupport.r` (respectively) directly from the VS Code Marketplace, you can **Go to Definition** on the symbols in that file.

If you instead have `vscode-extensions.reditorsupport.r-syntax` and `vscode-extensions.reditorsupport.r` from, e.g., a5cbcfe954791221bfffe2307f7d1a1bf61a871e, you'll get this error popup:

> R package {languageserver} is required to enable R language service features such as code completion, function signature, find references, etc. Do you want to install it?

This extension would be a bit more annoying to build from source than the other one. For this _particular_ extension, though, we can use a trick to save ourselves some effort. The extension's own fallback [only looks on `PATH`](https://github.com/REditorSupport/vscode-R/blob/v2.8.8/src/util.ts#L106-L112), so we can just wrap binaries in a shell script that checks `PATH` first:

- #549025

---

As you mentioned in #452721, both of the approaches I linked to above have tradeoffs: specifically, they make the Nix packaging code for these VS Code extensions longer and more complicated. You're the package maintainer so ultimately it's up to you.
