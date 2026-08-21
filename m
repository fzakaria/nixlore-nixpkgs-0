From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] terragrunt: cleanup and enable tests
Date: Fri, 21 Aug 2026 16:17:48 +0000
Message-ID: <555124.rc3831857973@nixpkgs.nixlore.dev>
In-Reply-To: <555124.patch.dce52e95b642@nixpkgs.nixlore.dev>
References: <555124@nixpkgs.nixlore.dev> <555124.patch.dce52e95b642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555124#discussion_r3831857973
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/terragrunt/package.nix b/pkgs/by-name/te/terragrunt/package.nix
> @@ -1,53 +1,136 @@
> [...]
> -  doCheck = false;
> +  excludedPackages = [
> +    "test/flake"
> +  ];
>  
>    ldflags = [
>      "-s"
> +    "-w"

-s implies -w so this isn't needed
