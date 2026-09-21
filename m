From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ly: add kmscon support
Date: Mon, 21 Sep 2026 03:01:27 +0000
Message-ID: <565314.rc4058995181@nixpkgs.nixlore.dev>
In-Reply-To: <565314.patch.a8fbcbf47f91@nixpkgs.nixlore.dev>
References: <565314@nixpkgs.nixlore.dev> <565314.patch.a8fbcbf47f91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565314#discussion_r4058995181
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/display-managers/ly.nix b/nixos/modules/services/display-managers/ly.nix
> @@ -190,7 +201,7 @@ in
>  
>      environment = {
>        etc."ly/config.ini".source = cfgFile;
> -      systemPackages = [ ly ];
> +      systemPackages = [ ly ] ++ lib.optional cfg.useKmscon kmscon;

Will this be conflict with nixos kmscon module?
