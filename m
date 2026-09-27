From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/yopass: init service
Date: Sun, 27 Sep 2026 14:54:12 +0000
Message-ID: <557242.rc4115793753@nixpkgs.nixlore.dev>
In-Reply-To: <557242.patch.9fa3149cdf99@nixpkgs.nixlore.dev>
References: <557242@nixpkgs.nixlore.dev> <557242.patch.9fa3149cdf99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557242#discussion_r4115793753
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/yopass.nix b/nixos/modules/services/web-apps/yopass.nix
> @@ -0,0 +1,480 @@
> [...]
> +    if lib.isBool v then
> +      lib.boolToString v
> +    else if lib.isAttrs v || lib.isList v then
> +      builtins.toJSON v
> +    else
> +      toString v;
> +
> +  # Named options below map 1:1 onto yopass-server's env vars (see

Why do we copy all those options and not just allow people to set the upstream envs?
