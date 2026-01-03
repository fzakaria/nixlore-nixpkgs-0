From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovimUtils.makeVimPackageInfo: to help deal with plugin dependencies
Date: Sat, 03 Jan 2026 16:20:22 +0000
Message-ID: <474920.rc2659007022@nixpkgs.nixlore.dev>
In-Reply-To: <474920.rc2654304775@nixpkgs.nixlore.dev>
References: <474920@nixpkgs.nixlore.dev> <474920.rc2654304775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474920#discussion_r2659007022
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/utils.nix b/pkgs/applications/editors/neovim/utils.nix
> @@ -59,6 +59,70 @@ let
>        opt = map (x: x.plugin) pluginsPartitioned.right;
>      };
>  
> +  /**
> +    * Builds a vim package (see ':h packages') with additionnal info:
> +    - the user lua configuration (specified by user)
> +    - the advised and advised by nixpkgs in passthru.initLua)

if you mean it should be viml then you are right, this was a mistake that worringly wasn't caught by tests ^^'' I fixed it.
Turns out we can't associate a lua config to a plugin, it has to be passed already aggregated to `luaRcContent`.
Let's discuss that in another issue since users might want to have arbitrary config associated with the plugin (teal/fennel/lua) and evolving the API to keep it simple as well as retrocompatible (or breaking the API) is its own issue.
