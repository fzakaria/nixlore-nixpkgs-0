From: "sudosubin" <sudosubin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cursor-cli: init at 0-unstable-2025-08-22
Date: Sun, 24 Aug 2025 09:18:20 +0000
Message-ID: <432035.rc2296582984@nixpkgs.nixlore.dev>
In-Reply-To: <432035.rc2280959939@nixpkgs.nixlore.dev>
References: <432035@nixpkgs.nixlore.dev> <432035.rc2280959939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432035#discussion_r2296582984
X-GitHub-Login: sudosubin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cursor-cli/update.sh b/pkgs/by-name/cu/cursor-cli/update.sh
> @@ -0,0 +1,22 @@
> [...]
> +
> +declare -A platforms=( [x86_64-linux]="linux/x64" [aarch64-linux]="linux/arm64" [x86_64-darwin]="darwin/x64" [aarch64-darwin]="darwin/arm64" )
> +
> +for platform in "${!platforms[@]}"; do
> +  url="https://downloads.cursor.com/lab/$release/${platforms[$platform]}/agent-cli-package.tar.gz"
> +  source=$(nix-prefetch-url "$url" --name "cursor-cli-$version")
> +  hash=$(nix-hash --to-sri --type sha256 "$source")
> +  update-source-version cursor-cli "$version" "$hash" "$url" --system="$platform" --source-key="sources.$platform"

Thank you. I just updated this to the changes :)
