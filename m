From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua-resty-hmac-ffi: init at 0.06-1
Date: Fri, 30 Jan 2026 15:06:05 +0000
Message-ID: <484635.rc2746716850@nixpkgs.nixlore.dev>
In-Reply-To: <484635.rc2737814360@nixpkgs.nixlore.dev>
References: <484635@nixpkgs.nixlore.dev> <484635.rc2737814360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484635#discussion_r2746716850
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
> @@ -444,6 +444,12 @@ in
>      '';
>    };
>  
> +  lua-resty-hmac-ffi = prev.lua-resty-hmac-ffi.overrideAttrs {
> +    postConfigure = ''
> +      rockspecFilename=rockspec/''${rockspecFilename}

by default, `luarocks` looks for packages valid for its interpreter version (`No results matching query were found for Lua 5.2.`), but you can see https://luarocks.org/modules/jkeys089/lua-resty-hmac-ffi it's valid only for lua 5.1. 
Add 5.1 in the column before last to the csv file.
You can test this by running `nix-shell -p luarocks-nix --command  `luarocks nix --lua-version=5.1 lua-resty-hmac-ffi ` (not tested).
