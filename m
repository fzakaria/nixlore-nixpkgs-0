From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.nats-py: 2.12.0 -> 2.15.0
Date: Sat, 13 Jun 2026 12:59:13 +0000
Message-ID: <531343.rc3407985404@nixpkgs.nixlore.dev>
In-Reply-To: <531343.patch.b8e9c738605a@nixpkgs.nixlore.dev>
References: <531343@nixpkgs.nixlore.dev> <531343.patch.b8e9c738605a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531343#discussion_r3407985404
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nats-py/default.nix b/pkgs/development/python-modules/nats-py/default.nix
> @@ -7,24 +7,32 @@
> [...]
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace-fail "uv_build>=0.9.28,<0.10.0" "uv_build"
> +  '';
> +
> +  build-system = [ uv-build ];
> 
>    dependencies = [ ed25519 ];

It seems upstream moved to pynacl

https://github.com/nats-io/nats.py/blob/v2.15.0/uv.lock#L673
