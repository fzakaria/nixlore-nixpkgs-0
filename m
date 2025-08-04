From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] homarr: init at 1.31.0
Date: Mon, 04 Aug 2025 23:27:18 +0000
Message-ID: <430235.rc2252786007@nixpkgs.nixlore.dev>
In-Reply-To: <430235.patch.714bda6a2b37@nixpkgs.nixlore.dev>
References: <430235@nixpkgs.nixlore.dev> <430235.patch.714bda6a2b37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430235#discussion_r2252786007
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/homarr/package.nix b/pkgs/by-name/ho/homarr/package.nix
> @@ -0,0 +1,186 @@
> [...]
> +
> +  patches = [
> +    # nextjs tries to download google fonts from the internet during buildPhase and fails in Nix sandbox.
> +    # We patch the code to expect a local font from src/app/Inter.ttf that we load from Nixpkgs in preBuild phase.
> +    ./0001-font-replace-remote-google-font-with-local.patch
> +    ./0002-ports-allow-variable-ports-for-web-and-websockets.patch
> +    ./0003-redis-allow-custom-db.patch
> +    ./0004-nodejs-relax-dep-to-22.17.patch

wonder if there's a better way to relax the `engine` key in package.json to `nodejs.version`. Maybe I just need to do a replace on the engine? 22.18 isn't in yet and this'll likely continue to be an issue.
