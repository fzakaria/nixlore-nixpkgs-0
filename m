From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] orbstack: init at 1.11.3-19358
Date: Tue, 19 Aug 2025 03:56:43 +0000
Message-ID: <427676.rc2283997012@nixpkgs.nixlore.dev>
In-Reply-To: <427676.patch.0574164fcd9c@nixpkgs.nixlore.dev>
References: <427676@nixpkgs.nixlore.dev> <427676.patch.0574164fcd9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427676#discussion_r2283997012
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/or/orbstack/update.sh b/pkgs/by-name/or/orbstack/update.sh
> @@ -0,0 +1,24 @@
> [...]
> +  local arch="$1"
> +  local system="$2"
> +
> +  local source_url
> +  source_url="$(curl -L -I "https://orbstack.dev/download/stable/latest/$arch" | grep -i "location:" | awk '{print $2}' | tr -d '\r')"
> +
> +  local version
> +  version="$(echo "$source_url" | sed -E 's|.*/OrbStack_v||' | sed -E 's|_([0-9]+)_.*\.dmg|-\1|')"

This should be easier to understand.  We first extract the version number, then replace _ with -.

```suggestion
  version="$(echo "$source_url" | grep -o '\([0-9]\+\.\)\{2\}[0-9]\+_[0-9]\+' | sed 's/_/-/')"
```
