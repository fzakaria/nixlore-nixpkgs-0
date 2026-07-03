From: "MacaylaMarvelous81" <MacaylaMarvelous81@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fire-alpaca: init at 2.16.3
Date: Fri, 03 Jul 2026 05:39:56 +0000
Message-ID: <533820.rc3517698350@nixpkgs.nixlore.dev>
In-Reply-To: <533820.patch.887786d0406e@nixpkgs.nixlore.dev>
References: <533820@nixpkgs.nixlore.dev> <533820.patch.887786d0406e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533820#discussion_r3517698350
X-GitHub-Login: MacaylaMarvelous81
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/fire-alpaca/update.sh b/pkgs/by-name/fi/fire-alpaca/update.sh
> @@ -0,0 +1,53 @@
> [...]
> +
> +  hash=$(nix-prefetch-url "$archived_url" 2>/dev/null || true)
> +  if [[ -z "$hash" ]]; then
> +    printf 'nix-prefetch-url failed for %s, trying live URL\n' "$archived_url" >&2
> +    hash=$(nix-prefetch-url "$live_url" 2>/dev/null || true)
> +    archived_url=$live_url
> +  fi
> +  sri=$(nix --extra-experimental-features nix-command hash to-sri --type sha256 "$hash")

```suggestion
  sri=$(nix-hash --type sha256 --to-sri "$hash")
```

Using `nix-hash` here avoids the need for the experimental Nix feature `nix-command` and provides the same result.

```
[jomarm@dell-inspiron7773:~]$ nix-hash --type sha256 --to-sri 
0zw9dwybnlqi3vdvncccls1zd949kqc2djfsch075m7byfjbbxch
sha256-kPW1pPPr1HIAZNrJJhieiaT2g6aMMbvbHhFTuzxviX8=

[jomarm@dell-inspiron7773:~]$ nix --extra-experimental-features nix-command hash to-sri --type sha256 0zw9dwybnlqi3vdvncccls1zd949kqc2djfsch075m7byfjbbxch
warning: The old format conversion subcommands of `nix hash` were deprecated in favor of `nix hash convert`.
sha256-kPW1pPPr1HIAZNrJJhieiaT2g6aMMbvbHhFTuzxviX8=
```
