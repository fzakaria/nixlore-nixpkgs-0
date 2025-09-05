From: "christoph-heiss" <christoph-heiss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] floorp: drop, replace with floorp-bin; init at 12.1.4
Date: Fri, 05 Sep 2025 18:10:48 +0000
Message-ID: <439994.rc2325742442@nixpkgs.nixlore.dev>
In-Reply-To: <439994.rc2325683434@nixpkgs.nixlore.dev>
References: <439994@nixpkgs.nixlore.dev> <439994.rc2325683434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439994#discussion_r2325742442
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/floorp-bin-unwrapped/package.nix b/pkgs/by-name/fl/floorp-bin-unwrapped/package.nix
> @@ -0,0 +1,133 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +  ''
> +  + (
> +    if stdenv.hostPlatform.isDarwin then
> +      ''
> +        mkdir -p $out/Applications
> +        mv Firefox*.app "$out/Applications/Floorp.app"

Thanks for the review and testing! 

> The built package doesn't start though

I will be able to test myself on a x86_64-based Mac on Monday probably, so I can debug it by myself if needed.
