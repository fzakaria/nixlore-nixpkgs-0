From: "HexoKnight" <HexoKnight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.*: ensure `passthru.vimPlugin = true`
Date: Sat, 06 Jun 2026 22:49:42 +0000
Message-ID: <528883.rc3368399192@nixpkgs.nixlore.dev>
In-Reply-To: <528883.rc3368150746@nixpkgs.nixlore.dev>
References: <528883@nixpkgs.nixlore.dev> <528883.rc3368150746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528883#discussion_r3368399192
X-GitHub-Login: HexoKnight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/non-generated/notmuch-vim/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/notmuch-vim/default.nix
> @@ -1 +1,6 @@
> -{ notmuch }: notmuch.vim
> +{ notmuch }:
> +notmuch.vim.overrideAttrs (old: {

Yeah, it looks like `buildVimPlugin` creates the derivation (copying relevant vim plugin files, etc.) then calls `toVimPlugin` to turn it into a vim plugin (including adding `passthru.vimPlugin`).

Looking at existing `non-generated` plugins, `notmuch` is similar to `skim` (it provides a `vim` output) so I've used the same method of passing that into `buildVimPlugin`. `parinfer-rust` just puts vim plugin stuff in `out` so I did the same thing there.

We could separate out a `vim` output from `parinfer-rust.out` but people _might_ be relying on the plugin being in `out` so idk. On the whole, I don't think there's a clear consensus on how vim plugins should be packaged :(

Also in the midst of this I realised `notmuch` has an entirely unorthodox plugin layout `share/{vim-plugins,nvim}` but that's a separate issue and I've left it as is.
