From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rbw: add optional nushell, powershell, elvish and fig completions
Date: Mon, 08 Sep 2025 12:56:14 +0000
Message-ID: <440124.rc2330167750@nixpkgs.nixlore.dev>
In-Reply-To: <440124.patch.47113d9a44c8@nixpkgs.nixlore.dev>
References: <440124@nixpkgs.nixlore.dev> <440124.patch.47113d9a44c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440124#discussion_r2330167750
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rb/rbw/package.nix b/pkgs/by-name/rb/rbw/package.nix
> @@ -54,6 +51,23 @@ rustPlatform.buildRustPackage rec {
> [...]
> +
> +      echo "rbw: generating $gen completion..." >&2
> +      payload="$($out/bin/rbw gen-completions "$gen" 2>/dev/null || true)"
> +
> +      install -d "$out/$dir"
> +      printf '%s\n' "$payload" > "$out/$dir/$file"
> +      echo "rbw: wrote $gen completion to $dir/$file" >&2
> +    done

```suggestion
    for shell in nushell powershell elvish fig; do
      case "$shell" in
        nushell)    dir=share/nushell/completions;    file=rbw.nu ;;
        powershell) dir=share/powershell/completions; file=rbw.ps1 ;;
        elvish)     dir=share/elvish/completions;     file=rbw.elv ;;
        fig)        dir=share/fig/completions;        file=rbw.ts ;;
      esac

      echo "rbw: generating $shell completion..." >&2

      install -d "$out/$dir"
      echo "$($out/bin/rbw gen-completions "$shell" 2>/dev/null || true)" > "$out/$dir/$file"
    done
```

it would be nicer to use the standard pattern like https://github.com/NixOS/nixpkgs/blob/a421ac6595024edcfbb1ef950a3712b89161c359/pkgs/applications/networking/cluster/helmfile/default.nix#L43-L46 but for that we would need to add evlish and fig support there.
