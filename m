From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-wrapper: fix `import std` support with Clang + LLVM libc++
Date: Fri, 01 May 2026 09:50:15 +0000
Message-ID: <514323.rc3172795188@nixpkgs.nixlore.dev>
In-Reply-To: <514323@nixpkgs.nixlore.dev>
References: <514323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514323#discussion_r3172795188
X-GitHub-Login: balsoft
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

1. Quote to prevent accidentally passing arguments (could happen with something exotic like `-isystem "-e"`)
2. Use `printf`

```suggestion
  printf "%s" "$path${after:+':'}$after"
```
