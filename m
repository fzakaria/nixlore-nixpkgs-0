From: "howtonotwin" <howtonotwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-wrapper: fix `import std` support with Clang + LLVM libc++
Date: Mon, 04 May 2026 15:24:14 +0000
Message-ID: <514323.rc3182613628@nixpkgs.nixlore.dev>
In-Reply-To: <514323.r4220976648@nixpkgs.nixlore.dev>
References: <514323@nixpkgs.nixlore.dev> <514323.r4220976648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514323#discussion_r3182613628
X-GitHub-Login: howtonotwin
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
> +  printf "%s" "$path${after:+':'}$after"

```suggestion
  printf "%s" "$path${after:+:}$after"
```

The word after `+` in a `${var+word}` expansion is not actually subject to quote removal before being pasted in. `${var:+':'}` expands to the three characters `':'` when `$var` is set. It still works in most of the places you use it because you use it outside of double quotes, but here you get a literal `':'` in the stdout of this function and then a literal `':'` in the environment string. `clang-scan-deps` then thinks the quote characters are part of the paths on either side of the `:`, fails to find those paths, ignores them, and then fails badly if they were actually important.

(AFAIK, `:` is not even special to the shell. It doesn't need to be quoted anywhere!)
