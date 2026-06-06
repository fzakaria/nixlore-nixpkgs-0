From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.*: ensure `passthru.vimPlugin = true`
Date: Sat, 06 Jun 2026 19:59:18 +0000
Message-ID: <528883.rc3368150746@nixpkgs.nixlore.dev>
In-Reply-To: <528883.patch.3cf8ae56a23a@nixpkgs.nixlore.dev>
References: <528883@nixpkgs.nixlore.dev> <528883.patch.3cf8ae56a23a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528883#discussion_r3368150746
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/non-generated/notmuch-vim/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/notmuch-vim/default.nix
> @@ -1 +1,6 @@
> -{ notmuch }: notmuch.vim
> +{ notmuch }:
> +notmuch.vim.overrideAttrs (old: {

For some weird reason we have `buildVimPlugin` and `toVimPlugin`, both of them should be called. I assume the former function sets `passthru.vimPlugin` and those `non-generated` packages probably don't call both

I cannot verify this right now (writing this from my phone), but if it is true, you should fix packages directly instead of changing them in the `non-generated` folder

Can you look into it please?
