From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gz-tools: set setup-hook for plugins; sdformat: init at 16.1.0
Date: Sun, 07 Sep 2025 01:49:55 +0000
Message-ID: <432526.rc2328437882@nixpkgs.nixlore.dev>
In-Reply-To: <432526@nixpkgs.nixlore.dev>
References: <432526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432526#discussion_r2328437882
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gz/gz-cmake/package.nix b/pkgs/by-name/gz/gz-cmake/package.nix
> @@ -26,29 +27,30 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    python3
>    ];
>  
>    cmakeFlags = [
>      (lib.cmakeBool "BUILDSYSTEM_TESTING" finalAttrs.doCheck)
> +    (lib.cmakeBool "BUILD_TESTING" finalAttrs.doCheck)
> +    (lib.cmakeBool "BUILD_EXAMPLES" false) # Disable examples if they are problematic
>    ];

```suggestion
# Disable examples by default (they are problematic)
doBuildExamples = false;

cmakeFlags = [
(lib.cmakeBool "BUILDSYSTEM_TESTING" finalAttrs.doCheck)
    (lib.cmakeBool "BUILD_TESTING" finalAttrs.doCheck)
    (lib.cmakeBool "BUILD_EXAMPLES" finalAttrs.doBuildExamples)
];
```

This is probably something that should be configurable
