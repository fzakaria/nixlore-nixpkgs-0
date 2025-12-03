From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-gtr: init at 2.0.0
Date: Wed, 03 Dec 2025 01:18:18 +0000
Message-ID: <466343.rc2583303504@nixpkgs.nixlore.dev>
In-Reply-To: <466343.patch.1db9db732696@nixpkgs.nixlore.dev>
References: <466343@nixpkgs.nixlore.dev> <466343.patch.1db9db732696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466343#discussion_r2583303504
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-gtr/package.nix b/pkgs/by-name/gi/git-gtr/package.nix
> @@ -0,0 +1,88 @@
> [...]
> +    substitute bin/gtr $out/bin/gtr \
> +      --replace-fail ': "''${GTR_DIR:=$(resolve_script_dir)}"' ": \"\''${GTR_DIR:=$out/lib/git-gtr}\""
> +    chmod +x $out/bin/gtr
> +
> +    # Install git-gtr wrapper with patched path
> +    substitute bin/git-gtr $out/bin/git-gtr \
> +      --replace-fail 'exec "$SCRIPT_DIR/gtr"' "exec $out/bin/gtr"
> +    chmod +x $out/bin/git-gtr

```suggestion
    substituteInPlace bin/git-gtr \
      --replace-fail 'exec "$SCRIPT_DIR/gtr"' "exec $out/bin/gtr"
    install bin/git-gtr -t $out/bin/
```
so we preserve the +x
