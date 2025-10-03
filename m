From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] intelli-shell: 0.2.7 -> 3.2.3
Date: Fri, 03 Oct 2025 14:51:53 +0000
Message-ID: <447785.rc2402250999@nixpkgs.nixlore.dev>
In-Reply-To: <447785.patch.6dd8ec6dea48@nixpkgs.nixlore.dev>
References: <447785@nixpkgs.nixlore.dev> <447785.patch.6dd8ec6dea48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447785#discussion_r2402250999
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/intelli-shell/package.nix b/pkgs/by-name/in/intelli-shell/package.nix
> @@ -7,20 +7,34 @@
> [...]
> +    sed -i -E '/^\s*rusqlite/s/,\s*"bundled"|"\s*bundled"\s*,?//' Cargo.toml
> +
> +    # Remove vendored C libraries from git2
> +    sed -i -E '/\[dependencies\.git2\]/,/version/s/,\s*"vendored-openssl"|"\s*vendored-openssl"\s*,?//' Cargo.toml
> +    sed -i -E '/\[dependencies\.git2\]/,/version/s/,\s*"vendored-libgit2"|"\s*vendored-libgit2"\s*,?//' Cargo.toml
> +
> +    # Disable the self-update feature, as it's incompatible with Nix
> +    sed -i -E '/default = \[/s/,\s*"self-update"|"\s*self-update"\s*,?//' Cargo.toml

see the manual on how to properly disable features: https://nixos.org/manual/nixpkgs/unstable/#cargo-features
