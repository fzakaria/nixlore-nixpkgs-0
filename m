From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lib.lists: performance improvements
Date: Wed, 24 Jun 2026 21:26:32 +0000
Message-ID: <522834.rc3470422069@nixpkgs.nixlore.dev>
In-Reply-To: <522834.patch.4b623fa2b847@nixpkgs.nixlore.dev>
References: <522834@nixpkgs.nixlore.dev> <522834.patch.4b623fa2b847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522834#discussion_r3470422069
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/lists.nix b/lib/lists.nix
> @@ -1122,9 +1129,10 @@ rec {
>    reverseList =
>      xs:
>      let
> -      l = length xs;
> +      # subtract one to save an __sub call on every element
> +      max = length xs - 1;

`max` is already the name of a `lib` function, so I think it’d be nice if we avoided shadowing here.
