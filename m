From: "daylinmorgan" <daylinmorgan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgit: init at 1.1.3
Date: Tue, 12 May 2026 13:44:24 +0000
Message-ID: <518355.rc3226876949@nixpkgs.nixlore.dev>
In-Reply-To: <518355@nixpkgs.nixlore.dev>
References: <518355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518355#discussion_r3226876949
X-GitHub-Login: daylinmorgan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pk/pkgit/update.sh b/pkgs/by-name/pk/pkgit/update.sh
> @@ -0,0 +1,7 @@
> +#!/usr/bin/env nix-shell
> +#! nix-shell -I nixpkgs=./. -i bash -p nix-update
> +set -euo pipefail
> +
> +nix-update pkgit
> +
> +# After updating verify lock.json if pkgit nim dependencies changed

Given the lock.json logic has not actually been implemented it would probably be better to just stick with `passthru.updateScript = nixpkgs-update-script { };`
