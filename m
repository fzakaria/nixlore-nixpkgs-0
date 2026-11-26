From: "imnotpoz" <imnotpoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] godot-mono: allow using dotnet from environment
Date: Thu, 26 Nov 2026 14:51:16 +0000
Message-ID: <563053.rc4710011763@nixpkgs.nixlore.dev>
In-Reply-To: <563053.rc4709699445@nixpkgs.nixlore.dev>
References: <563053@nixpkgs.nixlore.dev> <563053.rc4709699445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563053#discussion_r4710011763
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/godot/common.nix b/pkgs/development/tools/godot/common.nix
> @@ -595,7 +596,7 @@ let
>                sdl3
>              ]
>            )
> -          ++ lib.optionals (editor && withMono) dotnet-sdk.packages
> +          ++ lib.optionals (!useDotnetFromEnv && editor && withMono) dotnet-sdk.packages

turns out for some reason I didn't need to compile godot again? rhythia still works with the changes I just pushed though
