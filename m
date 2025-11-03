From: "nazarewk" <nazarewk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/netbird: open up 0.59.0+ DNS forwarder port
Date: Mon, 03 Nov 2025 16:48:24 +0000
Message-ID: <458138.rc2487177893@nixpkgs.nixlore.dev>
In-Reply-To: <458138.rc2487134501@nixpkgs.nixlore.dev>
References: <458138@nixpkgs.nixlore.dev> <458138.rc2487134501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458138#discussion_r2487177893
X-GitHub-Login: nazarewk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netbird.nix b/nixos/modules/services/networking/netbird.nix
> @@ -231,6 +231,14 @@ in
>                  '';
>                };
>  
> +              openInternalFirewall = mkOption {

I was considering removing the `mkIf` altogether (making it always-on), because this is purely an internal listener that doesn't expose access to anything outside the internal network.

I decided against it (and against defaulting it to `openFirewall`) in case somebody **really** wanted to drop those rules for whatever reasons.
