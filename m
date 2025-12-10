From: "aMOPel" <aMOPel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/45] fetchDenoDeps: init
Date: Wed, 10 Dec 2025 10:35:58 +0000
Message-ID: <453904.rc2606106036@nixpkgs.nixlore.dev>
In-Reply-To: <453904.rc2604475811@nixpkgs.nixlore.dev>
References: <453904@nixpkgs.nixlore.dev> <453904.rc2604475811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453904#discussion_r2606106036
X-GitHub-Login: aMOPel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/deno/fetch-deno-deps/default.nix b/pkgs/build-support/deno/fetch-deno-deps/default.nix
> @@ -0,0 +1,226 @@
> [...]
> +
> +  transformDenoLock =
> +    {
> +      denoLock,
> +    }:
> +    lib.extendMkDerivation {
> +      constructDrv = stdenvNoCC.mkDerivation;
> +      extendDrvArgs =

Thank you for your help!

Evidently I didn't quite understand the functionality of `extendMkDerivation`, but i believe I got a better grasp of it now, after your input and experimenting with it in a little playground.

My understanding is that `args` (passed by the user) is the initial attrset. It is then merged with and overriden by the attrset I define in `extendDrvArgs`. `finalAttrs` refers to the argset after my override and is the attrset, which is passed to `constructDrv`.

`excludeDrvArgNames` just makes sure that an attr from `args`, which is not overriden by me, does not end up in `finalAttrs`. So what you're saying

> You'll want to add argument names to `excludeDrvArgNames` if you do not want them to be able overridden.

isn't accurate, right? For everything I explicitly define in my attrset in `extendDrvArgs`, I have full control over what is overridable by the user and what isn't. Only the args that I don't define could be overriden by the user without my knowledge, and that is what I could prevent when using `excludeDrvArgNames`. Every attr I explicitly define, gets passed to `constructDrv`, regardless of what I list inside `excludeDrvArgNames`.

the purpose of `excludeDrvArgNames` seems to be, to prevent args passed by the user to bleed into the derivation environment. which is especially handy for functions, since those can't be converted to strings and just throw errors.
