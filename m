From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] various: lib usage improvements - prefer `removeAttrs` over `filterAttrs`
Date: Mon, 27 Oct 2025 13:30:35 +0000
Message-ID: <455787.rc2465683088@nixpkgs.nixlore.dev>
In-Reply-To: <455787.patch.d857cda9ec07@nixpkgs.nixlore.dev>
References: <455787@nixpkgs.nixlore.dev> <455787.patch.d857cda9ec07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455787#discussion_r2465683088
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qu/quartus-prime-lite/quartus.nix b/pkgs/by-name/qu/quartus-prime-lite/quartus.nix
> @@ -35,9 +35,7 @@ let
>        }) supportedDevices
>      );
>  
> -  unsupportedDeviceIds = lib.filterAttrs (
> -    name: value: !(lib.hasAttr name supportedDeviceIds)
> -  ) deviceIds;
> +  unsupportedDeviceIds = lib.removeAttrs deviceIds (lib.attrNames supportedDeviceIds);

Nice refactor!
