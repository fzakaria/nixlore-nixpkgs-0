From: "shelvacu" <shelvacu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] losslesscut: create a custom `updateScript`, 3.68.0 -> 3.69.0
Date: Wed, 15 Jul 2026 08:08:35 +0000
Message-ID: <541784.rc3585534619@nixpkgs.nixlore.dev>
In-Reply-To: <541784.patch.b4d510f2f5ee@nixpkgs.nixlore.dev>
References: <541784@nixpkgs.nixlore.dev> <541784.patch.b4d510f2f5ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541784#discussion_r3585534619
X-GitHub-Login: shelvacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/losslesscut/update.sh b/pkgs/by-name/lo/losslesscut/update.sh
> @@ -0,0 +1,20 @@
> [...]
> +latestVersion=$(curl ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} -sL https://api.github.com/repos/mifi/lossless-cut/releases/latest | jq -r '.name')
> +
> +if [[ "$UPDATE_NIX_OLD_VERSION" == "$latestVersion" ]]; then
> +    echo "package is up-to-date"
> +    exit 0
> +fi
> +
> +nix-update "$UPDATE_NIX_PNAME" --version "$latestVersion" || true

Why ignore errors (`|| true`)?
