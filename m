From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] glibc: read a per-DSO resolution-cache note (stat-storm #481620)
Date: Sun, 05 Jul 2026 11:45:13 +0000
Message-ID: <535735.rc3524837049@nixpkgs.nixlore.dev>
In-Reply-To: <535735.patch.db1e6a1a9ad2@nixpkgs.nixlore.dev>
References: <535735@nixpkgs.nixlore.dev> <535735.patch.db1e6a1a9ad2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535735#discussion_r3524837049
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/generate-ld-cache.sh b/pkgs/build-support/setup-hooks/generate-ld-cache.sh
> @@ -0,0 +1,57 @@
> [...]
> +    [ -e "$dir" ] || return 0
> +
> +    # Collect the ELF files and hand them to patchelf via xargs, which batches
> +    # them into as few invocations as fit within ARG_MAX rather than forking
> +    # once per file; this hook runs on every build.
> +    local i
> +    local -a elfs=()
> +    while IFS= read -r -d $'\0' i; do

It's not possible to pass a literal NUL character as part of a Bash argument, but `read` understands an empty delimiter as meaning NUL:


```suggestion
    while IFS= read -r -d '' i; do
```
