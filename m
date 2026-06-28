From: "uku3lig" <uku3lig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildFHSEnv, appimageTools: support finalAttrs
Date: Sun, 28 Jun 2026 17:16:17 +0000
Message-ID: <498806.rc3488252746@nixpkgs.nixlore.dev>
In-Reply-To: <498806.rc3487601658@nixpkgs.nixlore.dev>
References: <498806@nixpkgs.nixlore.dev> <498806.rc3487601658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498806#discussion_r3488252746
X-GitHub-Login: uku3lig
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

Okay, took me a bit to wrap my head around but add lib.makeOverridable makes sense for buildFhsEnv; though maybe another option would be for the derivation to inherit all the arguments, prefix all of them with finalAttrs and not use makeOverridable? I'm not sure which one would be the most idiomatic.

As for extraInstallCommands, if i understand well we have to prefix is with finalAttrs, which is fine by me; however, should we do this with every single argument?
