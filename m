From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] standard-clojure-style: init at 0.25.0
Date: Sat, 18 Oct 2025 05:31:30 +0000
Message-ID: <453021.rc2441586271@nixpkgs.nixlore.dev>
In-Reply-To: <453021.patch.90d3add6419e@nixpkgs.nixlore.dev>
References: <453021@nixpkgs.nixlore.dev> <453021.patch.90d3add6419e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453021#discussion_r2441586271
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/standard-clojure-style/package.nix b/pkgs/by-name/st/standard-clojure-style/package.nix
> @@ -0,0 +1,89 @@
> [...]
> +    makeBinaryWrapper ${bun}/bin/bun $out/bin/standard-clj \
> +      --prefix PATH : ${lib.makeBinPath [ bun ]} \
> +      --add-flags "run --prefer-offline --no-install $out/cli.mjs"
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {

remove with lib; as it increases eval times
