From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-tuwunel: 1.9.0 -> 1.9.1
Date: Sat, 12 Sep 2026 16:26:02 +0000
Message-ID: <562613.rc3996836490@nixpkgs.nixlore.dev>
In-Reply-To: <562613.rc3996666625@nixpkgs.nixlore.dev>
References: <562613@nixpkgs.nixlore.dev> <562613.rc3996666625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562613#discussion_r3996836490
X-GitHub-Login: scvalex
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

Oh, I see.  Yes, let's include the upstream comment since it's more detailed.
