From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] lib.modules: small optimizations
Date: Sun, 21 Jun 2026 02:48:31 +0000
Message-ID: <517881.rc3447820368@nixpkgs.nixlore.dev>
In-Reply-To: <517881.rc3391087816@nixpkgs.nixlore.dev>
References: <517881@nixpkgs.nixlore.dev> <517881.rc3391087816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517881#discussion_r3447820368
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -280,7 +279,11 @@ let
>          let
>  
>            # For definitions that have an associated option
> -          declaredConfig = mapAttrsRecursiveCond (v: !isOption v) (_: v: v.value) options;
> +          declaredConfig =

I always name them `_`, in hopes that someday Nix will simply ignore allocating variables that are simply named `_`. I'll probably be hoping forever.
