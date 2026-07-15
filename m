From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] glibc: read a per-DSO resolution-cache note (stat-storm #481620)
Date: Wed, 15 Jul 2026 05:53:00 +0000
Message-ID: <535735.rc3584794395@nixpkgs.nixlore.dev>
In-Reply-To: <535735.patch.db1e6a1a9ad2@nixpkgs.nixlore.dev>
References: <535735@nixpkgs.nixlore.dev> <535735.patch.db1e6a1a9ad2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535735#discussion_r3584794395
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/generate-ld-cache.sh b/pkgs/build-support/setup-hooks/generate-ld-cache.sh
> @@ -0,0 +1,138 @@
> [...]
> +    bytes=$(od -A n -N 18 -t u1 "$1" | tr '\n' ' ')
> +    read -r -a b <<< "$bytes"
> +    local etype
> +    if [ "${b[5]:-0}" -eq 2 ]; then
> +        etype=$(( ${b[16]:-0} * 256 + ${b[17]:-0} ))
> +    else
> +        etype=$(( ${b[16]:-0} + ${b[17]:-0} * 256 ))
> +    fi

To be on the safe side, should this handle all possible values explicitly?

```suggestion
    byte_order="${b[5]:-0}"
    case "${byte_order}" in
    1)
        etype=$(( ${b[16]:-0} + ${b[17]:-0} * 256 ))
        ;;
    2)
        etype=$(( ${b[16]:-0} * 256 + ${b[17]:-0} ))
        ;;
    *)
        printf "Unknown byte order value: %q\n" "${byte_order}"
        return 1
        ;;
    esac
```
