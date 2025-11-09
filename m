From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] itsycal: 0.15.7 -> 0.15.8
Date: Sun, 09 Nov 2025 21:37:34 +0000
Message-ID: <457210.rc2508339720@nixpkgs.nixlore.dev>
In-Reply-To: <457210.rc2508326282@nixpkgs.nixlore.dev>
References: <457210@nixpkgs.nixlore.dev> <457210.rc2508326282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457210#discussion_r2508339720
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/it/itsycal/update.sh b/pkgs/by-name/it/itsycal/update.sh
> @@ -0,0 +1,34 @@
> [...]
> +    exit 1
> +fi
> +
> +NEW_SHA256=$(fetch_darwin "$LATEST_VERSION")
> +
> +sed -i "s/version = \".*\"/version = \"$LATEST_VERSION\"/" "$NIX_DRV"
> +
> +replace_sha "$NEW_SHA256"

Ah, yes, looks like it is related to this: https://github.com/NixOS/nixpkgs/pull/458658
Thanks for checking the update script, I will apply the changes. I wasn't sure if common-updater-scripts would work as expected for darwin-only packages.
