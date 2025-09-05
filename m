From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rbw: add optional nushell, powershell, elvish and fig completions
Date: Fri, 05 Sep 2025 13:55:20 +0000
Message-ID: <440124.rc2325174298@nixpkgs.nixlore.dev>
In-Reply-To: <440124.patch.47113d9a44c8@nixpkgs.nixlore.dev>
References: <440124@nixpkgs.nixlore.dev> <440124.patch.47113d9a44c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440124#discussion_r2325174298
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rb/rbw/package.nix b/pkgs/by-name/rb/rbw/package.nix
> @@ -54,6 +51,27 @@ rustPlatform.buildRustPackage rec {
> [...]
> +      payload="$($out/bin/rbw gen-completions "$gen" 2>/dev/null || true)"
> +
> +      if test -n "$payload"; then
> +        install -d "$out/$dir"
> +        printf '%s\n' "$payload" > "$out/$dir/$file"
> +        echo "rbw: wrote $gen completion to $dir/$file" >&2
> +      else
> +        echo "rbw: $gen completion not supported; skipping" >&2

To me, this should be a build error, rather than a warning (and lead us to remove the unsupported shell from the list).
