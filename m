From: "mse63" <mse63@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lichess-bot: init at 2025.12.23.1
Date: Mon, 29 Dec 2025 12:05:34 +0000
Message-ID: <475008.rc2650829661@nixpkgs.nixlore.dev>
In-Reply-To: <475008.rc2650774741@nixpkgs.nixlore.dev>
References: <475008@nixpkgs.nixlore.dev> <475008.rc2650774741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475008#discussion_r2650829661
X-GitHub-Login: mse63
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/lichess-bot/package.nix b/pkgs/by-name/li/lichess-bot/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +    mkdir -p "$out"/{bin,share/lichess-bot}
> +    cp -R . $out/share/lichess-bot
> +
> +    makeWrapper ${python3Packages.python.interpreter} $out/bin/lichess-bot \
> +      --set PYTHONPATH "$PYTHONPATH:$out/share/lichess-bot" \
> +      --add-flags "$out/share/lichess-bot/lichess-bot.py"
> +    echo $out > $out/my_dir.txt

Thanks for catching that! Just updated the branch to fix this.
