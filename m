From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {gpclient,gpauth}: add darwin support
Date: Fri, 17 Oct 2025 14:01:42 +0000
Message-ID: <452228.rc2440137056@nixpkgs.nixlore.dev>
In-Reply-To: <452228.rc2437997031@nixpkgs.nixlore.dev>
References: <452228@nixpkgs.nixlore.dev> <452228.rc2437997031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452228#discussion_r2440137056
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gp/gpauth/package.nix b/pkgs/by-name/gp/gpauth/package.nix
> @@ -43,14 +46,11 @@ rustPlatform.buildRustPackage rec {
> [...]
>        binary-eater
>        m1dugh
>      ];
> -    platforms = [
> -      "aarch64-linux"
> -      "x86_64-linux"
> -    ];
> +    platforms = lib.platforms.linux ++ lib.platforms.darwin;

Would be great if we can have a written rule but that is going to introduce debates.  This is why I approve the changes and only consider this suggestion as a nitpick: I'm happy with the changes and I don't want this to block anything.
