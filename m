From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] greenlight: init at 3.8.2.4; nixos/greenlight: init
Date: Sat, 29 Aug 2026 13:08:21 +0000
Message-ID: <550046.rc3886657666@nixpkgs.nixlore.dev>
In-Reply-To: <550046.patch.f0833b4942c1@nixpkgs.nixlore.dev>
References: <550046@nixpkgs.nixlore.dev> <550046.patch.f0833b4942c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550046#discussion_r3886657666
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/greenlight/update.sh b/pkgs/by-name/gr/greenlight/update.sh
> @@ -0,0 +1,38 @@
> [...]
> +set -x
> +dir="$(dirname "$(readlink -f "$0")")"
> +
> +echo "debug dir is: $dir"
> +
> +current=$(nix --extra-experimental-features nix-command eval --raw -f . greenlight.src.tag)
> +latest=$(curl ${GITHUB_TOKEN:+" -u \":$GITHUB_TOKEN\""} "https://api.github.com/repos/bigbluebutton/greenlight/tags?per_page=1" | jq -r '.[0].name')
> +latest_version="${latest#release-}"

Do we even need this, especially since we sequence the update scripts? Also, can we assume that the first tag is always the latest version?
