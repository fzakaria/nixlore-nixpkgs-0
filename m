From: "jlamur" <jlamur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] widevine-cdm: fix meta.platforms
Date: Wed, 19 Nov 2025 11:42:16 +0000
Message-ID: <458717.rc2541651565@nixpkgs.nixlore.dev>
In-Reply-To: <458717.rc2514834542@nixpkgs.nixlore.dev>
References: <458717@nixpkgs.nixlore.dev> <458717.rc2514834542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458717#discussion_r2541651565
X-GitHub-Login: jlamur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/widevine-cdm/meta.nix b/pkgs/by-name/wi/widevine-cdm/meta.nix
> @@ -8,8 +8,10 @@ lib: {
>      bearfm
>    ];
>    platforms = lib.map (lib.removeSuffix ".nix") (
> -    lib.filter (name: name != "meta.nix" && name != "package.nix") (
> -      builtins.attrNames (builtins.readDir ./.)
> -    )
> +    lib.filter (

Ha, sorry I did not read your PR actually, I was just answering the ping... and well you are right.

At this point I would say that it is IMO better to just hardcode the platforms instead of maintaining a filter of "expected prefixes" and this overcomplicated expression... What do you think?
