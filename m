From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: vimPlugins.nvim-spectre
Date: Tue, 09 Dec 2025 13:48:00 +0000
Message-ID: <464899.c3632365108@nixpkgs.nixlore.dev>
In-Reply-To: <464899@nixpkgs.nixlore.dev>
References: <464899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/464899#issuecomment-3632365108
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was just about to comment on #468860, when I found this issue. I added that `.cargo/config.toml` file in spectre (https://github.com/NixOS/nixpkgs/pull/314639), so it definitely used to work.

> I am reasonably confident that [#435278](https://github.com/NixOS/nixpkgs/pull/435278) is responsible, but I don't quite understand why.

It looks like RUSTFLAGS used to not get set (unless `stdenv.hostPlatform.isDarwin && buildType == "debug")`, and I think setting env variables overrides the file config. You can try this yourself by building nvim-spectre/spectre_oxi locally with `RUSTFLAGS="" cargo build` vs `cargo build`. Only the latter works, and checking nix repl, `pkgs.vimPlugins.nvim-spectre.passthru.spectre_oxi.drvAttrs.RUSTFLAGS` is indeed set to `""`

It seems like https://github.com/NixOS/nixpkgs/pull/464707 will fix this.
