From: "therishidesai" <therishidesai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rerun: fix wasm --no-modules build failure
Date: Tue, 19 Aug 2025 21:49:32 +0000
Message-ID: <434890.rc2286411577@nixpkgs.nixlore.dev>
In-Reply-To: <434890.rc2286138048@nixpkgs.nixlore.dev>
References: <434890@nixpkgs.nixlore.dev> <434890.rc2286138048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434890#discussion_r2286411577
X-GitHub-Login: therishidesai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/rerun/package.nix b/pkgs/by-name/re/rerun/package.nix
> @@ -99,6 +99,26 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> +
> +      # resource dir + builtins from the unwrapped clang
> +      resourceDir = "${clang-unwrapped.lib}/lib/clang/${major-version}";
> +      includeDir = "${libclang-unwrapped}/lib/clang/${major-version}/include";
> +    in
> +    {
> +      CC_wasm32_unknown_unknown = "${clang-unwrapped}/bin/clang";
> +      CFLAGS_wasm32_unknown_unknown = "-isystem ${includeDir} -resource-dir ${resourceDir}";

TIL about `getLib`
