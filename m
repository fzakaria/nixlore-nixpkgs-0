From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua-resty-hmac-ffi: init at 0.06-1
Date: Fri, 30 Jan 2026 18:50:49 +0000
Message-ID: <484635.rc2747539902@nixpkgs.nixlore.dev>
In-Reply-To: <484635.rc2737814360@nixpkgs.nixlore.dev>
References: <484635@nixpkgs.nixlore.dev> <484635.rc2737814360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484635#discussion_r2747539902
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

nix fmt supposes to have flakes enabled,  which you dont it seems. It's a fault in the updater as flakes should not be required as long as it remains experimental, we should either:
- enable the flake extensions in the call
- or call the formatter the non nix way. Not sure how to do that best as it might come up with some specific config.

Did the updater create a commit or the error prevents it ?
To work around that you can run `nix-shell --run treefmt .` I think.
