From: "jlamur" <jlamur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] widevine-cdm: fix meta.platforms
Date: Wed, 19 Nov 2025 11:29:55 +0000
Message-ID: <458717.rc2541610931@nixpkgs.nixlore.dev>
In-Reply-To: <458717.rc2514834542@nixpkgs.nixlore.dev>
References: <458717@nixpkgs.nixlore.dev> <458717.rc2514834542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458717#discussion_r2541610931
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

Sorry I missed your comment @fmbearmf, I did not actually write that, my initial implementation was just `platforms = [ "x86_64-linux" ];`. It's been refactored when aarch was introduced here https://github.com/NixOS/nixpkgs/pull/343393.

Yes, it looks a bit overcomplicated, it was refactored to allow to just drop a new file `<platform>.nix` in the same folder without having to modify the meta.platforms attribute. It's not necessary but it works.
