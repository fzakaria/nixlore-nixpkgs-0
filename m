From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] base91: 0.1.0 -> 0.3.2
Date: Wed, 01 Apr 2026 08:57:18 +0000
Message-ID: <504523.rc3020736769@nixpkgs.nixlore.dev>
In-Reply-To: <504523.patch.81d01f3e6c99@nixpkgs.nixlore.dev>
References: <504523@nixpkgs.nixlore.dev> <504523.patch.81d01f3e6c99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504523#discussion_r3020736769
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/base91/package.nix b/pkgs/by-name/ba/base91/package.nix
> @@ -1,38 +1,50 @@
> [...]
> +    out_dir=$(find . -path "*/build/base91-cli-*/out" -maxdepth 6 | head -1)
> +    if [ -n "$out_dir" ]; then
> +      install -Dm444 "$out_dir/base91.1" $out/share/man/man1/base91.1
> +      installShellCompletion --cmd base91 \
> +        --bash "$out_dir/base91.bash" \
> +        --zsh "$out_dir/_base91" \
> +        --fish "$out_dir/base91.fish"
> +    fi

`postInstall` silently skips installing the man page and shell completions when `$out_dir` is empty. Since the PR intends to ship these artifacts, it would be better to fail the build if the expected `base91.1`/completion files are not found so regressions (or upstream output path changes) don’t produce a package missing documentation/completions.
```suggestion
    if [ -z "$out_dir" ]; then
      echo "ERROR: failed to locate build output directory for base91 man page and shell completions" >&2
      exit 1
    fi

    for f in base91.1 base91.bash _base91 base91.fish; do
      if [ ! -f "$out_dir/$f" ]; then
        echo "ERROR: expected '$f' in '$out_dir' but it was not found" >&2
        exit 1
      fi
    done

    install -Dm444 "$out_dir/base91.1" $out/share/man/man1/base91.1
    installShellCompletion --cmd base91 \
      --bash "$out_dir/base91.bash" \
      --zsh "$out_dir/_base91" \
      --fish "$out_dir/base91.fish"
```
