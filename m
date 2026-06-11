From: "Seudonym" <Seudonym@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/syncthing: fix defaults config and use PATCH for settings
Date: Thu, 11 Jun 2026 10:56:55 +0000
Message-ID: <529449.rc3395287529@nixpkgs.nixlore.dev>
In-Reply-To: <529449.rc3394697002@nixpkgs.nixlore.dev>
References: <529449@nixpkgs.nixlore.dev> <529449.rc3394697002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529449#discussion_r3395287529
X-GitHub-Login: Seudonym
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/syncthing.nix b/nixos/modules/services/networking/syncthing.nix
> @@ -309,14 +309,39 @@ let
>            "folders"
>            "devices"
>            "guiPasswordFile"
> +          "defaults"
>          ])
>          (map (subOption: ''
> -          curl -X PUT -d ${
> +          curl -X PATCH -d ${

Oh my bad didn't see this. When I said I can't, I meant since it overwrites the entire object that includes your api key, its no longer valid.
