From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pangolin: render default settings in option search, disable sign up per default
Date: Sun, 24 May 2026 22:31:55 +0000
Message-ID: <522041.rc3295437873@nixpkgs.nixlore.dev>
In-Reply-To: <522041.rc3272668178@nixpkgs.nixlore.dev>
References: <522041@nixpkgs.nixlore.dev> <522041.rc3272668178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522041#discussion_r3295437873
X-GitHub-Login: SuperSandro2000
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

Other modules do the same to not expose users.
