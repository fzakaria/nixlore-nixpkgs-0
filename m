From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] vimPlugins: remove `buildVimPlugin` from overrides.nix
Date: Sat, 30 Aug 2025 20:28:08 +0000
Message-ID: <438708.rc2312095900@nixpkgs.nixlore.dev>
In-Reply-To: <438708.patch.c90c292cef02@nixpkgs.nixlore.dev>
References: <438708@nixpkgs.nixlore.dev> <438708.patch.c90c292cef02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438708#discussion_r2312095900
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -134,12 +126,12 @@
> [...]
> -  # ethersync vim plugin
> -  ethersync,
>  }:
>  self: super:
>  let
>    luaPackages = neovim-unwrapped.lua.pkgs;
> +  buildVimPlugin = throw "New plugin definitions should be done outside `overrides.nix`";
> +  buildNeoVimPlugin = throw "New plugin definitions should be done outside `overrides.nix`";

Lets add a clarifying comment so that no one thinks it is safe to "clean up" these unused variables.

EDIT: maybe even an explicit "`DO NOT REMOVE`"?

Not sure about my wording, but here's one possible suggestion:

```suggestion
  # Ensure the vim plugin builders are not used in this file.
  # If they are used, these stubs will throw.
  buildVimPlugin = throw "New plugin definitions should be done outside `overrides.nix`";
  buildNeoVimPlugin = throw "New plugin definitions should be done outside `overrides.nix`";
```
