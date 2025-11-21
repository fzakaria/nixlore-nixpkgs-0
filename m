From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] draupnir: remove usage of mkYarnPackage, modernize
Date: Fri, 21 Nov 2025 16:06:59 +0000
Message-ID: <463630.rc2550259406@nixpkgs.nixlore.dev>
In-Reply-To: <463630.rc2549358975@nixpkgs.nixlore.dev>
References: <463630@nixpkgs.nixlore.dev> <463630.rc2549358975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463630#discussion_r2550259406
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dr/draupnir/package.nix b/pkgs/by-name/dr/draupnir/package.nix
> @@ -1,107 +1,111 @@
> [...]
> -    runHook preInstall
> +  postInstall = ''
> +    # Replace matrix-sdk-crypto-nodejs with nixpkgs version
> +    nodeCryptoPath="$out/lib/node_modules/draupnir/node_modules/@matrix-org/matrix-sdk-crypto-nodejs"
> +    rm -rf "$nodeCryptoPath"
> +    cp -r ${matrix-sdk-crypto-nodejs}/lib/node_modules/@matrix-org/matrix-sdk-crypto-nodejs \
> +      "$nodeCryptoPath"
> +    chmod -R a+rwx "$nodeCryptoPath"

I think theres some specific permissions they need so I can figure that out. I believe they probably only need r-x, since they need to be executable to be used and readable to well, be read. I just did rwx as a hack but will see if I can remove w. when copied to the nix store the write permission is removed anyways though.
