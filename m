From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pangolin: render default settings in option search, disable sign up per default
Date: Wed, 20 May 2026 09:15:32 +0000
Message-ID: <522041.rc3272668178@nixpkgs.nixlore.dev>
In-Reply-To: <522041.patch.3aca9c4155f5@nixpkgs.nixlore.dev>
References: <522041@nixpkgs.nixlore.dev> <522041.patch.3aca9c4155f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522041#discussion_r3272668178
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pangolin.nix b/nixos/modules/services/networking/pangolin.nix
> @@ -61,7 +42,50 @@ in
> [...]
> +            integration_port = 3003;
> +            # needs to be set, otherwise this fails silently
> +            # see https://github.com/fosrl/newt/issues/37
> +            internal_hostname = "localhost";
> +          };
> +          gerbil.base_endpoint = cfg.dashboardDomain;
> +          flags = {
> +            disable_signup_without_invite = true;

I originally was against this, since it isn't in line with upstream, but i think its a good change
