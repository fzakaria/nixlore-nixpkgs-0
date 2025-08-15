From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jol: init at 0.17
Date: Fri, 15 Aug 2025 21:05:20 +0000
Message-ID: <431582.rc2279889964@nixpkgs.nixlore.dev>
In-Reply-To: <431582.patch.1b83b39faa7b@nixpkgs.nixlore.dev>
References: <431582@nixpkgs.nixlore.dev> <431582.patch.1b83b39faa7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431582#discussion_r2279889964
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jo/jol/package.nix b/pkgs/by-name/jo/jol/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +    install -Dm644 jol-cli/target/jol-cli.jar $out/share/jol-cli/jol-cli.jar
> +    makeWrapper ${lib.getExe' jre_minimal "java"} $out/bin/jol-cli \
> +      --add-flags "-jar $out/share/jol-cli/jol-cli.jar"
> +
> +    runHook postInstall
> +  '';
> +
> +  passthru.updateScript = nix-update-script { };

Love to see an update script 🚀
