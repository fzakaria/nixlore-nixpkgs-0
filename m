From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] river: init at 0.4.1
Date: Fri, 20 Mar 2026 19:07:23 +0000
Message-ID: <500184.rc2967508257@nixpkgs.nixlore.dev>
In-Reply-To: <500184.rc2966054313@nixpkgs.nixlore.dev>
References: <500184@nixpkgs.nixlore.dev> <500184.rc2966054313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500184#discussion_r2967508257
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/river/update.sh b/pkgs/by-name/ri/river/update.sh
> @@ -0,0 +1,12 @@
> [...]
> +
> +latest_tag=$(list-git-tags --url=https://codeberg.org/river/river | sed 's/^v//' | sort --version-sort | tail --lines=1)
> +
> +update-source-version river "$latest_tag"
> +
> +wget "https://codeberg.org/river/river/raw/tag/v${latest_tag}/build.zig.zon"
> +zon2nix build.zig.zon >pkgs/by-name/ri/river/build.zig.zon.nix
> +nixfmt pkgs/by-name/ri/river/build.zig.zon.nix

Looks like it's behaving correctly OOTB now. (on top of 0.4.1.
