From: "codgician" <codgician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-webui: 0.6.18 -> 0.6.22
Date: Tue, 12 Aug 2025 15:08:21 +0000
Message-ID: <433087.rc2270211652@nixpkgs.nixlore.dev>
In-Reply-To: <433087.rc2269934013@nixpkgs.nixlore.dev>
References: <433087@nixpkgs.nixlore.dev> <433087.rc2269934013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433087#discussion_r2270211652
X-GitHub-Login: codgician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/open-webui/update.sh b/pkgs/by-name/op/open-webui/update.sh
> @@ -14,9 +14,23 @@ tmpdir=$(mktemp -d)
> [...]
> +
> +# Prefetch the npm dependencies hash with flags
> +npm config set legacy-peer-deps true
> +npm config set force true
>  npm_hash=$(prefetch-npm-deps package-lock.json)
>  sed -i 's#npmDepsHash = "[^"]*"#npmDepsHash = "'"$npm_hash"'"#' "$path"
> +npm config delete legacy-peer-deps
> +npm config delete force

Looked further into it and confirmed setting these flags does not affect the result of npmDepsHash. Removed them. Thanks!
