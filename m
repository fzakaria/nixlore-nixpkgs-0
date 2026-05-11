From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/check-meta: verify that licenses aren't derivations
Date: Mon, 11 May 2026 03:13:21 +0000
Message-ID: <518906.rc3216167383@nixpkgs.nixlore.dev>
In-Reply-To: <518906.patch.ab2fe22124e9@nixpkgs.nixlore.dev>
References: <518906@nixpkgs.nixlore.dev> <518906.patch.ab2fe22124e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518906#discussion_r3216167383
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/meta-types.nix b/pkgs/stdenv/generic/meta-types.nix
> @@ -103,6 +103,11 @@ lib.fix (self: {
>            ) (attrNames attrs);
>      };
>  
> +  isDerivation = {

Calling the type `isDerivation` is strange. It should just be called `derivation`.

Additionally `verify = v: lib.isDerivation v;` can be replaced with just `verify = lib.isDerivation;`.
