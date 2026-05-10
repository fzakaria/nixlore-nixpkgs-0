From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lib.types: small performance improvements
Date: Sun, 10 May 2026 12:17:19 +0000
Message-ID: <517843.rc3214829925@nixpkgs.nixlore.dev>
In-Reply-To: <517843.patch.db9c713393c7@nixpkgs.nixlore.dev>
References: <517843@nixpkgs.nixlore.dev> <517843.patch.db9c713393c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517843#discussion_r3214829925
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -107,10 +112,15 @@ let
>  
>    checkDefsForError =
>      check: loc: defs:
> -    let
> -      invalidDefs = filter (def: !check def.value) defs;
> -    in
> -    if invalidDefs != [ ] then { message = "Definition values: ${showDefs invalidDefs}"; } else null;
> +    if all (def: check def.value) defs then

`any` would return early if we invert this statement would be a bit faster on throwing the error if there are many defs
