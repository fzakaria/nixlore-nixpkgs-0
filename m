From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wrapGAppsNoGuiHook: fix cross usage for networkd-dispatcher
Date: Sat, 20 Dec 2025 07:18:02 +0000
Message-ID: <472023.rc2636884088@nixpkgs.nixlore.dev>
In-Reply-To: <472023.rc2636879221@nixpkgs.nixlore.dev>
References: <472023@nixpkgs.nixlore.dev> <472023.rc2636879221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472023#discussion_r2636884088
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -918,7 +918,7 @@ with pkgs;
>    };
>  
>    wrapGAppsNoGuiHook = callPackage ../build-support/setup-hooks/wrap-gapps-hook {
> -    makeWrapper = makeBinaryWrapper;
> +    makeWrapper = buildPackages.makeBinaryWrapper;

oh, just look at the output of `pkgsCross.aarch64-multiplatform.networkd-dispatcher`: `result/bin/networkd-dispatcher` is x86_64; `result/bin/.networkd-dispatcher-wrapped` is aarch64.
