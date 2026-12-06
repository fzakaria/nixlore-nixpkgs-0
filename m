From: "rntpts" <rntpts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lk-jwt-service: migrate to rfc42-style options
Date: Sun, 06 Dec 2026 18:05:16 +0000
Message-ID: <597271.rc4818060965@nixpkgs.nixlore.dev>
In-Reply-To: <597271.rc4798837296@nixpkgs.nixlore.dev>
References: <597271@nixpkgs.nixlore.dev> <597271.rc4798837296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597271#discussion_r4818060965
X-GitHub-Login: rntpts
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

Figured out how to do this non-breaking (I really don't like unannounced breaking changes). Less nice but sufficient as a transition mechanism imo. Also opens the door to backporting this to close https://github.com/NixOS/nixpkgs/issues/597583 instead of doing a less invasive change like https://github.com/NixOS/nixpkgs/pull/576264 there.
