From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] booklore: init at 1.18.5, nixos/booklore: init module, nixos/tests/booklore: init tests
Date: Wed, 08 Oct 2025 00:44:20 +0000
Message-ID: <425872.rc2412250707@nixpkgs.nixlore.dev>
In-Reply-To: <425872.rc2408924819@nixpkgs.nixlore.dev>
References: <425872@nixpkgs.nixlore.dev> <425872.rc2408924819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425872#discussion_r2412250707
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/booklore.nix b/nixos/modules/services/web-apps/booklore.nix
> @@ -0,0 +1,330 @@
> [...]
> +      enable = true;
> +      virtualHosts.${cfg.nginx.virtualHost} = {
> +        listen = [
> +          {
> +            addr = cfg.host;
> +            port = cfg.port;
> +          }
> +        ];

I'm wondering if this is really a good idea at all. Most of the time when i see someone changing the port of an application, it's because they would like to avoid conflicts with other applications (usually port conflicts). They're still likely going to put it behind a reverse proxy, and have that listen on a sane port like 80 or 443. Those using non-standard ports are usually connecting directly to the service.

As a downstream user, I would not expect the `host` and `port` option to touch the reverse proxy at all. This might be the first time I see something like it. If it is going to be included, I would at least namespace the options under `services.booklore.nginx` to make the result more clear, but I think it is fine to just remove the options and have people configure the reverse proxy themselves if they want to.
