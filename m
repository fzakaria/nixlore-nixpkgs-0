From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zellijPlugins: init
Date: Thu, 23 Apr 2026 17:48:04 +0000
Message-ID: <511825.rc3132714539@nixpkgs.nixlore.dev>
In-Reply-To: <511825.rc3115497439@nixpkgs.nixlore.dev>
References: <511825@nixpkgs.nixlore.dev> <511825.rc3115497439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511825#discussion_r3132714539
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-multiplexers/tmux-plugins/tmux-fingers/default.nix b/pkgs/applications/terminal-multiplexers/tmux-plugins/tmux-fingers/default.nix

`by-name` is cool, but it only works for simple single packages.

In the case of Nushell, their plugins seem to be normal Rust packages. With Zellij, I have to wrap all plugins to avoid weird `drv.name` (`zsm-static-wasm32-unknown-wasi-0.4.1`) and ensure the plugin is a single `.wasm` file instead of `$out/bin/*.wasm` (there can be multiple wasm files, if `--bin` was not provided; this is a mistake that should be caught during the build)

So, moving Zellij plugins with the current architecture is not possible. I would either need to call wrapper manually in each plugin (`by-name/xx/xx/package.nix` calls wrapper and `by-name/xx/xx/plugin.nix` has the actual definition) or drop the plugin wrapper, which is not that great of an idea.

I don't see any advantages in migrating to `pkgs/by-name`. If there was a better way, like https://github.com/NixOS/nixpkgs/pull/482538, then I would agree. But currently, `by-name` is just not designed for our use case
