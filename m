From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maven: provide default plugins per Maven version to buildMavenPackage
Date: Wed, 03 Jun 2026 16:08:49 +0000
Message-ID: <527061.rc3350096031@nixpkgs.nixlore.dev>
In-Reply-To: <527061@nixpkgs.nixlore.dev>
References: <527061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527061#discussion_r3350096031
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/maven/update.sh b/pkgs/by-name/ma/maven/update.sh
> @@ -0,0 +1,20 @@
> [...]
> +#!nix-shell -i bash -p nix-update git gnugrep gnused coreutils
> +set -euo pipefail
> +
> +# maven's src is a `mirror://apache` tarball, from which nix-update cannot
> +# derive the latest version. Discover it from the upstream git tags instead
> +# (the same source gitUpdater uses for ant and tomcat), restricted to the 3.x
> +# series so it does not jump to the separate maven 4 package.
> +version=$(

I think this entire script could be inline as an `updateScript` using `nix-update-script`, since the url to use can be specified to nix-update with the `--url` parameter(in this case, `--url https://github.com/apache/maven`, and you can use version-regex to choose a specific selection of versions(so `--version-regex 'maven-3(.*)'` or something similar)
