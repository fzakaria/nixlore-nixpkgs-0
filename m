From: "de11n" <de11n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] patch-shebangs: optimize bash and add ANSI C implementation
Date: Thu, 22 Jan 2026 15:49:02 +0000
Message-ID: <482713.rc2717496985@nixpkgs.nixlore.dev>
In-Reply-To: <482713.patch.36971366b138@nixpkgs.nixlore.dev>
References: <482713@nixpkgs.nixlore.dev> <482713.patch.36971366b138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482713#discussion_r2717496985
X-GitHub-Login: de11n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/patch-shebangs.sh b/pkgs/build-support/setup-hooks/patch-shebangs.sh
> @@ -62,13 +62,19 @@ patchShebangs() {
> [...]
>          return 0
>      fi
>  
> -    local f
> +    # Create temp files once, reuse for all files (avoids mktemp per-file overhead)
> +    tmpFile=$(mktemp -t patchShebangs.XXXXXXXXXX)
> +    # shellcheck disable=SC2064
> +    trap "rm -f '$tmpFile' '$tmpFile.out'" RETURN

```suggestion
    trap "rm -f ''${tmpFile@Q} ''${tmpFile@Q}.out" RETURN
```

might be slightly more robust.
