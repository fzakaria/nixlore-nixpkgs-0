From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cosmic-greeter: add cosmic-randr to PATH; nixos/cosmic-greeter: install cosmic-comp by default
Date: Wed, 08 Oct 2025 18:07:44 +0000
Message-ID: <448844.rc2414643098@nixpkgs.nixlore.dev>
In-Reply-To: <448844.rc2409772925@nixpkgs.nixlore.dev>
References: <448844@nixpkgs.nixlore.dev> <448844.rc2409772925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448844#discussion_r2414643098
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/display-managers/cosmic-greeter.nix b/nixos/modules/services/display-managers/cosmic-greeter.nix
> @@ -50,14 +52,21 @@ in
>        };
>      };
>  
> +    systemd.tmpfiles.rules = [
> +      "d /var/lib/cosmic-greeter 0750 cosmic-greeter cosmic-greeter -"
> +      "d /run/cosmic-greeter 0755 cosmic-greeter cosmic-greeter -"
> +    ];

Well, I am hoping to get #449251 merged, so it will be automatically done
