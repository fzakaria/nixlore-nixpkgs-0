From: "SkohTV" <SkohTV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prover9: 2009-11A -> 2026-3K
Date: Wed, 22 Apr 2026 12:57:23 +0000
Message-ID: <502667.rc3124088906@nixpkgs.nixlore.dev>
In-Reply-To: <502667.r4154816281@nixpkgs.nixlore.dev>
References: <502667@nixpkgs.nixlore.dev> <502667.r4154816281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502667#discussion_r3124088906
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prover9/package.nix b/pkgs/by-name/pr/prover9/package.nix
> @@ -1,74 +1,77 @@
> [...]
>      for f in Makefile */Makefile; do
> -      substituteInPlace $f --replace-quiet "/bin/rm" "$RM" \
> -        --replace-quiet "/bin/mv" "$MV" \
> -        --replace-quiet "/bin/cp" "$CP";
> +      substituteInPlace $f \
> +        --replace-quiet "/bin/rm" "rm" \
> +        --replace-quiet "/bin/mv" "mv" \
> +        --replace-quiet "/bin/cp" "cp"

```suggestion
        --replace-quiet "/bin/rm" ${lib.getExe' coreutils "rm"} \
        --replace-quiet "/bin/mv" ${lib.getExe' coreutils "mv"} \
        --replace-quiet "/bin/cp" ${lib.getExe' coreutils "cp"}
```
