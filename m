From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sstorytime: init at 0-unstable-2026-08-12
Date: Mon, 03 Aug 2026 19:42:37 +0000
Message-ID: <548837.rc3707170357@nixpkgs.nixlore.dev>
In-Reply-To: <548837.rc3707130151@nixpkgs.nixlore.dev>
References: <548837@nixpkgs.nixlore.dev> <548837.rc3707130151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548837#discussion_r3707170357
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/sstorytime.nix b/nixos/modules/services/web-apps/sstorytime.nix
> @@ -0,0 +1,250 @@
> [...]
> +      environment = serviceEnvironment;
> +      unitConfig = {
> +        StartLimitBurst = 5;
> +        StartLimitIntervalSec = 100;
> +      };
> +      preStart = ''
> +        if [ ! -f cert.pem ] || [ ! -f key.pem ]; then
> +          openssl req -x509 -newkey rsa:4096 \

Well, I initially steal that from the forge. 

I may just do something on the project itself to solve this, like, idempotent keygen, actually I would even prefer that the program itself delegated HTTPS to a reverse proxy. Ill try something upstream, perhaps leveraging the stacked PRs
