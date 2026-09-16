From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] apple-sdk_27: init at 27.0
Date: Wed, 16 Sep 2026 22:52:16 +0000
Message-ID: <564039.rc4031488191@nixpkgs.nixlore.dev>
In-Reply-To: <564039.rc4031350015@nixpkgs.nixlore.dev>
References: <564039@nixpkgs.nixlore.dev> <564039.rc4031350015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564039#discussion_r4031488191
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6775,9 +6775,9 @@ with pkgs;
>  
>    ### DEVELOPMENT / LIBRARIES / DARWIN SDKS
>  
> -  apple-sdk_14 = callPackage ../by-name/ap/apple-sdk/package.nix { darwinSdkMajorVersion = "14"; };
> -  apple-sdk_15 = callPackage ../by-name/ap/apple-sdk/package.nix { darwinSdkMajorVersion = "15"; };
> -  apple-sdk_26 = callPackage ../by-name/ap/apple-sdk/package.nix { darwinSdkMajorVersion = "26"; };
> +  apple-sdk_14 = apple-sdk.override { darwinSdkMajorVersion = "14"; };

As discussed on Matrix, this was the recommended approach for handling multiple versions at the time the new SDKs were added. It’s possible the recommendation has changed. If the stdenv bootstraps, it’s probably fine to change to overrides. We have fewer packages in the bootstrap that require a non-default SDK (and possibly none that need it to fully propagate libiconv, etc).
