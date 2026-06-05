From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pnpm: switch to nodejs-slim
Date: Fri, 05 Jun 2026 18:34:53 +0000
Message-ID: <514575.rc3364643826@nixpkgs.nixlore.dev>
In-Reply-To: <514575.patch.36b6c90e6b2a@nixpkgs.nixlore.dev>
References: <514575@nixpkgs.nixlore.dev> <514575.patch.36b6c90e6b2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514575#discussion_r3364643826
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/pnpm/generic.nix b/pkgs/development/tools/pnpm/generic.nix
> @@ -18,6 +20,9 @@
>  }:
>  let
>    majorVersion = lib.versions.major version;
> +  nodejs-slim' =
> +    #FIXME: remove this hack in a future version.
> +    if nodejs == null then nodejs-slim else lib.warn "Override nodejs-slim instead of nodejs" nodejs;

For bigger projects it may not be obvious where is this warning coming from plus we use this convention in this file already:
```suggestion
    if nodejs == null then nodejs-slim else lib.warn "pnpm: Override nodejs-slim instead of nodejs" nodejs;
```
