From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.lerobot: 0.6.0 -> 0.6.1
Date: Mon, 12 Oct 2026 21:26:52 +0000
Message-ID: <573305.rc4252472844@nixpkgs.nixlore.dev>
In-Reply-To: <573305.rc4252243318@nixpkgs.nixlore.dev>
References: <573305@nixpkgs.nixlore.dev> <573305.rc4252243318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573305#discussion_r4252472844
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lerobot/default.nix b/pkgs/development/python-modules/lerobot/default.nix
> @@ -34,17 +34,35 @@
> [...]
> -    hash = "sha256-glTeELaebo5C6RethwYIHF4gB7CgKZlPr4wf45ih9cs=";
> +    hash = "sha256-ajgEEV0RUp4sxlCz17lrdWNQ08kFmPEnk0VzSKEZ2uk=";
>    };
>  
> +  # PyAV>=18 removed the option/descriptor API (https://github.com/PyAV-Org/PyAV/commit/08d9f504d4)
> +  # Codec option validation becomes a no-op, and codec availability is checked with get_codec().
> +  postPatch = ''
> +    substituteInPlace src/lerobot/datasets/pyav_utils.py \

Done
