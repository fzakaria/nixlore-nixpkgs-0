From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.hurl-nvim: install grammar
Date: Thu, 11 Dec 2025 16:44:28 +0000
Message-ID: <469912.rc2611315301@nixpkgs.nixlore.dev>
In-Reply-To: <469912.patch.7ff339946917@nixpkgs.nixlore.dev>
References: <469912@nixpkgs.nixlore.dev> <469912.patch.7ff339946917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469912#discussion_r2611315301
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -1481,7 +1481,7 @@ assertNoAdditions {
>    hurl-nvim = super.hurl-nvim.overrideAttrs {
>      dependencies = with self; [
>        nui-nvim
> -      nvim-treesitter
> +      (nvim-treesitter.withPlugins (p: [ p.hurl ]))

```suggestion
      nvim-treesitter
      nvim-treesitter-parsers.hurl
```

Is it available this way? I believe that's how we refactored to avoid polluting multiple copies of `nvim-treesitter`
