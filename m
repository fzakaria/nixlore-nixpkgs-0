From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] build-support/vm: fix fillDiskWith*
Date: Fri, 24 Apr 2026 11:05:02 +0000
Message-ID: <513033.rc3137258482@nixpkgs.nixlore.dev>
In-Reply-To: <513033.patch.85bdfb8ba6f9@nixpkgs.nixlore.dev>
References: <513033@nixpkgs.nixlore.dev> <513033.patch.85bdfb8ba6f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513033#discussion_r3137258482
X-GitHub-Login: matthiasbeyer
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

Did you forget to use the `IFS` trick here? 😆
