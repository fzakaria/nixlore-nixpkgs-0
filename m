From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ghostfolio: init
Date: Tue, 10 Nov 2026 03:24:52 +0000
Message-ID: <583440.rc4520777331@nixpkgs.nixlore.dev>
In-Reply-To: <583440.patch.60ddd7d4ebe4@nixpkgs.nixlore.dev>
References: <583440@nixpkgs.nixlore.dev> <583440.patch.60ddd7d4ebe4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583440#discussion_r4520777331
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/ghostfolio.nix b/nixos/modules/services/web-apps/ghostfolio.nix
> @@ -0,0 +1,204 @@
> [...]
> +          bool
> +          int
> +          str
> +          (listOf str)
> +        ]);
> +      default = { };
> +      example = {
> +        ROOT_URL = "https://ghostfolio.example.com";

Ghostfolio uses `ROOT_URL` to generate callback URLs and external links, but its upstream default is `http://0.0.0.0:3333`. Could we document the need to set `ROOT_URL` explicitly for deployments behind a reverse proxy?
