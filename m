From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Full: obsolete and remove
Date: Sat, 30 Aug 2025 12:33:27 +0000
Message-ID: <433833.rc2311925488@nixpkgs.nixlore.dev>
In-Reply-To: <433833.patch.fb9155a57662@nixpkgs.nixlore.dev>
References: <433833@nixpkgs.nixlore.dev> <433833.patch.fb9155a57662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433833#discussion_r2311925488
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/bluez/package.nix b/pkgs/by-name/bl/bluez/package.nix
> @@ -186,18 +182,5 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -      lgpl21Plus
> -      mit
> -    ];
> -    mainProgram = "btinfo";
> -    maintainers = with lib.maintainers; [ ];
> -    platforms = lib.platforms.linux;
> -  };
> +  inherit (bluez-headers) meta;

```suggestion
  meta = bluez-headers.meta // { mainProgram = "btinfo"; };
```
