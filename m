From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/automx2: add domains option
Date: Sun, 29 Nov 2026 10:58:39 +0000
Message-ID: <594550.rc4731099921@nixpkgs.nixlore.dev>
In-Reply-To: <594550.patch.73c263c54e11@nixpkgs.nixlore.dev>
References: <594550@nixpkgs.nixlore.dev> <594550.patch.73c263c54e11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594550#discussion_r4731099921
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/automx2.nix b/nixos/modules/services/mail/automx2.nix
> @@ -19,11 +27,11 @@ in
>          "automx2"
>        ] { };
>  
> -      domain = lib.mkOption {
> -        type = lib.types.str;
> -        example = "example.com";
> +      domains = lib.mkOption {
> +        type = lib.types.listOf lib.types.str;

do we care if this list is empty? i.e. should we warn the user that they've done something wrong if they set `domains =  []`?
