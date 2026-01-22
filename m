From: "bouk" <bouk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tailscale-serve: init declarative Tailscale services module
Date: Thu, 22 Jan 2026 07:14:18 +0000
Message-ID: <482230.rc2715616401@nixpkgs.nixlore.dev>
In-Reply-To: <482230.rc2714688399@nixpkgs.nixlore.dev>
References: <482230@nixpkgs.nixlore.dev> <482230.rc2714688399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482230#discussion_r2715616401
X-GitHub-Login: bouk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tailscale-serve.nix b/nixos/modules/services/networking/tailscale-serve.nix
> @@ -0,0 +1,145 @@
> [...]
> +        "tailscaled-set.service"
> +      ];
> +      wants = [ "tailscaled.service" ];
> +      wantedBy = [ "multi-user.target" ];
> +
> +      restartTriggers = [ configFile ];
> +
> +      serviceConfig = {

Ah great point, should've done that. I'll run the command with shh and create a follow up PR
