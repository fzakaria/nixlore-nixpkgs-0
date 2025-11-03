From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {libbladeRF,uhd}: fix darwin-aarch64 builds
Date: Mon, 03 Nov 2025 07:28:31 +0000
Message-ID: <457704.rc2485541513@nixpkgs.nixlore.dev>
In-Reply-To: <457704.patch.e2914ffd33b6@nixpkgs.nixlore.dev>
References: <457704@nixpkgs.nixlore.dev> <457704.patch.e2914ffd33b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457704#discussion_r2485541513
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/uh/uhd/package.nix b/pkgs/by-name/uh/uhd/package.nix
> @@ -32,213 +32,223 @@
> [...]
> -      python3.pkgs.six
> +(
> +  if stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64 then
> +    llvmPackages_20.stdenv
> +  else
> +    stdenv
> +).mkDerivation
> +  (finalAttrs: {

To minimize the diff, it'd be a bit better to use a `buildStdenv` variable in the `let in` above, and use it here. This PR change is still missing a description of the errors you get with the regular stdenv, and is still missing a link to a discussion or an attempt to discuss the failures with upstream.
