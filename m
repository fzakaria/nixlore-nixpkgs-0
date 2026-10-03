From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lasuite-messages: init at 0.10.0; nixos/lasuite-messages: init
Date: Sat, 03 Oct 2026 15:41:20 +0000
Message-ID: <569727.rc4173771049@nixpkgs.nixlore.dev>
In-Reply-To: <569727.patch.51a08e25a52d@nixpkgs.nixlore.dev>
References: <569727@nixpkgs.nixlore.dev> <569727.patch.51a08e25a52d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569727#discussion_r4173771049
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lasuite-messages/package.nix b/pkgs/by-name/la/lasuite-messages/package.nix
> @@ -0,0 +1,154 @@
> [...]
> +
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace-fail 'uv_build>=0.12.0,<0.13.0' 'uv_build' \
> +      --replace-fail 'name = "messages-backend"' 'name = "messages"'
> +  ''
> +  + (lib.optionalString stdenv.hostPlatform.isDarwin ''
> +    substituteInPlace impress/settings.py \

You forgot to drop this code.
