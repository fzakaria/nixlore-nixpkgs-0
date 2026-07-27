From: "bmillwood" <bmillwood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/tailscale-serve: wait for backend readiness
Date: Mon, 27 Jul 2026 00:02:23 +0000
Message-ID: <546003.rc3653748509@nixpkgs.nixlore.dev>
In-Reply-To: <546003.patch.f80d015cc2ea@nixpkgs.nixlore.dev>
References: <546003@nixpkgs.nixlore.dev> <546003.patch.f80d015cc2ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546003#discussion_r3653748509
X-GitHub-Login: bmillwood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tailscale-serve.nix b/nixos/modules/services/networking/tailscale-serve.nix
> @@ -135,6 +141,13 @@ in
>  
>        restartTriggers = [ configFile ];
>  
> +      preStart = ''

maybe this won't come up in practice, but should this give up after enough loops?
