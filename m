From: "neobrain" <neobrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ntfy: add nginx support
Date: Thu, 30 Apr 2026 09:09:17 +0000
Message-ID: <490234.rc3166829728@nixpkgs.nixlore.dev>
In-Reply-To: <490234.rc3120189047@nixpkgs.nixlore.dev>
References: <490234@nixpkgs.nixlore.dev> <490234.rc3120189047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490234#discussion_r3166829728
X-GitHub-Login: neobrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/ntfy-sh.nix b/nixos/modules/services/misc/ntfy-sh.nix
> @@ -88,7 +103,7 @@ in
>  
>        services.ntfy-sh.settings = {
>          auth-file = lib.mkDefault "/var/lib/ntfy-sh/user.db";
> -        listen-http = lib.mkDefault "127.0.0.1:2586";
> +        listen-http = lib.mkDefault defaultListen;

I just realized `mkIf` won't apply the default if `!cfg.nginx.enable`. Using `if-else` + `mkDefault` should work though.
