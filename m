From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos: add cygwin system builder
Date: Mon, 05 Jan 2026 20:03:33 +0000
Message-ID: <476593.rc2662657359@nixpkgs.nixlore.dev>
In-Reply-To: <476593.patch.e99eb7954707@nixpkgs.nixlore.dev>
References: <476593@nixpkgs.nixlore.dev> <476593.patch.e99eb7954707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476593#discussion_r2662657359
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
> @@ -477,7 +481,7 @@ in
>  
>    ###### implementation
>  
> -  config = {
> +  config = mkIf cfg.enable {

Perhaps this could be `config.nixpkgs.hostPlatform.isLinux` or something?
