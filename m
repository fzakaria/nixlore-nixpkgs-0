From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] lib.attrsets: performance improvements
Date: Sun, 21 Jun 2026 23:08:17 +0000
Message-ID: <523872.rc3449198762@nixpkgs.nixlore.dev>
In-Reply-To: <523872.rc3298988627@nixpkgs.nixlore.dev>
References: <523872@nixpkgs.nixlore.dev> <523872.rc3298988627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523872#discussion_r3449198762
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -332,8 +332,23 @@ rec {
> [...]
> +            attr = elemAt attrPath n;
> +          in
> +          if s ? ${attr} then
> +            getAttrFromPath' (n + 1) s.${attr}
> +          else
> +            abort ("cannot find attribute '" + concatStringsSep "." attrPath + "'");
> +    in
> +    getAttrFromPath' 0;

Sure, I'll drop the commit. Not picky on this one.
