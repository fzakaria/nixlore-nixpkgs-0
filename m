From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/snapserver: migrate options per snapcast 0.33 changes
Date: Mon, 27 Oct 2025 12:05:22 +0000
Message-ID: <456004.rc2465405935@nixpkgs.nixlore.dev>
In-Reply-To: <456004.rc2465386235@nixpkgs.nixlore.dev>
References: <456004@nixpkgs.nixlore.dev> <456004.rc2465386235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456004#discussion_r2465405935
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/snapserver.nix b/nixos/modules/services/audio/snapserver.nix
> @@ -29,51 +29,50 @@ let
> [...]
>        [ "services" "snapserver" "listenAddress" ]
> -      [ "services" "snapserver" "settings" "stream" "bind_to_address" ]
> +      [ "services" "snapserver" "settings" "tcp-streaming" "bind_to_address" ]
>      )
>      (mkRenamedOptionModule
>        [ "services" "snapserver" "port" ]
> -      [ "services" "snapserver" "settings" "stream" "port" ]
> +      [ "services" "snapserver" "settings" "tcp-streaming" "port" ]

Oh, you mean from `settings.stream.bind_to_address` to `settings.tcp-streaming.bind_to_address`.

Unfortunately that doesn't work in submodules, see https://github.com/NixOS/nixpkgs/issues/96006.
