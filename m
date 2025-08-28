From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Hurl 6.1.1 -> 7.0.0
Date: Thu, 28 Aug 2025 09:28:07 +0000
Message-ID: <436071.rc2306819893@nixpkgs.nixlore.dev>
In-Reply-To: <436071.patch.b7d373684543@nixpkgs.nixlore.dev>
References: <436071@nixpkgs.nixlore.dev> <436071.patch.b7d373684543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436071#discussion_r2306819893
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hu/hurl/package.nix b/pkgs/by-name/hu/hurl/package.nix
> @@ -9,34 +9,29 @@
> [...]
> -    })
> -  ];
> +  cargoHash = "sha256-1bZaSdMJe39cDEOoqW82zS5NvOlZDGe1ia56BjXddyc=";
>  
>    nativeBuildInputs = [
>      pkg-config
>      installShellFiles
> +    rustPlatform.bindgenHook

I just tested the build with only `rustPlatform.bindgenHook` added and that seems to be enough - it takes care of making (lib)clang accessible.
