From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptpad: 2025.3.0 -> 2025.6.0
Date: Mon, 18 Aug 2025 22:06:15 +0000
Message-ID: <434721.rc2283596780@nixpkgs.nixlore.dev>
In-Reply-To: <434721.patch.447aaff2fd16@nixpkgs.nixlore.dev>
References: <434721@nixpkgs.nixlore.dev> <434721.patch.447aaff2fd16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434721#discussion_r2283596780
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/cryptpad/package.nix b/pkgs/by-name/cr/cryptpad/package.nix
> @@ -148,7 +149,10 @@ buildNpmPackage {
>        --run "if ! [ -d customize ]; then \"${lib.getExe nodejs}\" \"$out_cryptpad/scripts/build.js\"; fi"
>    '';
>  
> -  passthru.tests.cryptpad = nixosTests.cryptpad;
> +  passthru = {
> +    tests.cryptpad = nixosTests.cryptpad;
> +    updateScript = nix-update-script { };

(I thought this was the default? at least that ryant-m tries anyway... the problem is that this doesn't build with just an update)
