From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] python3Packages.litellm: 1.102.1 -> 1.106.2
Date: Thu, 22 Oct 2026 00:27:52 +0000
Message-ID: <568832.rc4343360463@nixpkgs.nixlore.dev>
In-Reply-To: <568832.patch.303374f4ad39@nixpkgs.nixlore.dev>
References: <568832@nixpkgs.nixlore.dev> <568832.patch.303374f4ad39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568832#discussion_r4343360463
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/litellm/package.nix b/pkgs/by-name/li/litellm/package.nix
> @@ -1,14 +1,13 @@
> [...]
> -      ++ litellm.optional-dependencies.extra_proxy
> -      ++ litellm.optional-dependencies.proxy-runtime;
> +      oldAttrs.dependencies
> +      ++ lib.concatMap (extra: oldAttrs.optional-dependencies.${extra}) [
> +        "proxy"
> +        "extra_proxy"
> +        "proxy-runtime"
> +      ];

I would prefer
```suggestion
      ++ lib.concatAttrValues (lib.getAttrs [
        "proxy"
        "extra_proxy"
        "proxy-runtime"
      ] oldAttrs.optional-dependencies);
```
but use whatever you like better.
