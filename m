From: "fmbearmf" <fmbearmf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] widevine-cdm: fix meta.platforms
Date: Wed, 19 Nov 2025 17:22:03 +0000
Message-ID: <458717.rc2542932672@nixpkgs.nixlore.dev>
In-Reply-To: <458717.rc2514834542@nixpkgs.nixlore.dev>
References: <458717@nixpkgs.nixlore.dev> <458717.rc2514834542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458717#discussion_r2542932672
X-GitHub-Login: fmbearmf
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

I think that's the better option. I just assumed the committer who added that had a reason, so I changed the least amount possible.
