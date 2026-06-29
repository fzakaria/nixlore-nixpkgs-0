From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildFHSEnv, appimageTools: support finalAttrs
Date: Mon, 29 Jun 2026 17:04:32 +0000
Message-ID: <498806.rc3493436340@nixpkgs.nixlore.dev>
In-Reply-To: <498806.rc3487601658@nixpkgs.nixlore.dev>
References: <498806@nixpkgs.nixlore.dev> <498806.rc3487601658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498806#discussion_r3493436340
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-fhsenv-bubblewrap/default.nix b/pkgs/build-support/build-fhsenv-bubblewrap/default.nix
> @@ -11,342 +11,345 @@
> [...]
> -    optionalString
> -    splitString
> -    ;
> -
> -  inherit (lib.attrsets) removeAttrs;
> +lib.extendMkDerivation {
> +  constructDrv = stdenv.mkDerivation;
> +  excludeDrvArgNames = [

> maybe another option would be for the derivation to inherit all the arguments, prefix all of them with finalAttrs and not use makeOverridable

I think most would prefer wrapping it with makeOverridable. Passing those args to mkdrv would cause args to be passed as envvars causing unnecessary rebuilds (and might cause side effects)

> if i understand well we have to prefix is with finalAttrs

you need to read what's passed into the call. `bin` is a local let-in so there's no `finalAttrs.bin` to pass. for `executableNames`, yes
