From: "Kruemmelspalter" <Kruemmelspalter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/autokuma: init module
Date: Tue, 21 Apr 2026 16:10:45 +0000
Message-ID: <509610.rc3118820875@nixpkgs.nixlore.dev>
In-Reply-To: <509610.rc3118760887@nixpkgs.nixlore.dev>
References: <509610@nixpkgs.nixlore.dev> <509610.rc3118760887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509610#discussion_r3118820875
X-GitHub-Login: Kruemmelspalter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/autokuma.nix b/nixos/tests/autokuma.nix
> @@ -0,0 +1,92 @@
> [...]
> +      ];
> +
> +      services = {
> +        uptime-kuma = {
> +          enable = true;
> +          settings = {
> +            UPTIME_KUMA_HOST = kumaHost;
> +            UPTIME_KUMA_PORT = kumaPort;

oh, the defaults in the module set `PORT` instead of `UPTIME_KUMA_PORT` so I think it would be better to override `PORT` instead of passing both `PORT` and `UPTIME_KUMAPORT` and leaving the selection to uptime-kuma
