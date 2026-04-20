From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] zellijPlugins: init
Date: Mon, 20 Apr 2026 18:38:43 +0000
Message-ID: <511825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511825
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR introduces plugins for [Zellij](https://zellij.dev).

Zellij offers a WebAssembly / WASI plugin system, allowing plugin developers to develop plugins in many different languages. Currently, I focus only on Rust plugins (the majority of them).

This PR is separated into two parts. This part only adds a few plugins, so the diff is reviewable, but there is also [`zellij-plugins-full`](https://github.com/PerchunPak/nixpkgs/tree/zellij-plugins-full) branch that contains all other plugins I packaged. There is also a [home-manager module](https://github.com/nix-community/home-manager/compare/master...PerchunPak:home-manager:zellij-plugins) (I will open a PR once this is merged) that integrates with changes here.

Most of the plugins were generated using `nix-init` on [awesome-zellij]. Excluded plugins from that list (should be packaged later anyway):
- [bar-theme-config](https://github.com/allisonhere/zellij-bar-theme-config): not a plugin, but a separate application
- [fzf-zellij](https://github.com/k-kuroguro/fzf-zellij): closed source
- [gitpod-zellij](https://github.com/ona-samples/gitpod.zellij): not a plugin, but a separate application?
- [opencode-zellij-namer](https://github.com/24601/opencode-zellij-namer): written in TypeScript, not Rust
- [theme-configurator](https://rosmur.github.io/zellij-theme-configurator/): not a plugin, but a separate application
- [yazelix](https://github.com/luccahuguet/yazelix): written in Nushell
- [zeco](https://github.com/julianbuettner/zeco): not a plugin, but a separate application?
- [zellij-load](https://github.com/Christian-Prather/zellij-load): has daemon, so that needs to be packaged too
- [zellij-vscode-toolkit](https://github.com/atoolz/zellij-vscode-toolkit): not a plugin, but a VSCode plugin
- [zellix](https://github.com/EmeraldPandaTurtle/zellix): written in Nushell
- [zj-quit](https://github.com/cristiand391/zj-quit): archived
- [zj-status-bar](https://github.com/cristiand391/zj-status-bar): archived
- [zrw](https://github.com/ivoronin/zrw): written in Go

[awesome-zellij]: https://github.com/zellij-org/awesome-zellij/blob/95fce2c02a2dcca33e4972eed3eba64d516693c9/README.md

After `nix-init`, I manually reviewed each plugin's source code to see if it uses any runtime dependencies. Those are specified in the `runtimeDeps` attribute.

Each plugin is then additionally wrapped, so that plugin's `$out` is a file and not `$out/bin/plugin.wasm`. This also changes the derivation name from cryptic `foo-static-wasm32-unknown-wasi-0.1.0` to `zellij-plugin-foo-0.1.0.wasm`.

Also, I have been daily driving this branch since 2026-03-02. Although I only use the `autolock` plugin.

### Runtime dependencies

Runtime dependencies are packages that will be used by the plugin inside a Zellij session. Those are specified in `passthru.runtimeDeps` attribute using `pkgsBuildBuild` attrset (see also [the docs on cross-compilation](https://nixos.org/manual/nixpkgs/unstable/#possible-dependency-types)).

Later, those dependencies are collected by the home-manager module and added to `$PATH` for the `zellij` binary. That required adding a wrapper around Zellij, I hope I did it right.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/511825
base-commit: 9307e02806e16e940ca00640c0d6bb1ce6aab19a
