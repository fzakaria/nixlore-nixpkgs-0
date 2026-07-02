From: "HigherOrderLogic" <HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildGoModule: supported structuredAttrs with subPackages
Date: Thu, 02 Jul 2026 15:27:30 +0000
Message-ID: <519903.rc3514245020@nixpkgs.nixlore.dev>
In-Reply-To: <519903.patch.f52e868a2efa@nixpkgs.nixlore.dev>
References: <519903@nixpkgs.nixlore.dev> <519903.patch.f52e868a2efa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519903#discussion_r3514245020
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/go/module.nix b/pkgs/build-support/go/module.nix
> @@ -320,10 +320,15 @@ lib.extendMkDerivation {
> [...]
>                getGoDirs() {
> -                local type;
> -                type="$1"
> -                if [ -n "$subPackages" ]; then
> -                  echo "$subPackages" | sed "s,\(^\| \),\1./,g"
> +                local -r type="$1"
> +
> +                # Support strucuredAttrs, they are not space seperated

England. :)
