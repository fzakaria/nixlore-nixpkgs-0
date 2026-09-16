From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/noctalia-greeter: add setting
Date: Wed, 16 Sep 2026 21:47:41 +0000
Message-ID: <563995.rc4031085161@nixpkgs.nixlore.dev>
In-Reply-To: <563995.patch.eb1f0cfbf9d6@nixpkgs.nixlore.dev>
References: <563995@nixpkgs.nixlore.dev> <563995.patch.eb1f0cfbf9d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563995#discussion_r4031085161
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/display-managers/noctalia-greeter.nix b/nixos/modules/services/display-managers/noctalia-greeter.nix
> @@ -85,43 +99,64 @@ in
> [...]
> -    mkIf cfg.enable {
> -      assertions = [
> -        {
> -          assertion = (config.users.users.${user} or { }) != { };
> -          message = "noctalia-greeter: user ${user} does not exist. Please create it before referencing it.";
> -        }
> -      ];
> +    mkMerge [

Why `mkMerge`? You can just put the `mkIf (cfg.passwordless-sync-users != [ ])` inside of the `mkIf cfg.enable`, no?
