From: "Limosine" <Limosine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-tuwunel: 1.9.0 -> 1.9.1
Date: Sat, 12 Sep 2026 15:51:00 +0000
Message-ID: <562613.rc3996734070@nixpkgs.nixlore.dev>
In-Reply-To: <562613.rc3996666625@nixpkgs.nixlore.dev>
References: <562613@nixpkgs.nixlore.dev> <562613.rc3996666625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562613#discussion_r3996734070
X-GitHub-Login: Limosine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/matrix-tuwunel/package.nix b/pkgs/by-name/ma/matrix-tuwunel/package.nix
> @@ -168,7 +155,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
>        export TUWUNEL_DATABASE_PATH="$(mktemp -d)/smoketest.db"
>      '';
>  
> -  doCheck = true;
> +  doCheck = !stdenv.hostPlatform.isStatic;

> The check phase reaches /etc/resolv.conf through libredirect, which works by LD_PRELOAD and is therefore inert in a statically linked binary. A static build would run the tests with no resolver configuration at all and fail before reaching them, so it packages without checking; the unit and integ jobs cover that code on the dynamic path.

https://github.com/matrix-construct/tuwunel/compare/v1.9.0...v1.9.1#diff-b4b08231ad4154725ea223e7749071af5d05f5b2844f0ff1057164045dc48269

I adjusted the derivation according to the upstream changes, do you want to include the reasoning from the upstream derivation?
