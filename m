From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphite: 0-unstable-2026-01-27 -> 0-unstable-2026-03-13
Date: Fri, 13 Mar 2026 12:46:10 +0000
Message-ID: <488364.rc2930989724@nixpkgs.nixlore.dev>
In-Reply-To: <488364@nixpkgs.nixlore.dev>
References: <488364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488364#discussion_r2930989724
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/graphite/update.sh b/pkgs/by-name/gr/graphite/update.sh
> @@ -0,0 +1,85 @@
> [...]
> +  echo "cargoHash: $cargo_hash"
> +else
> +  echo "WARNING: Could not determine cargoHash automatically"
> +fi
> +
> +echo "Computing npmHash (this may take a while)..."
> +npm_hash=$(
> +  nix-build "$NIXPKGS_ROOT" -A graphite.updateScriptNpmDeps --no-out-link 2>&1 \

You should be able to just use `graphite.npmDeps` here since vars passed to a drv are also exposed (passthru means that the builder _inside_ the drv doesn't seem the values).
