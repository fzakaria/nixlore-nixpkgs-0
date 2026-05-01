From: "gen740" <gen740@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-wrapper: fix `import std` support with Clang + LLVM libc++
Date: Fri, 01 May 2026 18:06:55 +0000
Message-ID: <514323.rc3174485160@nixpkgs.nixlore.dev>
In-Reply-To: <514323.rc3172795188@nixpkgs.nixlore.dev>
References: <514323@nixpkgs.nixlore.dev> <514323.rc3172795188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514323#discussion_r3174485160
X-GitHub-Login: gen740
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/clang-scan-deps-wrapper.sh b/pkgs/build-support/cc-wrapper/clang-scan-deps-wrapper.sh
> @@ -0,0 +1,46 @@
> [...]
> +        -idirafter)
> +            shift
> +            after=$after${after:+':'}$1
> +            ;;
> +    esac
> +    shift
> +  done
> +  echo $path${after:+':'}$after

This change is reasonable, but the wrapper is essentially the same as https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/compilers/llvm/common/clang-tools/wrapper. Consequently, this script also has the same issue.
