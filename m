From: "BenZuckier" <BenZuckier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [backport 26.05] matrix-hookshot: 7.6.0 -> 7.6.2
Date: Fri, 13 Nov 2026 19:02:37 +0000
Message-ID: <587069.rc4567426318@nixpkgs.nixlore.dev>
In-Reply-To: <587069.patch.89b9df64eaaf@nixpkgs.nixlore.dev>
References: <587069@nixpkgs.nixlore.dev> <587069.patch.89b9df64eaaf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587069#discussion_r4567426318
X-GitHub-Login: BenZuckier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/matrix-hookshot/package.nix b/pkgs/by-name/ma/matrix-hookshot/package.nix
> @@ -70,6 +70,10 @@ stdenv.mkDerivation (finalAttrs: {
>      cp -r ${matrix-sdk-crypto-nodejs}/lib/node_modules/@matrix-org/matrix-sdk-crypto-nodejs \
>        node_modules/.pnpm/@matrix-org+matrix-sdk-crypto-nodejs@0.6.6/node_modules/@matrix-org/matrix-sdk-crypto-nodejs
>      chmod -R a+rwx node_modules/.pnpm/@matrix-org+matrix-sdk-crypto-nodejs@0.6.6/node_modules/@matrix-org/matrix-sdk-crypto-nodejs
> +    rm -rf node_modules/.pnpm/@matrix-org+matrix-sdk-crypto-nodejs@0.7.0/node_modules/@matrix-org/matrix-sdk-crypto-nodejs
> +    cp -r ${matrix-sdk-crypto-nodejs}/lib/node_modules/@matrix-org/matrix-sdk-crypto-nodejs \
> +      node_modules/.pnpm/@matrix-org+matrix-sdk-crypto-nodejs@0.7.0/node_modules/@matrix-org/matrix-sdk-crypto-nodejs
> +    chmod -R a+rwx node_modules/.pnpm/@matrix-org+matrix-sdk-crypto-nodejs@0.7.0/node_modules/@matrix-org/matrix-sdk-crypto-nodejs

hardcoding the two versions feels brittle if the deps update (again).
also, doing a+rwx will make non-executable files have 777 execute
plus, this is verbatim of the below.

maybe define in the let block above something like 

```nix
reinstallMatrixSdkCryptoNodejs = ''
    for dir in node_modules/.pnpm/@matrix-org+matrix-sdk-crypto-nodejs@*/node_modules/@matrix-org/matrix-sdk-crypto-nodejs; do
        [ -d "$dir" ] || continue
        rm -rf "$dir"
        cp -r "${matrix-sdk-crypto-nodejs}/lib/node_modules/@matrix-org/matrix-sdk-crypto-nodejs" "$dir"
        chmod -R u+w "$dir"
    done
'';
```

and then replace this (and the above lines) and the below (and its above lines) with `${reinstallMatrixSdkCryptoNodejs}`
