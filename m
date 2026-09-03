From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/selfoss: add support for configuring nginx, add nixos test
Date: Thu, 03 Sep 2026 22:41:39 +0000
Message-ID: <559239.rc3929321124@nixpkgs.nixlore.dev>
In-Reply-To: <559239.rc3919930294@nixpkgs.nixlore.dev>
References: <559239@nixpkgs.nixlore.dev> <559239.rc3919930294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559239#discussion_r3929321124
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/selfoss.nix b/nixos/modules/services/web-apps/selfoss.nix
> @@ -175,5 +196,25 @@ in
>  
>      };
>  
> +    services.nginx = mkIf cfg.nginx.enable {
> +      enable = true;
> +      virtualHosts.${cfg.nginx.virtualHost} = {
> +        root = dataDir;
> +        locations."/" = {

Would be nice to include the link to the file it is based on in the commit message for posterity.
