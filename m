From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] hytale-launcher: init at 2026.03.03-a4f6003
Date: Sat, 14 Mar 2026 22:38:40 +0000
Message-ID: <479368.rc2935923796@nixpkgs.nixlore.dev>
In-Reply-To: <479368.patch.c2232b19a969@nixpkgs.nixlore.dev>
References: <479368@nixpkgs.nixlore.dev> <479368.patch.c2232b19a969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479368#discussion_r2935923796
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hytale-launcher/package.nix b/pkgs/by-name/hy/hytale-launcher/package.nix
> @@ -56,6 +55,22 @@ let
> [...]
> +    if [[ ! -f "$LAUNCHER_BIN" ]] || [[ "$(cat "$NIX_STORE_PATH_FILE" 2>/dev/null)" != "$NIX_BIN" ]]; then
> +      mkdir -p "$LAUNCHER_DIR"
> +      cp "$NIX_BIN" "$LAUNCHER_BIN"
> +      echo "$NIX_BIN" > "$NIX_STORE_PATH_FILE"
> +    fi
> +
> +    exec "$LAUNCHER_BIN" "$@"
> +  '';

Nice workaround for the auto updating problem :)
I think adding a comment about the launcher version being managed by Hytale instead of Nix would be great, or maybe even putting it in the long description.
