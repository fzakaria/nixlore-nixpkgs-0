From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ada: add simdutf as build input
Date: Fri, 23 Jan 2026 01:28:20 +0000
Message-ID: <482746.rc2719246779@nixpkgs.nixlore.dev>
In-Reply-To: <482746.patch.3386d08ee632@nixpkgs.nixlore.dev>
References: <482746@nixpkgs.nixlore.dev> <482746.patch.3386d08ee632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482746#discussion_r2719246779
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ad/ada/package.nix b/pkgs/by-name/ad/ada/package.nix
> @@ -3,27 +3,48 @@
> [...]
> -    tag = "v${version}";
> +    tag = "v${finalAttrs.version}";
>      hash = "sha256-2xrued35FRqmtZjrMTBtl5r/TB/pXNhhcKOfuwjxrhc=";
>    };
>  
> -  nativeBuildInputs = [ cmake ];
> +  patches = [
> +    ./use-nix-simdutf.patch

Try this https://github.com/cpm-cmake/CPM.cmake?tab=readme-ov-file#cpm_use_local_packages, may work without patching.
