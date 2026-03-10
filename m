From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-authentication-service: fix cross compile
Date: Tue, 10 Mar 2026 07:30:52 +0000
Message-ID: <495369.rc2909884831@nixpkgs.nixlore.dev>
In-Reply-To: <495369.rc2908244918@nixpkgs.nixlore.dev>
References: <495369@nixpkgs.nixlore.dev> <495369.rc2908244918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495369#discussion_r2909884831
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/matrix-authentication-service/package.nix b/pkgs/by-name/ma/matrix-authentication-service/package.nix
> @@ -72,10 +72,26 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> -  preBuild = ''
> -    make -C policies
> -    (cd "$npmRoot" && npm run build)
> -  '';
> +  preBuild =
> +    let
> +      rustTarget = stdenv.hostPlatform.rust.rustcTarget;
> +      rustTargetUnderscore = builtins.replaceStrings [ "-" ] [ "_" ] rustTarget;

Should I open a new PR to apply this fix ?
