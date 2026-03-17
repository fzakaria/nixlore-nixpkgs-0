From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/docker-registry: fix mkIf misuse and OCI manifest test
Date: Tue, 17 Mar 2026 16:11:34 +0000
Message-ID: <497827.rc2947934151@nixpkgs.nixlore.dev>
In-Reply-To: <497827.patch.4607ff7cef9d@nixpkgs.nixlore.dev>
References: <497827@nixpkgs.nixlore.dev> <497827.patch.4607ff7cef9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497827#discussion_r2947934151
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/docker-registry.nix b/nixos/modules/services/misc/docker-registry.nix
> @@ -26,21 +26,22 @@ let
> [...]
> -    writetimeout = "10ms";
> -    pool = {
> -      maxidle = 16;
> -      maxactive = 64;
> -      idletimeout = "300s";
> +  }
> +  // (lib.optionalAttrs cfg.enableRedisCache {
> +    redis = {

We probably want to use mkMerge here
