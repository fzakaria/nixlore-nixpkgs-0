From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nano: refactor EDITOR out of nixos/environment
Date: Fri, 21 Nov 2025 13:35:05 +0000
Message-ID: <463568.rc2549784197@nixpkgs.nixlore.dev>
In-Reply-To: <463568.patch.464644d598f3@nixpkgs.nixlore.dev>
References: <463568@nixpkgs.nixlore.dev> <463568.patch.464644d598f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463568#discussion_r2549784197
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/nano.nix b/nixos/modules/programs/nano.nix
> @@ -40,7 +45,13 @@ in
>      };
>    };
>  
> -  config = lib.mkIf cfg.enable {
> +  config = lib.mkIf (cfg.enable || cfg.defaultEditor) {

This is copying vim pattern huh
