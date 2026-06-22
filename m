From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.attrsets.concatMapAttrs: rewrite for efficiency
Date: Mon, 22 Jun 2026 14:22:42 +0000
Message-ID: <534062.rc3452947411@nixpkgs.nixlore.dev>
In-Reply-To: <534062.patch.1c53d25f587f@nixpkgs.nixlore.dev>
References: <534062@nixpkgs.nixlore.dev> <534062.patch.1c53d25f587f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534062#discussion_r3452947411
X-GitHub-Login: MattSturgeon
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

Q: if we keep the reverse order, should it be per-attrset or over the whole list?
```suggestion
      reverseList (concatLists (mapAttrsToList (name: value: attrsToList (f name value)) v))
```
