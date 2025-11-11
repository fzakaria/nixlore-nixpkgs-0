From: "fmbearmf" <fmbearmf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] widevine-cdm: fix meta.platforms
Date: Tue, 11 Nov 2025 19:45:16 +0000
Message-ID: <458717.rc2515510228@nixpkgs.nixlore.dev>
In-Reply-To: <458717.rc2514834542@nixpkgs.nixlore.dev>
References: <458717@nixpkgs.nixlore.dev> <458717.rc2514834542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458717#discussion_r2515510228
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

I'm not the one who originally wrote it, but I believe it's to make porting for new targets (which could have radically different build processes) easier. 

@jlamur might know more
