From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pnpm: refactor fetchDeps and configHook to top-level attributes
Date: Sat, 13 Dec 2025 13:21:47 +0000
Message-ID: <469437.rc2616304531@nixpkgs.nixlore.dev>
In-Reply-To: <469437.rc2616233796@nixpkgs.nixlore.dev>
References: <469437@nixpkgs.nixlore.dev> <469437.rc2616233796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469437#discussion_r2616304531
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
> @@ -349,44 +349,79 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    };
>  })
>  ```
>  
> -NOTE: It is highly recommended to use a pinned version of pnpm (i.e., `pnpm_8` or `pnpm_9`), to increase future reproducibility. It might also be required to use an older version if the package needs support for a certain lock file version.
> +It is highly recommended to use a pinned version of pnpm (i.e., `pnpm_9` or `pnpm_10`), to increase future reproducibility. It might also be required to use an older version if the package needs support for a certain lock file version. To do so, you can pass the `pnpm` argument to `fetchPnpmDeps` and override the `pnpm` arg in `pnpmConfigHook`. Here are the changes in the example above to use a pinned pnpm version:
> +
> +<!-- TODO: Does splicing still work when overriding in nativeBuildInputs here? -->

This was mainly about splicing that happens when using nixpkgs cross infrastructure. I think it should just be fine, but I haven't verified that cross builds use the right package (the build package instead of the host package)
