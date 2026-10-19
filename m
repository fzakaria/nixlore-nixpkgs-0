From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/affine-server: init
Date: Mon, 19 Oct 2026 21:57:34 +0000
Message-ID: <573013.rc4319289570@nixpkgs.nixlore.dev>
In-Reply-To: <573013.patch.3747bad38151@nixpkgs.nixlore.dev>
References: <573013@nixpkgs.nixlore.dev> <573013.patch.3747bad38151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573013#discussion_r4319289570
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/af/affine-server/package.nix b/pkgs/by-name/af/affine-server/package.nix
> @@ -0,0 +1,252 @@
> [...]
> +    cp -r ./packages/frontend/apps/web/dist $out/static
> +    cp -r ./packages/frontend/admin/dist $out/static/admin
> +    cp -r ./packages/frontend/apps/mobile/dist $out/static/mobile
> +
> +    mkdir -p $out/bin
> +
> +    makeBinaryWrapper ${nodejs}/bin/node $out/bin/affine-server-predeploy \
> +      --chdir "$out" \

```suggestion
    mkdir -p $out/lib $out/bin
    cp -r ./packages/backend/server $out/lib/affine-server
    cp -r ./node_modules $out/lib/affine-server/

    cp -r ./packages/frontend/apps/web/dist $out/lib/affine-server/static
    cp -r ./packages/frontend/admin/dist $out/lib/affine-server/static/admin
    cp -r ./packages/frontend/apps/mobile/dist $out/lib/affine-server/static/mobile

    makeBinaryWrapper ${nodejs}/bin/node $out/bin/affine-server-predeploy \
      --chdir "$out/lib/affine-server" \
```

putting the server tree and `node_modules` at the root of `$out` pollutes it, you can put stuff in `$out/lib/affine-server` instead
