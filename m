From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgsql-tools: init at 2.1.0
Date: Fri, 26 Sep 2025 11:10:13 +0000
Message-ID: <446268.rc2382024761@nixpkgs.nixlore.dev>
In-Reply-To: <446268.patch.0f3686ea4a33@nixpkgs.nixlore.dev>
References: <446268@nixpkgs.nixlore.dev> <446268.patch.0f3686ea4a33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446268#discussion_r2382024761
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pg/pgsql-tools/update.sh b/pkgs/by-name/pg/pgsql-tools/update.sh
> @@ -0,0 +1,40 @@
> [...]
> +    echo "sha256-$(nix hash convert --to base64 "sha256:$base32")"
> +}
> +
> +FILE="${1:-package.nix}"
> +
> +sed -i "s|version = \".*\"|version = \"$VERSION\"|" "$FILE"
> +
> +hash=$(get_hash "https://github.com/microsoft/pgsql-tools/releases/download/v${VERSION}/pgsqltoolsservice-linux-x64.tar.gz")

please see https://github.com/NixOS/nixpkgs/blob/617b381d0cd78c23e0e8545decf93d95f0b8e9b7/pkgs/applications/editors/vscode/update-vscode.sh
