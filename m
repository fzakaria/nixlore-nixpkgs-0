From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: add support connections via Multipath TCP
Date: Sat, 28 Mar 2026 15:27:32 +0000
Message-ID: <430438.rc3004950735@nixpkgs.nixlore.dev>
In-Reply-To: <430438.rc2869163867@nixpkgs.nixlore.dev>
References: <430438@nixpkgs.nixlore.dev> <430438.rc2869163867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430438#discussion_r3004950735
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -1370,6 +1372,16 @@ in
> [...]
>          }
> 
> +        {
> +          assertion =
> +            cfg.package.pname != "angie" && versionAtLeast cfg.package.version "1.10.0"
> +            -> all (host: !host.multipath) (attrValues virtualHosts);
> +          message = ''
> +             Options services.nginx.virtualHosts.<name>.multipath requires angie version

Fixed.
