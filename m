From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github-copilot-cli: 1.0.61 -> 1.0.73
Date: Fri, 10 Jul 2026 15:46:15 +0000
Message-ID: <534884.rc3560191682@nixpkgs.nixlore.dev>
In-Reply-To: <534884.rc3543159818@nixpkgs.nixlore.dev>
References: <534884@nixpkgs.nixlore.dev> <534884.rc3543159818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534884#discussion_r3560191682
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/github-copilot-cli/update.sh b/pkgs/by-name/gi/github-copilot-cli/update.sh
> @@ -0,0 +1,26 @@
> [...]
> +  x86_64-darwin \
> +  aarch64-darwin; do
> +  tmp=$(mktemp -d)
> +  curl -fsSL -o $tmp/github-copilot-cli $(nix-instantiate --eval -E "with import ./. {}; github-copilot-cli.src.url" --system "$system" | tr -d '"')
> +  hash=$(nix --extra-experimental-features nix-command hash file $tmp/github-copilot-cli)
> +  update-source-version github-copilot-cli $latestVersion $hash --system=$system --ignore-same-version
> +  rm -rf $tmp
> +done

ran this snippet through shellcheck, I advise you run the rest through shellcheck and address the warnings to make this code more robust.

```bash
declare -a systems=(x86_64-linux aarch64-linux x86_64-darwin aarch64-darwin)
for system in "${systems[@]}"; do
  tmp=$(mktemp -d)
  curl -fsSL -o "$tmp"/github-copilot-cli "$(nix-instantiate --eval -E "with import ./. {}; github-copilot-cli.src.url" --system "$system" | tr -d '"')"
  hash=$(nix --extra-experimental-features nix-command hash file "$tmp"/github-copilot-cli)
  update-source-version github-copilot-cli "$latestVersion" "$hash" --system="$system" --ignore-same-version
  rm -rf "$tmp"
done
```
