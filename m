From: "TheSast" <TheSast@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/less: refactor PAGER out of nixos/environment
Date: Wed, 11 Nov 2026 20:43:09 +0000
Message-ID: <580229.rc4543029209@nixpkgs.nixlore.dev>
In-Reply-To: <580229.rc4412158126@nixpkgs.nixlore.dev>
References: <580229@nixpkgs.nixlore.dev> <580229.rc4412158126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580229#discussion_r4543029209
X-GitHub-Login: TheSast
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/less.nix b/nixos/modules/programs/less.nix
> @@ -119,11 +124,12 @@ in
>      };
>    };
>  
> -  config = lib.mkIf cfg.enable {
> +  config = lib.mkIf (cfg.enable || cfg.defaultPager) {

This change would allow users to set `less` as the default pager without it being enabled, which I don't understand how it would make sense?
