From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: fix forceSSL sending text/html Content-Type on redirect
Date: Wed, 15 Apr 2026 06:19:31 +0000
Message-ID: <508411.rc3084379115@nixpkgs.nixlore.dev>
In-Reply-To: <508411.patch.5bce696090b4@nixpkgs.nixlore.dev>
References: <508411@nixpkgs.nixlore.dev> <508411.patch.5bce696090b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508411#discussion_r3084379115
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -460,6 +460,7 @@ let
>              server_name ${vhost.serverName} ${concatStringsSep " " vhost.serverAliases};
>  
>              location / {
> +              more_clear_headers "Content-Type";

I would expect this to require `additionalModules = [ pkgs.nginxModules.moreheaders ];` somewhere
