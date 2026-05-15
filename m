From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovimUtils.buildNeovimPlugin: fix lua c modules
Date: Fri, 15 May 2026 09:44:00 +0000
Message-ID: <519733.rc3247297117@nixpkgs.nixlore.dev>
In-Reply-To: <519733.rc3245042513@nixpkgs.nixlore.dev>
References: <519733@nixpkgs.nixlore.dev> <519733.rc3245042513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519733#discussion_r3247297117
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/build-neovim-plugin.nix b/pkgs/applications/editors/neovim/build-neovim-plugin.nix
> @@ -28,11 +28,12 @@ let
> [...]
>      __intentionallyOverridingVersion = true;
>      rockspecVersion = old.rockspecVersion;
> -
> -    extraConfig = ''
> -      -- to create a flat hierarchy
> -      lua_modules_path = "lua"
> -    '';
> +    luarocksConfig = {

lib.recursiveUpdate is theoritcally better but more costly, and in this peculiar case, I think // is equivalent.

> @teto asked if any existing neovim plugins are broken because of this.

rather broken in absence of this PR.
