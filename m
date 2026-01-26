From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yajl: add bin & dev outputs
Date: Mon, 26 Jan 2026 14:52:31 +0000
Message-ID: <482332.rc2727921022@nixpkgs.nixlore.dev>
In-Reply-To: <482332.rc2727834018@nixpkgs.nixlore.dev>
References: <482332@nixpkgs.nixlore.dev> <482332.rc2727834018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482332#discussion_r2727921022
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
> @@ -474,6 +474,21 @@ in
> [...]
> +    # argument at the end of the luarocks install command. Unfortunately
> +    # `buildLuarocksPackage` doesn't support that directly (it supports only
> +    # $LUAROCKS_EXTRA_ARGS coming right after the 0th `luarocks` argument).
> +    # Luckily since rockspecFilename is added to the installPhase command
> +    # unquoted, this can be done.
> +    preInstall = ''
> +      prev_rockspecFilename="$rockspecFilename"
> +      rockspecFilename="$rockspecFilename YAJL_INCDIR=${lib.getDev yajl}/include"

> ```nix
> luarocksConfig
> ```

Thanks it worked!
