From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rerun: fix wasm --no-modules build failure
Date: Tue, 19 Aug 2025 19:24:22 +0000
Message-ID: <434890.rc2286138048@nixpkgs.nixlore.dev>
In-Reply-To: <434890.patch.a0c17836f0b4@nixpkgs.nixlore.dev>
References: <434890@nixpkgs.nixlore.dev> <434890.patch.a0c17836f0b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434890#discussion_r2286138048
X-GitHub-Login: GaetanLepage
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

```suggestion
      inherit (llvmPackages) clang-unwrapped;
      major-version = builtins.head (builtins.splitVersion clang-unwrapped.version);

      # resource dir + builtins from the unwrapped clang
      resourceDir = "${lib.getLib clang-unwrapped}/lib/clang/${major-version}";
      includeDir = "${lib.getLib llvmPackages.libclang}/lib/clang/${major-version}/include";
    in
    {
      CC_wasm32_unknown_unknown = lib.getExe clang-unwrapped;
      CFLAGS_wasm32_unknown_unknown = "-isystem ${includeDir} -resource-dir ${resourceDir}";
```
Even simpler ;)
