From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shadcn: unbreak
Date: Fri, 14 Nov 2025 04:51:46 +0000
Message-ID: <461091.rc2525734929@nixpkgs.nixlore.dev>
In-Reply-To: <461091.rc2524656695@nixpkgs.nixlore.dev>
References: <461091@nixpkgs.nixlore.dev> <461091.rc2524656695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461091#discussion_r2525734929
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shadcn/package.nix b/pkgs/by-name/sh/shadcn/package.nix
> @@ -55,6 +55,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>      # cleanup
>      rm -r $out/lib/packages/{cli,shadcn/src}
>      find $out/lib/packages/shadcn -name '*.ts' -delete
> +    find $out/lib/node_modules -xtype l -delete

I will set `dontCheckForBrokenSymlinks` here instead of removing broken symlinks

https://github.com/NixOS/nixpkgs/pull/461250#discussion_r2525658329
