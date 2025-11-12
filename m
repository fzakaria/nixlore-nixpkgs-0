From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gxmatcheq-lv2: mark as linux-only
Date: Wed, 12 Nov 2025 21:37:09 +0000
Message-ID: <460919.rc2519893700@nixpkgs.nixlore.dev>
In-Reply-To: <460919.rc2518385256@nixpkgs.nixlore.dev>
References: <460919@nixpkgs.nixlore.dev> <460919.rc2518385256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460919#discussion_r2519893700
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gx/gxmatcheq-lv2/package.nix b/pkgs/by-name/gx/gxmatcheq-lv2/package.nix
> @@ -43,5 +43,6 @@ buildStdenv.mkDerivation (finalAttrs: {
>      description = "Matching Equalizer to apply EQ curve from one source to another source";
>      maintainers = with lib.maintainers; [ magnetophon ];
>      license = lib.licenses.gpl3;
> +    broken = stdenv.hostPlatform.isDarwin;

> /proc/cpuinfo is very Linux specific.

Hmm, so it probably never actually did build on darwin then.
Seems like I misremembered, since I can't find any evidence of it building on darwin.
Is there a place where I can make sure?

So I'll remove the ``broken`` line and will use ``platforms`` instead.
That doesn't need a comment, correct?
