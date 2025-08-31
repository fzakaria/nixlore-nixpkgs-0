From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tiny-rdm: 1.2.4 -> 1.2.5
Date: Sun, 31 Aug 2025 23:06:17 +0000
Message-ID: <435147.rc2312665799@nixpkgs.nixlore.dev>
In-Reply-To: <435147.patch.eb1a0e7d4ac2@nixpkgs.nixlore.dev>
References: <435147@nixpkgs.nixlore.dev> <435147.patch.eb1a0e7d4ac2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435147#discussion_r2312665799
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tiny-rdm/package.nix b/pkgs/by-name/ti/tiny-rdm/package.nix
> @@ -88,7 +84,22 @@ buildGoModule (finalAttrs: {
> [...]
> +      set -eou pipefail
> +      version=$(nix eval --raw --file . tiny-rdm.version)
> +      nix-update tiny-rdm || true
> +      latestVersion=$(nix eval --raw --file . tiny-rdm.version)
> +      if [[ "$latestVersion" == "$version" ]]; then
> +        exit 0
> +      fi
> +      update-source-version tiny-rdm $latestVersion --source-key=npmDeps --ignore-same-version

```suggestion
      update-source-version tiny-rdm "$latestVersion" --source-key=npmDeps --ignore-same-version
```
