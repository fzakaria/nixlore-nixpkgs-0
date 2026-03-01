From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] instagram-cli: init at 1.4.0
Date: Sun, 01 Mar 2026 22:23:24 +0000
Message-ID: <475508.rc2869899862@nixpkgs.nixlore.dev>
In-Reply-To: <475508.patch.ff418b8d3ae5@nixpkgs.nixlore.dev>
References: <475508@nixpkgs.nixlore.dev> <475508.patch.ff418b8d3ae5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475508#discussion_r2869899862
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/instagram-cli/package.nix b/pkgs/by-name/in/instagram-cli/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p "$out/bin"
> +    cp -a "./dist/." "$out/bin"
> +    cp -a "./node_modules" "$out"
> +
> +    makeWrapper "${nodejs_24}/bin/node" "$out/bin/instagram-cli" \

Use `${lib.getExe nodejs_24}` instead of `${nodejs_24}/bin/node`.
