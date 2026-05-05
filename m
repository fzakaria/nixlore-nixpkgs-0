From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: Add extra substitution for `bashcompletiondir` in M4 script
Date: Tue, 05 May 2026 13:18:14 +0000
Message-ID: <516228.rc3188701309@nixpkgs.nixlore.dev>
In-Reply-To: <516228.patch.b8a5feeda0ce@nixpkgs.nixlore.dev>
References: <516228@nixpkgs.nixlore.dev> <516228.patch.b8a5feeda0ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516228#discussion_r3188701309
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zfs/generic.nix b/pkgs/os-specific/linux/zfs/generic.nix
> @@ -145,6 +145,10 @@ let
> [...]
>  
> +          substituteInPlace ./config/zfs-build.m4 \
> +            --replace-fail "bashcompletiondir=/usr/share/bash-completion/completions" \
> +              "bashcompletiondir=$out/share/bash-completion/completions"
> +
>            substituteInPlace ./config/zfs-build.m4 \
>              --replace-fail "bashcompletiondir=/etc/bash_completion.d" \
>                "bashcompletiondir=$out/share/bash-completion/completions"

```suggestion
          substituteInPlace ./config/zfs-build.m4 \
            --replace-fail "bashcompletiondir=/usr/share/bash-completion/completions" \
              "bashcompletiondir=$out/share/bash-completion/completions" \
            --replace-fail "bashcompletiondir=/etc/bash_completion.d" \
              "bashcompletiondir=$out/share/bash-completion/completions"
```
