From: "imnotpoz" <imnotpoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ncr: init at 1.1.1
Date: Wed, 14 Oct 2026 01:06:53 +0000
Message-ID: <573488.rc4265720504@nixpkgs.nixlore.dev>
In-Reply-To: <573488.patch.5d85f18fe122@nixpkgs.nixlore.dev>
References: <573488@nixpkgs.nixlore.dev> <573488.patch.5d85f18fe122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573488#discussion_r4265720504
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/ncr.nix b/nixos/modules/programs/ncr.nix
> @@ -0,0 +1,44 @@
> [...]
> +      '';
> +    };
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    assertions = [
> +      {
> +        assertion = flake != "";

wouldn't it be better to check for null here? currently just doing `programs.ncr.enable = true;` would make it build but ncr would still fail by default

if you want to give the user an option to just pass the flake to ncr at runtime the assertion still doesn't really make sense to me
