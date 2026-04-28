From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] obsidian-headless: init at 0.0.9
Date: Tue, 28 Apr 2026 23:53:53 +0000
Message-ID: <508487.rc3157885321@nixpkgs.nixlore.dev>
In-Reply-To: <508487.patch.76bb735eff1b@nixpkgs.nixlore.dev>
References: <508487@nixpkgs.nixlore.dev> <508487.patch.76bb735eff1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508487#discussion_r3157885321
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ob/obsidian-headless/package.nix b/pkgs/by-name/ob/obsidian-headless/package.nix
> @@ -0,0 +1,96 @@
> [...]
> +  '';
> +
> +  buildPhase = ''
> +    runHook preBuild
> +
> +    pushd node_modules/better-sqlite3
> +    npm run build-release --offline "--nodedir=${nodeSources}"
> +    find build -type f -exec remove-references-to -t "${nodeSources}" {} \;

I think we usually just rm the temporary files
