From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frobby: fix dylib rpath on darwin
Date: Wed, 13 May 2026 18:23:16 +0000
Message-ID: <519868.rc3236551382@nixpkgs.nixlore.dev>
In-Reply-To: <519868.patch.68ce3bba239b@nixpkgs.nixlore.dev>
References: <519868@nixpkgs.nixlore.dev> <519868.patch.68ce3bba239b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519868#discussion_r3236551382
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/frobby/package.nix b/pkgs/by-name/fr/frobby/package.nix
> @@ -18,6 +18,9 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    buildInputs = [
>      gmp
> +  ]
> +  ++ lib.optionals stdenv.hostPlatform.isDarwin [

Is there a reason why this a `buildInput` as opposed to a `nativeBuildInput`?
