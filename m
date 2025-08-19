From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptpad: 2025.3.0 -> 2025.6.0
Date: Tue, 19 Aug 2025 00:28:43 +0000
Message-ID: <434721.rc2283759982@nixpkgs.nixlore.dev>
In-Reply-To: <434721.rc2283610841@nixpkgs.nixlore.dev>
References: <434721@nixpkgs.nixlore.dev> <434721.rc2283610841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434721#discussion_r2283759982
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

(well, adding curl probably isn't correct because the builder shouldn't need to fetch anything; it looks like install-onlyoffice.sh got updated and needs patching again... I'll look into it over next weekend if you didn't find time to)
