From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flang: update support and add flang-rt
Date: Wed, 05 Nov 2025 23:55:43 +0000
Message-ID: <452306.rc2496560165@nixpkgs.nixlore.dev>
In-Reply-To: <452306.patch.6014579a9532@nixpkgs.nixlore.dev>
References: <452306@nixpkgs.nixlore.dev> <452306.patch.6014579a9532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452306#discussion_r2496560165
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/cc-wrapper.sh b/pkgs/build-support/cc-wrapper/cc-wrapper.sh
> @@ -44,7 +44,7 @@ while (( "$n" < "$nParams" )); do
> 
>      case "$p" in
>          -[cSEM] | -MM) dontLink=1 ;;
> -        -cc1) cc1=1 ;;
> +        -cc1 | -fc1 ) cc1=1 ;;

Research: the `-fc1` flag in a flang command line tells flang to run in "frontend-only" mode, which is the compiler's internal frontend interface.

Docs: https://flang.llvm.org/docs/FlangDriver.html

It's the exact analogue of `-cc1` in `clang`.
