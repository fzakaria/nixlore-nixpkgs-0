From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] build-support/vm: fix fillDiskWith*
Date: Fri, 24 Apr 2026 11:28:03 +0000
Message-ID: <513033.rc3137372508@nixpkgs.nixlore.dev>
In-Reply-To: <513033.rc3137258482@nixpkgs.nixlore.dev>
References: <513033@nixpkgs.nixlore.dev> <513033.rc3137258482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513033#discussion_r3137372508
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/vm/default.nix b/pkgs/build-support/vm/default.nix
> @@ -749,7 +751,7 @@ let
>              # (which have lots of circular dependencies) from barfing.
>              echo "unpacking Debs..."
>  
> -            for deb in $debs; do
> +            for deb in $debsInterspersed; do
>                if test "$deb" != "|"; then

Refactored the code a bit to avoid the trick and hopefully make things a bit more clear.
But this does really lock in `__structuredAttrs = true;` - let me know if you want this.
