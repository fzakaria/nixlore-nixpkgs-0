From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/treefmt: add jq for json terraform-providers
Date: Tue, 17 Nov 2026 17:30:41 +0000
Message-ID: <589373.rc4603330921@nixpkgs.nixlore.dev>
In-Reply-To: <589373.patch.168526212146@nixpkgs.nixlore.dev>
References: <589373@nixpkgs.nixlore.dev> <589373.patch.168526212146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589373#discussion_r4603330921
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/treefmt.nix b/ci/treefmt.nix
> @@ -89,6 +89,26 @@
> [...]
> +              for file in "$@"; do
> +                formatted=$(${lib.getExe pkgs.jq} --indent 2 --sort-keys . "$file")
> +                original=$(<"$file")
> +                if [[ "$formatted" != "$original" ]]; then
> +                  echo "$formatted" >"$file"
> +                fi
> +              done
> +            '';

I think I prefer using `cmp` and `c` rather than doing the file comparison in shell.

```suggestion
            runtimeInputs = [ pkgs.jq pkgs.diffutils ];
            text = ''
              tmp=$(mktemp)
              trap 'rm -f "$tmp"' EXIT
              for file in "$@"; do
                jq --sort-keys . "$file" >"$tmp"
                if ! cmp -s "$tmp" "$file"; then
                  cp "$tmp" "$file"
                fi
              done
            '';
```
