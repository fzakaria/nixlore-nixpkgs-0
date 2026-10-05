From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencode, opencode-desktop: 1.19.0 -> 2.0.32
Date: Mon, 05 Oct 2026 21:23:24 +0000
Message-ID: <569770.rc4188967868@nixpkgs.nixlore.dev>
In-Reply-To: <569770.patch.5253ee8797e6@nixpkgs.nixlore.dev>
References: <569770@nixpkgs.nixlore.dev> <569770.patch.5253ee8797e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569770#discussion_r4188967868
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
> @@ -142,73 +132,62 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +          # should continue starting normally with the legacy database selected.
> +          if [ -t 2 ]; then
> +            echo "Detected legacy nixpkgs OpenCode database at $legacy." >&2
> +            echo "Continuing to use it for compatibility." >&2
> +            echo "See https://github.com/NixOS/nixpkgs/pull/558549 for migration instructions." >&2
> +            echo "Set NIXPKGS_OPENCODE_DISABLE_LEGACY_DB_WORKAROUND=1 to disable this workaround." >&2
> +          fi
>          fi

This was for transitioning to the `prod` channel. I think a bump to v2 is anyway connected to migration. Accordingly, we could remove that again.
