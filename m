From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv.mkDerivation: follow-up performance improvements
Date: Sat, 09 May 2026 18:52:08 +0000
Message-ID: <513858.rc3213726598@nixpkgs.nixlore.dev>
In-Reply-To: <513858.patch.152d862bb082@nixpkgs.nixlore.dev>
References: <513858@nixpkgs.nixlore.dev> <513858.patch.152d862bb082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513858#discussion_r3213726598
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -228,7 +228,10 @@ let
>  
>    canExecuteHostOnBuild = buildPlatform.canExecute hostPlatform;
>    defaultHardeningFlags =
> -    (if stdenvHasCC then stdenv.cc else { }).defaultHardeningFlags or knownHardeningFlags;
> +    if stdenvHasCC then
> +      (stdenv.cc.defaultHardeningFlags or knownHardeningFlags)
> +    else
> +      knownHardeningFlags;

It seems like when `!stdenvHasCC`, `stdenv.cc` is `null`. So this could probably just be `defaultHardeningFlags = stdenv.cc.defaultHardeningFlags or knownHardeningFlags;`?
