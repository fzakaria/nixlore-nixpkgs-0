From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos: rebuild less derivations on nixpkgs/config hash changes.
Date: Sun, 23 Jul 2023 22:12:00 +0000
Message-ID: <238557.rc1271566290@nixpkgs.nixlore.dev>
In-Reply-To: <238557.patch.930af89577aa@nixpkgs.nixlore.dev>
References: <238557@nixpkgs.nixlore.dev> <238557.patch.930af89577aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238557#discussion_r1271566290
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/top-level.nix b/nixos/modules/system/activation/top-level.nix
> @@ -159,6 +160,33 @@ in
>        };
>      };
>  
> +    system.nixosVersionJsonData = lib.mkOption {

`Data` doesn't mean anything. I think it'd be fine to call this `nixosVersionJson` and have the json drv in a let binding instead of an option.

(Also I think it doesn't _have_ to be a separate drv, but that doesn't have to change either)
