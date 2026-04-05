From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitwarden-cli: 2026.2.0 -> 2026.3.0
Date: Sun, 05 Apr 2026 00:49:52 +0000
Message-ID: <506777.rc3036235756@nixpkgs.nixlore.dev>
In-Reply-To: <506777.patch.86290eecbd0a@nixpkgs.nixlore.dev>
References: <506777@nixpkgs.nixlore.dev> <506777.patch.86290eecbd0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506777#discussion_r3036235756
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitwarden-cli/package.nix b/pkgs/by-name/bi/bitwarden-cli/package.nix
> @@ -14,23 +14,32 @@
> [...]
>  
>    postPatch = ''
>      # remove code under unfree license
>      rm -r bitwarden_license
> +
> +    # Upstream cli-v2026.3.0 bumps @napi-rs/cli to 3.5.1 in the desktop workspace,
> +    # but the root lockfile still points that entry at 3.2.0.
> +    sed -i '/"apps\/desktop\/node_modules\/@napi-rs\/cli": {/,/^[[:space:]]*},$/ {

Let's use `substituteInPlace` if posible.
