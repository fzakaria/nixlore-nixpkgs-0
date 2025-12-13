From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pnpm: refactor fetchDeps and configHook to top-level attributes
Date: Sat, 13 Dec 2025 11:33:31 +0000
Message-ID: <469437.rc2616250217@nixpkgs.nixlore.dev>
In-Reply-To: <469437.patch.2e7e1615b412@nixpkgs.nixlore.dev>
References: <469437@nixpkgs.nixlore.dev> <469437.patch.2e7e1615b412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469437#discussion_r2616250217
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/e-/e-search/package.nix b/pkgs/by-name/e-/e-search/package.nix
> @@ -68,9 +68,7 @@ stdenv.mkDerivation (finalAttrs: {
>      inherit (finalAttrs) pname version src;
>      inherit pnpm;
>      fetcherVersion = 2;
> -    prePnpmInstall = ''
> -      export PATH=$PATH:${gitMinimal}/bin
> -    '';
> +    nativeBuildInputs = [ gitMinimal ];

```console
e-search-pnpm-deps>  ENOENT  Command failed with ENOENT: git init
e-search-pnpm-deps> spawn git ENOENT
```
