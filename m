From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_skim:_4.0.0_=E2=86=92_4.7.0?=
Date: Fri, 12 Jun 2026 08:02:14 +0000
Message-ID: <530891.rc3401686783@nixpkgs.nixlore.dev>
In-Reply-To: <530891.patch.65dda84778e7@nixpkgs.nixlore.dev>
References: <530891@nixpkgs.nixlore.dev> <530891.patch.65dda84778e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530891#discussion_r3401686783
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sk/skim/package.nix b/pkgs/by-name/sk/skim/package.nix
> @@ -24,14 +24,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
>      repo = "skim";
>      tag = "v${finalAttrs.version}";
> -    hash = "sha256-1ckQ9ZWf4PWgRxE8jtQL7yuitPGvgebNJFPMWQ3xdrU=";
> +    hash = "sha256-ek+h/MWxvUZKfUKSYL501+qqwFKHifopj2PicvnEr0Y=";
>    };
> 
>    postPatch = ''
>      sed -i -e "s|expand('<sfile>:h:h')|'$out'|" plugin/skim.vim

Shouldn't be a blocker since this is not part of the update, but I'd recommend using here `substituteInPlace`, since there are no regex features required or used in this `sed` expression, and `substituteInPlace with `--replace-fail` will notify you if this is no longer relevant or whatever.
