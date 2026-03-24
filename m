From: "xhalo32" <xhalo32@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildLakePackage, leanPackages: init
Date: Tue, 24 Mar 2026 10:09:23 +0000
Message-ID: <497946.rc2980425619@nixpkgs.nixlore.dev>
In-Reply-To: <497946.rc2978034245@nixpkgs.nixlore.dev>
References: <497946@nixpkgs.nixlore.dev> <497946.rc2978034245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497946#discussion_r2980425619
X-GitHub-Login: xhalo32
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/lake/default.nix b/pkgs/build-support/lake/default.nix
> @@ -0,0 +1,326 @@
> [...]
> +        args.buildPhase or ''
> +          runHook preBuild
> +
> +          local targets="${lib.concatStringsSep " " buildTargets}"
> +          echo "buildLakePackage: building ''${targets:-default targets}"
> +
> +          lake build --no-ansi $targets
> +

Also a really good point, I have updated my approach in my [latest reply](https://github.com/NixOS/nixpkgs/pull/497946#issuecomment-4116929491).
