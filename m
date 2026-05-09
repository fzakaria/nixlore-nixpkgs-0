From: "SkohTV" <SkohTV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] immichframe: refactor, add updateScript, and 1.0.29.0 -> 1.0.33.0
Date: Sat, 09 May 2026 11:59:50 +0000
Message-ID: <513463.rc3213112805@nixpkgs.nixlore.dev>
In-Reply-To: <513463.rc3209178476@nixpkgs.nixlore.dev>
References: <513463@nixpkgs.nixlore.dev> <513463.rc3209178476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513463#discussion_r3213112805
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/immichframe/package.nix b/pkgs/by-name/im/immichframe/package.nix
> @@ -71,10 +53,20 @@ writeShellApplication {
> [...]
> -    exec ${lib.getExe publishApi} "$@"
> +    exec ${lib.getExe api} "$@"
>    '';
>  
> -  passthru.tests = { inherit (nixosTests) immichframe; };
> +  passthru = {
> +    inherit api frontend;
> +    updateScript = _experimental-update-script-combinators.sequence [

Oh, I didn't know we could update this way
Thanks for the link !
