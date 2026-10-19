From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/affine-server: init
Date: Mon, 19 Oct 2026 21:50:27 +0000
Message-ID: <573013.rc4319232727@nixpkgs.nixlore.dev>
In-Reply-To: <573013.patch.3747bad38151@nixpkgs.nixlore.dev>
References: <573013@nixpkgs.nixlore.dev> <573013.patch.3747bad38151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573013#discussion_r4319232727
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/af/affine-server/package.nix b/pkgs/by-name/af/affine-server/package.nix
> @@ -0,0 +1,252 @@
> [...]
> +
> +    ${lib.getExe mYarn} affine @affine/web build
> +    ${lib.getExe mYarn} affine @affine/admin build
> +    ${lib.getExe mYarn} affine @affine/mobile build
> +
> +    ${lib.getExe mYarn} workspaces focus @affine/server --production
> +
> +    ${lib.getExe mYarn} workspace @affine/server prisma generate

```suggestion
    yarn workspace @affine/server build

    yarn affine @affine/web build
    yarn affine @affine/admin build
    yarn affine @affine/mobile build

    yarn workspaces focus @affine/server --production

    yarn workspace @affine/server prisma generate
```
same as above
