From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] draupnir: remove usage of mkYarnPackage, modernize
Date: Fri, 21 Nov 2025 16:14:13 +0000
Message-ID: <463630.rc2550281134@nixpkgs.nixlore.dev>
In-Reply-To: <463630.rc2549363595@nixpkgs.nixlore.dev>
References: <463630@nixpkgs.nixlore.dev> <463630.rc2549363595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463630#discussion_r2550281134
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dr/draupnir/package.nix b/pkgs/by-name/dr/draupnir/package.nix
> @@ -1,107 +1,111 @@
> [...]
>    };
>  
>    preBuild = ''
> +    # Replace matrix-sdk-crypto-nodejs with nixpkgs version
> +    rm -rf node_modules/@matrix-org/matrix-sdk-crypto-nodejs
> +    cp -r ${matrix-sdk-crypto-nodejs}/lib/node_modules/@matrix-org/matrix-sdk-crypto-nodejs \
> +      node_modules/@matrix-org/matrix-sdk-crypto-nodejs
> +    chmod -R a+rwx node_modules/@matrix-org/matrix-sdk-crypto-nodejs

I did that as I wasn't sure if we needed it in both phases, but we do delete node_modules in installPhase so we need to regenerate them. I'll see if I can remove the build in buildPhase and only so it once in installPhase.
