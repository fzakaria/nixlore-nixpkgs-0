From: "nicolas-goudry" <nicolas-goudry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] akeyless: init at 1.143.0
Date: Tue, 27 Oct 2026 20:25:41 +0000
Message-ID: <518105.rc4393744640@nixpkgs.nixlore.dev>
In-Reply-To: <518105.patch.3679c4038a97@nixpkgs.nixlore.dev>
References: <518105@nixpkgs.nixlore.dev> <518105.patch.3679c4038a97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518105#discussion_r4393744640
X-GitHub-Login: nicolas-goudry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ak/akeyless/update.sh b/pkgs/by-name/ak/akeyless/update.sh
> @@ -0,0 +1,73 @@
> [...]
> +
> +# Replace hashes (only when the current hash is non-empty)
> +[[ -n "$current_darwin_x86" ]] && sed -i "s|$current_darwin_x86|$new_darwin_x86|"   "$DIRNAME/package.nix"
> +[[ -n "$current_darwin_arm" ]] && sed -i "s|$current_darwin_arm|$new_darwin_arm|"   "$DIRNAME/package.nix"
> +[[ -n "$current_linux"      ]] && sed -i "s|$current_linux|$new_linux|"             "$DIRNAME/package.nix"
> +[[ -n "$current_completion" ]] && sed -i "s|$current_completion|$new_completion|"   "$DIRNAME/package.nix"
> +
> +echo "Done. Updated $DIRNAME/package.nix to $new_version"

You should also prefer using the `common-updater-scripts` from nixpkgs, like `update-source-version`, rather than doing everything by hand with `sed`.

It also enforces versioned URLs: when the hash doesn't change between versions, it aborts with "Please fix the package's source URL to be dependent on '${version}'!".

Something like this (it works with the `package.nix` suggestions):
```suggestion
#!/usr/bin/env nix-shell
#!nix-shell -i bash -p curl common-updater-scripts

set -euo pipefail

base_url="https://akeyless-cli.s3.us-east-2.amazonaws.com/cli"

# Plain-text latest version
version=$(curl -fsSL "$base_url/latest/version")
checksums=$(curl -fsSL "$base_url/$version/SHA256SUMS")

declare -A suffixes=(
  [x86_64-linux]=linux-amd64
  [aarch64-linux]=linux-arm64
  [aarch64-darwin]=darwin-arm64
)

for system in "${!suffixes[@]}"; do
  hex=$(awk -v f="cli-${suffixes[$system]}" '$2 == f { print $1 }' <<<"$checksums")
  hash=$(nix --extra-experimental-features nix-command hash convert --hash-algo sha256 --to sri "$hex")
  update-source-version akeyless "$version" "$hash" --system="$system" --ignore-same-version --ignore-same-hash
done

# The completion script URL is not versioned: refresh its hash too
update-source-version akeyless --source-key=completionSrc --ignore-same-version --ignore-same-hash
```
