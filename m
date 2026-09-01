From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] greenlight: init at 3.8.2.4; nixos/greenlight: init
Date: Tue, 01 Sep 2026 13:42:58 +0000
Message-ID: <550046.rc3904709529@nixpkgs.nixlore.dev>
In-Reply-To: <550046.patch.f0833b4942c1@nixpkgs.nixlore.dev>
References: <550046@nixpkgs.nixlore.dev> <550046.patch.f0833b4942c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550046#discussion_r3904709529
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/greenlight/update.sh b/pkgs/by-name/gr/greenlight/update.sh
> @@ -0,0 +1,39 @@
> [...]
> +
> +current=$(nix --extra-experimental-features nix-command eval --raw -f . greenlight.src.tag)
> +latest=$(curl ${GITHUB_TOKEN:+" -u \":$GITHUB_TOKEN\""} "https://api.github.com/repos/bigbluebutton/greenlight/releases/latest" | jq -r '.tag_name')
> +
> +if [[ "$current" == "$latest" ]]; then
> +  echo "'greenlight' is up-to-date ($current == $latest)"
> +  exit 0
> +fi

Why are we still trying to update Greenlight through this if the nix-update script is already running beforehand? Do we need to do anything other than regenerate the Gemfiles here?
