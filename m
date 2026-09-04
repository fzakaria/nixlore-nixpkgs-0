From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stdenv/problems: use generated problems for legacy field values
Date: Fri, 04 Sep 2026 10:25:33 +0000
Message-ID: <557381.rc3933088140@nixpkgs.nixlore.dev>
In-Reply-To: <557381.rc3881383669@nixpkgs.nixlore.dev>
References: <557381@nixpkgs.nixlore.dev> <557381.rc3881383669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557381#discussion_r3933088140
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -450,6 +450,9 @@ let
>    #   meta = checkMeta.commonMeta hostPlatform { inherit validity attrs pos references; };
>    #   validity = checkMeta.assertValidity hostPlatform { inherit meta attrs; };
>    commonMeta =
> +    let
> +      completeMetaProblems' = completeMetaProblems config;

Mhm, I see your point but after moving it around I felt like that isn't the right call. There is only one consumer of it and until then we don't have to "clutter" the outer scope IMO.

I'd argue the readability is fine like this because otherwise it requires a comment explaining what it is for. Like this it is tied to just the `commonMeta : : hostPlatform :: Attrs` thunk and not the whole (already too large) let-in statement surrounding it.

If you strongly oppose I'm happy to change it but it does feel like we can do bike shedding on this forever 😅
