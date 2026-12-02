From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] squeak: migrate to by-name, use finalAttrs, inline let bindings
Date: Wed, 02 Dec 2026 14:53:51 +0000
Message-ID: <591381.rc4771456340@nixpkgs.nixlore.dev>
In-Reply-To: <591381.patch.0d5b964924a3@nixpkgs.nixlore.dev>
References: <591381@nixpkgs.nixlore.dev> <591381.patch.0d5b964924a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591381#discussion_r4771456340
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sq/squeak/package.nix b/pkgs/by-name/sq/squeak/package.nix
> @@ -179,7 +174,7 @@ stdenv.mkDerivation {
>        # C23 default rejects implicit declarations (e.g. close() without <unistd.h>).
>        "-std=gnu17"
>      ]
> -    ++ (lib.optionals stdenv.cc.isClang [
> +    ++ (lib.optionals clangStdenv.cc.isClang [

this check feels a little silly...?
