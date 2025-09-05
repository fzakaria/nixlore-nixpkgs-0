From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rbw: add optional nushell, powershell, elvish and fig completions
Date: Fri, 05 Sep 2025 13:53:37 +0000
Message-ID: <440124.rc2325169161@nixpkgs.nixlore.dev>
In-Reply-To: <440124.patch.47113d9a44c8@nixpkgs.nixlore.dev>
References: <440124@nixpkgs.nixlore.dev> <440124.patch.47113d9a44c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440124#discussion_r2325169161
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rb/rbw/package.nix b/pkgs/by-name/rb/rbw/package.nix
> @@ -54,6 +51,27 @@ rustPlatform.buildRustPackage rec {
> [...]
> +        install -d "$out/$dir"
> +        printf '%s\n' "$payload" > "$out/$dir/$file"
> +        echo "rbw: wrote $gen completion to $dir/$file" >&2
> +      else
> +        echo "rbw: $gen completion not supported; skipping" >&2
> +      fi
> +    done
> +  ''

#384084 means we need _some_ of this code, but #428168 means that at least nushell support can just use `installShellCompletion`.
