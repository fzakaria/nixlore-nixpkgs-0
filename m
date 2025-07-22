From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-lovelace-modules.xiaomi-vacuum-map-card: init at 2.3.1
Date: Tue, 22 Jul 2025 16:55:14 +0000
Message-ID: <427291.rc2223235489@nixpkgs.nixlore.dev>
In-Reply-To: <427291.rc2222125008@nixpkgs.nixlore.dev>
References: <427291@nixpkgs.nixlore.dev> <427291.rc2222125008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427291#discussion_r2223235489
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/xiaomi-vacuum-map-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/xiaomi-vacuum-map-card/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +  patchedPackageJSON = runCommand "package.json" { } ''
> +    ${lib.getExe jq} '.devDependencies."rollup-plugin-typescript2" = "^0.36.0"' ${src}/package.json > $out
> +  '';
> +
> +  postPatch = ''
> +    cp ${patchedPackageJSON} ./package.json
> +    cp ${./package-lock.json} ./package-lock.json
> +  '';

[yes](https://github.com/PiotrMachowski/lovelace-xiaomi-vacuum-map-card/issues/851)
