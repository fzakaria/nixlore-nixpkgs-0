From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sstorytime: init at 0-unstable-2026-08-12
Date: Mon, 03 Aug 2026 19:35:53 +0000
Message-ID: <548837.rc3707130151@nixpkgs.nixlore.dev>
In-Reply-To: <548837.patch.18f6da582b5f@nixpkgs.nixlore.dev>
References: <548837@nixpkgs.nixlore.dev> <548837.patch.18f6da582b5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548837#discussion_r3707130151
X-GitHub-Login: stepbrobd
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

i haven't checked but this might cause the generated keys to have open permissions
