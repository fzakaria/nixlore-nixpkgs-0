From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.types.submoduleWith: add onlyDefinesConfig parameter
Date: Sun, 14 Sep 2025 16:01:39 +0000
Message-ID: <437972.rc2347411017@nixpkgs.nixlore.dev>
In-Reply-To: <437972.rc2311863535@nixpkgs.nixlore.dev>
References: <437972@nixpkgs.nixlore.dev> <437972.rc2311863535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437972#discussion_r2347411017
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -1195,11 +1196,21 @@ let
> [...]
>                { value, file }:
> -              if isAttrs value && shorthandOnlyDefinesConfig then
> +              if isAttrs value && (onlyDefinesConfig || shorthandOnlyDefinesConfig) then
>                  {
>                    _file = file;
>                    config = value;
>                  }
> +              else if isFunction value && onlyDefinesConfig then

> It would be a bit suprising to get different import logic

True, but I haven't made up my mind on this yet.

Maybe a different perspective: this option makes it impossible to declare any options or imports.
Perhaps we should reframe it as "definitions only" evaluation? I don't think we can make it an `evalModules` flag; instead `evalModules` would have to be made aware of *two* sets of modules: the ones that declare (and define) stuff, and the ones that only define.

This is a lot like `types.record` (as of yet WIP, https://github.com/NixOS/nixpkgs/pull/334680) and if we were to use that instead, it would also yield better performance, as it won't have to re-evaluate the options hierarchy for each instance of the submodule (i.e. when it's in an `attrsOf` or similar where multiple of those attributes contain the submodule, as is usually the case).
