From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] vimPlugins: strictly enforce only overrides in `overrides.nix`
Date: Sun, 31 Aug 2025 14:08:12 +0000
Message-ID: <438906.rc2312476967@nixpkgs.nixlore.dev>
In-Reply-To: <438906@nixpkgs.nixlore.dev>
References: <438906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438906#discussion_r2312476967
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/non-generated/ssr/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/ssr/default.nix
> @@ -0,0 +1,6 @@
> +{
> +  vimPlugins,
> +}:
> +vimPlugins.ssr-nvim.overrideAttrs {

Q: is it intended that `vimPlugins.ssr` overrides `vimPlugins.ssr-nvim`?

At first glance, it looks like the override may have been missed when renaming the plugin.

Should this PR "fix" that by renaming `ssr` and adding an alias?
