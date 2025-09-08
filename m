From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rbw: add optional nushell, powershell, elvish and fig completions
Date: Mon, 08 Sep 2025 12:59:10 +0000
Message-ID: <440124.rc2330175155@nixpkgs.nixlore.dev>
In-Reply-To: <440124.rc2330167750@nixpkgs.nixlore.dev>
References: <440124@nixpkgs.nixlore.dev> <440124.rc2330167750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440124#discussion_r2330175155
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rb/rbw/package.nix b/pkgs/by-name/rb/rbw/package.nix
> @@ -54,6 +51,23 @@ rustPlatform.buildRustPackage rec {
> [...]
> +
> +      echo "rbw: generating $gen completion..." >&2
> +      payload="$($out/bin/rbw gen-completions "$gen" 2>/dev/null || true)"
> +
> +      install -d "$out/$dir"
> +      printf '%s\n' "$payload" > "$out/$dir/$file"
> +      echo "rbw: wrote $gen completion to $dir/$file" >&2
> +    done

One issue is that there is no standard installation path for completions for most of the shells here. Nushell support has been added in staging, and I opened a PR with the _proposed_ path for elvish, but couldn't find anything for the other ones.
