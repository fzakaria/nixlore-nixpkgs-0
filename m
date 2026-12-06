From: "Henry-Hiles" <Henry-Hiles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lk-jwt-service: migrate to rfc42-style options
Date: Sun, 06 Dec 2026 06:50:44 +0000
Message-ID: <597271.rc4815578849@nixpkgs.nixlore.dev>
In-Reply-To: <597271.rc4798837296@nixpkgs.nixlore.dev>
References: <597271@nixpkgs.nixlore.dev> <597271.rc4798837296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597271#discussion_r4815578849
X-GitHub-Login: Henry-Hiles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/lk-jwt-service.nix b/nixos/modules/services/matrix/lk-jwt-service.nix
> @@ -6,38 +6,103 @@
> [...]
> +    quadradical
> +    rntpts
> +  ];
> +
> +  imports = [
> +    (mkRenamedOptionModule
> +      [ "services" "lk-jwt-service" "port" ]
> +      [ "services" "lk-jwt-service" "environment" "LIVEKIT_JWT_PORT" ]

Eh, IMO just make it breaking.
