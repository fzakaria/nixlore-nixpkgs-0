From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rauthy: init at 0.33.4
Date: Wed, 14 Jan 2026 12:34:10 +0000
Message-ID: <479769.rc2690258606@nixpkgs.nixlore.dev>
In-Reply-To: <479769.patch.43ad34a7d152@nixpkgs.nixlore.dev>
References: <479769@nixpkgs.nixlore.dev> <479769.patch.43ad34a7d152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479769#discussion_r2690258606
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/rauthy/package.nix b/pkgs/by-name/ra/rauthy/package.nix
> @@ -0,0 +1,128 @@
> [...]
> +    pname = "${pname}-frontend";
> +
> +    sourceRoot = "${src.name}/frontend";
> +
> +    preBuild = ''
> +      mkdir -p ./src/wasm/
> +      cp -r ${wasmModules}/wasm/* ./src/wasm/
> +    '';

Nit: build phases go after patches and deps like `npmDepsHash`.
