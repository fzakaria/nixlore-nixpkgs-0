From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: fix darwin build by adding runtime_shaders to checkFeatures
Date: Mon, 16 Feb 2026 08:18:30 +0000
Message-ID: <490957.rc2811167098@nixpkgs.nixlore.dev>
In-Reply-To: <490957.patch.4a37c33e290e@nixpkgs.nixlore.dev>
References: <490957@nixpkgs.nixlore.dev> <490957.patch.4a37c33e290e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490957#discussion_r2811167098
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zed-editor/package.nix b/pkgs/by-name/ze/zed-editor/package.nix
> @@ -196,7 +196,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
>    # to type checking errors in other crates unless this feature is enabled.
> -  checkFeatures = [ "visual-tests" ];
> +  # gpui/runtime_shaders is required on darwin for the same reason as buildFeatures above:
> +  # without it, build.rs invokes the proprietary Metal shader compiler.
> +  checkFeatures = [
> +    "visual-tests"
> +  ]
> +  ++ lib.optionals stdenv.hostPlatform.isDarwin [ "gpui/runtime_shaders" ];

Nice catch! We probably always want to just append the test feature to the already set build features, so it might make sense to instead go with:

```suggestion
  ++ finalAttrs.buildFeatures;
```
