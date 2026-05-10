From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lib.types: small performance improvements
Date: Sun, 10 May 2026 18:14:45 +0000
Message-ID: <517843.rc3215295932@nixpkgs.nixlore.dev>
In-Reply-To: <517843.rc3214829925@nixpkgs.nixlore.dev>
References: <517843@nixpkgs.nixlore.dev> <517843.rc3214829925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517843#discussion_r3215295932
X-GitHub-Login: llakala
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

Wouldn't it be identical? With the current version, if one def fails, I would expect it to exit early.
