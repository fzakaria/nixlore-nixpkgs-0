From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.attrsets.mergeAttrsList: simplify
Date: Mon, 13 Jul 2026 02:51:04 +0000
Message-ID: <541292.rc3567781230@nixpkgs.nixlore.dev>
In-Reply-To: <541292.rc3567770439@nixpkgs.nixlore.dev>
References: <541292@nixpkgs.nixlore.dev> <541292.rc3567770439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541292#discussion_r3567781230
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
> @@ -2304,6 +2304,54 @@ runTests {
> [...]
> +        listToAttrs (
> +          genList (
> +            m:
> +            let
> +              # Integer divide n by two to create duplicate attributes
> +              str = "halfn${toString (n / 2)}m${toString m}";
> +            in
> +            nameValuePair str str

Never mind, I got confused by the two `genList`. But it still doesn't make sense because the same keys also have the same values, so we're not testing precedence.
