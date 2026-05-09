From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv.mkDerivation: follow-up performance improvements
Date: Sat, 09 May 2026 19:50:33 +0000
Message-ID: <513858.rc3213804973@nixpkgs.nixlore.dev>
In-Reply-To: <513858.rc3213723830@nixpkgs.nixlore.dev>
References: <513858@nixpkgs.nixlore.dev> <513858.rc3213723830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513858#discussion_r3213804973
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -539,7 +528,20 @@ let
>                # suffix. But we have some weird ones with run-time deps that are
>                # just used for their side-affects. Those might as well since the
>                # hash can't be the same. See #32986.
> -              hostSuffix = optionalString (!dontAddHostSuffix) stdenvHostSuffix;
> +              hostSuffix = optionalString (
> +                !(attrs ? outputHash)
> +                ||

Meh, I'll keep the current version.
