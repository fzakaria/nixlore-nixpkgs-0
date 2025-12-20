From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wrapGAppsNoGuiHook: fix cross usage for networkd-dispatcher
Date: Sat, 20 Dec 2025 07:14:53 +0000
Message-ID: <472023.rc2636879221@nixpkgs.nixlore.dev>
In-Reply-To: <472023.patch.08b7d845bb61@nixpkgs.nixlore.dev>
References: <472023@nixpkgs.nixlore.dev> <472023.patch.08b7d845bb61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472023#discussion_r2636879221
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

@SuperSandro2000  i don't think this is right. take a look at `nix-build -A pkgsCross.aarch64-multiplatform.dialect`. `file result/bin/dialect` shows a x86_64 ELF (assuming x86_64 builder), but `result/bin/.dialect-wrapped` is a `python3-aarch64-unknown-linux-gnu` script. before this change they're both aarch64.

it's possible that package is doing something wrong and this just revealed an existing bug, but `nix-build -A pkgsCross.aarch64-multiplatform.networkd-dispatcher` works without this change to `wrapGAppsNoGuiHook`: so how did you arrive at this?
