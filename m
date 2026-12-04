From: "rntpts" <rntpts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lk-jwt-service: migrate to rfc42-style options
Date: Fri, 04 Dec 2026 23:17:17 +0000
Message-ID: <597271.rc4807150138@nixpkgs.nixlore.dev>
In-Reply-To: <597271.rc4798864296@nixpkgs.nixlore.dev>
References: <597271@nixpkgs.nixlore.dev> <597271.rc4798864296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597271#discussion_r4807150138
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/lk-jwt-service.nix b/nixos/modules/services/matrix/lk-jwt-service.nix
> @@ -6,38 +6,103 @@
> [...]
> +  importCredentialsEnv = mapAttrs (_name: value: "%d/${value}") importCredentials;
>  in
>  {
> -  meta.maintainers = [ lib.maintainers.quadradical ];
> +  meta.maintainers = with lib.maintainers; [
> +    quadradical
> +    rntpts
> +  ];

Same for the test
