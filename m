From: "pelikanade" <pelikanade@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] orbstack: init at 1.11.3-19358
Date: Tue, 19 Aug 2025 05:10:19 +0000
Message-ID: <427676.rc2284074420@nixpkgs.nixlore.dev>
In-Reply-To: <427676.rc2283997012@nixpkgs.nixlore.dev>
References: <427676@nixpkgs.nixlore.dev> <427676.rc2283997012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427676#discussion_r2284074420
X-GitHub-Login: pelikanade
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

Yes - this is easier to read and to understand. Thank you!
