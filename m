From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] uclibc-ng: improve detection of FPU, endianess and ABI
Date: Tue, 30 Dec 2025 16:25:36 +0000
Message-ID: <458935.rc2653356441@nixpkgs.nixlore.dev>
In-Reply-To: <458935.patch.90b59828be45@nixpkgs.nixlore.dev>
References: <458935@nixpkgs.nixlore.dev> <458935.patch.90b59828be45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458935#discussion_r2653356441
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/inspect.nix b/lib/systems/inspect.nix
> @@ -437,9 +437,25 @@ rec {
> [...]
> +        eabihf
> +        gnueabi
> +        gnueabihf
> +        musleabi
> +        musleabihf
> +        uclibceabi
> +        uclibceabihf
> +      ];

I would prefer to implement this by putting `eabi = true` on each of those, and then doing.
```suggestion
    isEabi = { abi.eabi = true; };
```
