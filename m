From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grayjay: build frontend in the main derivation; grayjay-libcurlshim: simplify
Date: Fri, 07 Aug 2026 19:20:50 +0000
Message-ID: <550255.rc3738230553@nixpkgs.nixlore.dev>
In-Reply-To: <550255.patch.0611220d257d@nixpkgs.nixlore.dev>
References: <550255@nixpkgs.nixlore.dev> <550255.patch.0611220d257d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550255#discussion_r3738230553
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/grayjay/package.nix b/pkgs/by-name/gr/grayjay/package.nix
> @@ -131,9 +133,20 @@ buildDotnetModule (finalAttrs: {
> [...]
> +
>    preBuild = ''
> +    pushd "$npmRoot"
> +    npm run build
> +    popd
>      rm -r Grayjay.ClientServer/wwwroot/web
> -    cp -r ${grayjay-frontend} Grayjay.ClientServer/wwwroot/web
> +    cp -r "$npmRoot/dist" Grayjay.ClientServer/wwwroot/web

I think there's a correctness argument to be made for keeping it a separate derivation with its own hooks and ability to be overridden even though this is less overall code; the frontend is its own subproject after all. There's strong precedent with `stalwart`'s `stalwart-webadmin`.
