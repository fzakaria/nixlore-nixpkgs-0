From: "junglerobba" <junglerobba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] prettier-java: init at 2.9.2
Date: Fri, 19 Jun 2026 16:15:42 +0000
Message-ID: <522821.rc3443585072@nixpkgs.nixlore.dev>
In-Reply-To: <522821.rc3397916125@nixpkgs.nixlore.dev>
References: <522821@nixpkgs.nixlore.dev> <522821.rc3397916125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522821#discussion_r3443585072
X-GitHub-Login: junglerobba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prettier-java/package.nix b/pkgs/by-name/pr/prettier-java/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +    #Out File
> +    cp -r dist $out/
> +
> +    makeBinaryWrapper "${lib.getExe prettier}" "$out/bin/prettier-java" \
> +      --set NODE_PATH "$out/lib/node_modules" \
> +      --add-flags "--plugin" \
> +      --add-flags "$out/dist/index.cjs"
> +  '';

`yarnInstallHook` already does the correct thing here without overriding the installPhase. If you want to include a wrapper as well, imo that should be moved to a `postInstall` hook.
