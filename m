From: "mlyxshi" <mlyxshi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snell: add updateScript
Date: Wed, 21 Jan 2026 12:02:04 +0000
Message-ID: <479289.rc2712265204@nixpkgs.nixlore.dev>
In-Reply-To: <479289.rc2702586324@nixpkgs.nixlore.dev>
References: <479289@nixpkgs.nixlore.dev> <479289.rc2702586324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479289#discussion_r2712265204
X-GitHub-Login: mlyxshi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sn/snell/package.nix b/pkgs/by-name/sn/snell/package.nix
> @@ -1,51 +1,83 @@
> [...]
> +
>      install -Dm755 snell-server $out/bin/snell-server
> +
>      runHook postInstall
>    '';
>  
> +  passthru.updateScript = writeShellScript "update-snell-server" ''
> +    latestVersion=$(${lib.getExe curl} --fail --silent https://kb.nssurge.com/surge-knowledge-base/release-notes/snell | ${lib.getExe gnugrep} --only-matching --extended-regexp 'snell-server-v[0-9]+\.[0-9]+\.[0-9]+' | ${lib.getExe gnused} 's/snell-server-v//' | ${lib.getExe' coreutils "sort"} --version-sort | ${lib.getExe' coreutils "tail"} --lines=1)

> I would highly recommend to expand PATH once with all tools and lib.makeBinPath to increase readability

Is it safe to remove lib.getExe? gnused, gnugrep, and coreutils should already be available in PATH
