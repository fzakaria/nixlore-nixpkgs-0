From: "LuckShiba" <LuckShiba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dms-greeter: init at 1.6.0
Date: Sat, 25 Jul 2026 04:47:56 +0000
Message-ID: <545231.rc3649457173@nixpkgs.nixlore.dev>
In-Reply-To: <545231.patch.bef1d9e91834@nixpkgs.nixlore.dev>
References: <545231@nixpkgs.nixlore.dev> <545231.patch.bef1d9e91834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545231#discussion_r3649457173
X-GitHub-Login: LuckShiba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/display-managers/dms-greeter.nix b/nixos/modules/services/display-managers/dms-greeter.nix
> @@ -39,24 +39,35 @@ let
>          "package"
>        ] null config;
>  
> +  greeterCommand =

I don't think it really makes sense to keep support to _both_ `dms-shell` and `dms-greeter` package in here. Besides being more stuff to maintain, the `dms-greeter` package exists specially so the Greeter can be upgraded (specially when it comes to bugs and such) without needing a new `dms-shell` version to be released.
