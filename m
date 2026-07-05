From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos-render-docs: extend admonition support
Date: Sun, 05 Jul 2026 03:37:19 +0000
Message-ID: <538502.rc3524245726@nixpkgs.nixlore.dev>
In-Reply-To: <538502.patch.858eb3b15cdf@nixpkgs.nixlore.dev>
References: <538502@nixpkgs.nixlore.dev> <538502.patch.858eb3b15cdf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538502#discussion_r3524245726
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/options.py b/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/options.py
> @@ -321,9 +321,9 @@ class CommonMarkConverter(BaseConverter[OptionsCommonMarkRenderer]):
>      _anchor_prefix: str
>  
>  
> -    def __init__(self, manpage_urls: Mapping[str, str], revision: str, anchor_style: AnchorStyle = AnchorStyle.NONE, anchor_prefix: str = ""):
> +    def __init__(self, manpage_urls: Mapping[str, str], revision: str, anchor_style: AnchorStyle = AnchorStyle.NONE, anchor_prefix: str = "", admonition_style: AdmonitionStyle = AdmonitionStyle.PLAIN):
>          super().__init__(revision)
> -        self._renderer = OptionsCommonMarkRenderer(manpage_urls)
> +        self._renderer = OptionsCommonMarkRenderer(manpage_urls, admonition_style)

This style gets lost before option descriptions render. `add_options()` always rebuilds a worker converter from `_parallel_render_prepare()`, and that tuple still only carries `(manpage_urls, revision)`, so `CommonMarkConverter(..., admonition_style=AdmonitionStyle.GFM)` renders option docs with the default `PLAIN`. Focused repro on this PR printed `**Warning:** foo` for plain, gfm, and pandoc. Please carry `admonition_style` through the worker state and add an options-level test.
