From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipatool: fix build with proxyVendor
Date: Mon, 13 Jul 2026 20:22:31 +0000
Message-ID: <541418.rc3573880011@nixpkgs.nixlore.dev>
In-Reply-To: <541418.patch.8814f3ae1a8e@nixpkgs.nixlore.dev>
References: <541418@nixpkgs.nixlore.dev> <541418.patch.8814f3ae1a8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541418#discussion_r3573880011
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ip/ipatool/package.nix b/pkgs/by-name/ip/ipatool/package.nix
> @@ -18,7 +18,15 @@ buildGoModule (finalAttrs: {
> [...]
> +
> +  # Fixes "import lookup disabled by -mod=vendor" for onepassword-sdk-go on macOS
> +  proxyVendor = true;
> +
> +  # Fixes "unable to open output file '/homeless-shelter/.cache/clang/ModuleCache/" on macOS
> +  preBuild = ''
> +    export HOME=$(mktemp -d)
> +  '';

Use writableTmpDirAsHomeHook
