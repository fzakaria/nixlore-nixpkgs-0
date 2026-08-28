From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caelestia-shell: add updateScript
Date: Fri, 28 Aug 2026 00:18:21 +0000
Message-ID: <556608.rc3876850840@nixpkgs.nixlore.dev>
In-Reply-To: <556608.patch.63ba5e4c40dd@nixpkgs.nixlore.dev>
References: <556608@nixpkgs.nixlore.dev> <556608.patch.63ba5e4c40dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556608#discussion_r3876850840
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/caelestia-shell/update.sh b/pkgs/by-name/ca/caelestia-shell/update.sh
> @@ -0,0 +1,42 @@
> [...]
> +
> +ROOT="$(dirname "$(readlink -f "$0")")"
> +PKG_NIX="$ROOT/package.nix"
> +
> +TAG="$(curl -sL https://api.github.com/repos/caelestia-dots/shell/releases/latest | jq -r .tag_name)"
> +VERSION="${TAG#v}"
> +
> +REV="$(curl -sL "https://api.github.com/repos/caelestia-dots/shell/commits/$TAG" | jq -r .sha)"

```suggestion
REV="$(curl -sL ${GITHUB_TOKEN:+" -u \":$GITHUB_TOKEN\""} "https://api.github.com/repos/caelestia-dots/shell/commits/$TAG" | jq -r .sha)"
```
