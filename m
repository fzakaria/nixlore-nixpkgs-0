From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildFHSEnv, appimageTools: support finalAttrs
Date: Sun, 28 Jun 2026 10:41:32 +0000
Message-ID: <498806.rc3487737595@nixpkgs.nixlore.dev>
In-Reply-To: <498806.rc3487601658@nixpkgs.nixlore.dev>
References: <498806@nixpkgs.nixlore.dev> <498806.rc3487601658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498806#discussion_r3487737595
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

i tried some local tests, excluding the args will not make them overridable (also by not excluding the args they are also not overridable)

i think the correct solution is to wrap the extendMkDrv call with makeOverridable and use override to replace the args directly

for example

https://github.com/NixOS/nixpkgs/blob/f135e0877969a894712be58a8590cdcbb77dc811/pkgs/build-support/buildenv/default.nix#L21

https://github.com/NixOS/nixpkgs/blob/f135e0877969a894712be58a8590cdcbb77dc811/pkgs/build-support/fetchgit/default.nix#L39
