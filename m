From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] anydesk: fix broken updateScript, fix multi-arch hash update, update 8.0.2 -> 8.0.3
Date: Wed, 20 May 2026 20:27:50 +0000
Message-ID: <518524.rc3276966454@nixpkgs.nixlore.dev>
In-Reply-To: <518524.patch.7adb433f3577@nixpkgs.nixlore.dev>
References: <518524@nixpkgs.nixlore.dev> <518524.patch.7adb433f3577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518524#discussion_r3276966454
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anydesk/package.nix b/pkgs/by-name/an/anydesk/package.nix
> @@ -46,20 +46,18 @@
> [...]
>    libepoxy,
>  }:
> -
>  let
>    description = "Desktop sharing application, providing remote support and online meetings";
>    pin = lib.importJSON ./pin.json;
>    inherit (pin) version;
> -  inherit (stdenv.hostPlatform) system;

I don't think removing this inherit improves the clarity of this package.
