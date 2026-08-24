From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prettier: 3.8.3 -> 3.9.6
Date: Mon, 24 Aug 2026 07:16:45 +0000
Message-ID: <555896.rc3841365274@nixpkgs.nixlore.dev>
In-Reply-To: <555896.patch.59357f6554eb@nixpkgs.nixlore.dev>
References: <555896@nixpkgs.nixlore.dev> <555896.patch.59357f6554eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555896#discussion_r3841365274
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prettier/pnpm-lock_prettier-oxc-wasm-parser.patch b/pkgs/by-name/pr/prettier/pnpm-lock_prettier-oxc-wasm-parser.patch
> @@ -1,61 +1,72 @@
>  --- /dev/null	2026-05-11 13:04:22
>  +++ ./pnpm-lock.yaml	2026-05-11 12:52:25
> -@@ -0,0 +1,59 @@
> +@@ -0,0 +1,70 @@
>  +lockfileVersion: '9.0'
>  +
> ++settings:
> ++  autoInstallPeers: true

I don't think we want [this](https://pnpm.io/settings/peer-dependencies#autoinstallpeers):

> When `true`, any missing non-optional peer dependencies are automatically installed.

IIUC, at best, it can result in the build failing because it tries to download additional files.

If there is a good reason for this option, please make sure to include it in the commit and/or a comment.

If this file is copied verbatim from upstream, we should probably fetch it at build time.
