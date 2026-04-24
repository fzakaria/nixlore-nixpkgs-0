From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] build-support/vm: fix fillDiskWith*
Date: Fri, 24 Apr 2026 11:08:29 +0000
Message-ID: <513033.rc3137275509@nixpkgs.nixlore.dev>
In-Reply-To: <513033.rc3137258482@nixpkgs.nixlore.dev>
References: <513033@nixpkgs.nixlore.dev> <513033.rc3137258482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513033#discussion_r3137275509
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

No, as far as I understand it, the "unpacking Debs" part doesn't care about the grouping so it uses the default `IFS` and just ignores the extra custom `|` separator when it is looping over it.

Then during "installing Debs" it uses `IFS="|"` to split up the debs into groups to run `/usr/bin/dpkg --install` for multiple packages at once (I assume because of dependencies that have been figured out in some previous step).
