From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docker-sbx: fix the update script, 0.34.0 -> 0.37.0
Date: Tue, 14 Jul 2026 17:50:11 +0000
Message-ID: <541547.rc3581380538@nixpkgs.nixlore.dev>
In-Reply-To: <541547.patch.f95a82055dca@nixpkgs.nixlore.dev>
References: <541547@nixpkgs.nixlore.dev> <541547.patch.f95a82055dca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541547#discussion_r3581380538
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/docker-sbx/update.sh b/pkgs/by-name/do/docker-sbx/update.sh
> @@ -0,0 +1,62 @@
> [...]
> +if ! [ -e "$pkg" ]; then
> +  echo "Unable to find package.nix"
> +  exit 1
> +fi
> +
> +old_vsn="$(grep --only-matching --perl-regexp 'version = "\K[^"]+' "$pkg")"
> +
> +new_vsn="$(curl --silent "https://api.github.com/repos/docker/sbx-releases/releases/latest" | \

```suggestion
new_vsn="$(curl --silent ${GITHUB_TOKEN:+" -u \":$GITHUB_TOKEN\""} "https://api.github.com/repos/docker/sbx-releases/releases/latest" | \
```
