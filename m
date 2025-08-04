From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] homarr: init at 1.31.0
Date: Mon, 04 Aug 2025 23:25:38 +0000
Message-ID: <430235.rc2252784288@nixpkgs.nixlore.dev>
In-Reply-To: <430235.patch.714bda6a2b37@nixpkgs.nixlore.dev>
References: <430235@nixpkgs.nixlore.dev> <430235.patch.714bda6a2b37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430235#discussion_r2252784288
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/homarr/package.nix b/pkgs/by-name/ho/homarr/package.nix
> @@ -0,0 +1,186 @@
> [...]
> +
> +    install -m444 -D  node_modules/better-sqlite3/build/Release/better_sqlite3.node $out/lib/build/better_sqlite3.node
> +
> +    cp -r apps node_modules package.json packages scripts static-data tooling turbo turbo.json $out/lib
> +
> +    cp -r apps/nextjs/.next/standalone $out/lib/nextjs
> +    cp -r apps/nextjs/.next/static $out/lib/nextjs/apps/nextjs/.next/
> +    cp -r apps/nextjs/public $out/lib/nextjs/apps/nextjs/

should this be at the root? like `lib`, `bin`, `nextjs` or should it live here? Should I similarly self-contain the other apps so it looks like `lib/{nextjs,db,wss}` and nothing else?
