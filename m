From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] morse-linux: init at 2.6
Date: Wed, 18 Feb 2026 01:44:46 +0000
Message-ID: <491563.rc2819918518@nixpkgs.nixlore.dev>
In-Reply-To: <491563.rc2819876606@nixpkgs.nixlore.dev>
References: <491563@nixpkgs.nixlore.dev> <491563.rc2819876606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491563#discussion_r2819918518
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/morse-linux/package.nix b/pkgs/by-name/mo/morse-linux/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +  env.NIX_CFLAGS_COMPILE = "-std=gnu99";
> +
> +  installPhase = ''
> +    runHook preInstall
> +    install -Dm755 morse -t "$out/bin/"
> +    install -Dm755 QSO -t "$out/bin/"
> +    install -Dm644 morse.1 -t "$out/share/man/man1/"
> +    install -Dm644 QSO.1 -t "$out/share/man/man1/"

If you `nix shell .#morse-linux` you will be able to `man morse`
