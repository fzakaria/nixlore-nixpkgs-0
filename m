From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shadcn: unbreak
Date: Thu, 13 Nov 2025 19:20:17 +0000
Message-ID: <461091.rc2524656695@nixpkgs.nixlore.dev>
In-Reply-To: <461091.patch.81ec0d986b2b@nixpkgs.nixlore.dev>
References: <461091@nixpkgs.nixlore.dev> <461091.patch.81ec0d986b2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461091#discussion_r2524656695
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shadcn/package.nix b/pkgs/by-name/sh/shadcn/package.nix
> @@ -55,6 +55,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>      # cleanup
>      rm -r $out/lib/packages/{cli,shadcn/src}
>      find $out/lib/packages/shadcn -name '*.ts' -delete
> +    find $out/lib/node_modules -xtype l -delete

I couldn't figure out from the `find` man page if `-follow` is the default for symbolic links. But using `-xtype` is the safer option either way if we're targeting just the symlinks.

My concern with this however, is that it'll delete _all_ symlinks, as opposed to just the dangling/broken ones as mentioned in the linked issue. Is this intentional? If so, why?
