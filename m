From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.attrsets.concatMapAttrs: rewrite for efficiency
Date: Mon, 22 Jun 2026 14:48:58 +0000
Message-ID: <534062.rc3453154408@nixpkgs.nixlore.dev>
In-Reply-To: <534062.rc3452947411@nixpkgs.nixlore.dev>
References: <534062@nixpkgs.nixlore.dev> <534062.rc3452947411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534062#discussion_r3453154408
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -370,7 +371,11 @@ rec {
>  
>      :::
>    */
> -  concatMapAttrs = f: v: foldl' mergeAttrs { } (attrValues (mapAttrs f v));
> +  concatMapAttrs =
> +    f: v:
> +    listToAttrs (
> +      concatLists (reverseList (mapAttrsToList (name: value: attrsToList (f name value)) v))

I originally did it outside of the concatLists, and it was meaningfully slower. By doing it before concatenating, we have less elements to reverse if the user creates multiple attributes (and if they don't, there's no point of them using concatMapAttrs). Produces the same result, as verified by the repl and the test.
