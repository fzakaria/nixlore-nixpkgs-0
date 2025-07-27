From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pnpm.fetchDeps: assert fetcherVersion to only allow supported values
Date: Sun, 27 Jul 2025 12:07:31 +0000
Message-ID: <427828.rc2233940316@nixpkgs.nixlore.dev>
In-Reply-To: <427828.patch.aeaaf47524d9@nixpkgs.nixlore.dev>
References: <427828@nixpkgs.nixlore.dev> <427828.patch.aeaaf47524d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427828#discussion_r2233940316
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/pnpm/fetch-deps/default.nix b/pkgs/development/tools/pnpm/fetch-deps/default.nix
> @@ -50,6 +55,17 @@ in
>        "pnpm.fetchDeps: `fetcherVersion` is not set, see https://nixos.org/manual/nixpkgs/stable/#javascript-pnpm-fetcherVersion."
>      ) true;
>  
> +    assert
> +      (lib.throwIf (builtins.elem fetcherVersion supportedFetcherVersions) "pnpm.fetchDeps `fetcherVersion` is not set to a supported value (${

```suggestion
      (lib.throwIf (!builtins.elem fetcherVersion supportedFetcherVersions) "pnpm.fetchDeps `fetcherVersion` is not set to a supported value (${
```
