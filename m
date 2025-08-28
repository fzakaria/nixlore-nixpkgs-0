From: "KFearsoff" <KFearsoff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/anubis: add support for a dedicated RuntimeDirectory per instance
Date: Thu, 28 Aug 2025 19:03:42 +0000
Message-ID: <437667.rc2308296896@nixpkgs.nixlore.dev>
In-Reply-To: <437667.rc2305310612@nixpkgs.nixlore.dev>
References: <437667@nixpkgs.nixlore.dev> <437667.rc2305310612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437667#discussion_r2308296896
X-GitHub-Login: KFearsoff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/anubis.nix b/nixos/modules/services/networking/anubis.nix
> @@ -276,20 +293,7 @@ in
> [...]
> -                ]
> -              )
> -            then
> -              "anubis"
> -            else
> -              null;
> -
> +          RuntimeDirectory = settingsToRuntimeDirectory instance.settings;

How would this work if one instance is in `/run/anubis` and another is in `/run/anubis/foo`? Will stopping the first break the second in awkward ways?
