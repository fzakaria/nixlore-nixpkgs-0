From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sv-lang_10: fix build against fmt 12
Date: Wed, 12 Aug 2026 14:55:27 +0000
Message-ID: <551902.rc3767559001@nixpkgs.nixlore.dev>
In-Reply-To: <551902.patch.722cbd34a756@nixpkgs.nixlore.dev>
References: <551902@nixpkgs.nixlore.dev> <551902.patch.722cbd34a756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551902#discussion_r3767559001
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sv/sv-lang_10/package.nix b/pkgs/by-name/sv/sv-lang_10/package.nix
> @@ -35,6 +35,14 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    # fmt 12 moved fmt::format's declaration out of the lightweight
> +    # fmt/core.h into fmt/format.h (format.h is a strict superset, so this
> +    # is safe everywhere it's used). Same fix as upstream slang applied for
> +    # 11.0 (commit 5a898b4b9225d281902fcd59fe4732b1561677d2), backported
> +    # here since nixpkgs pins slang 10.0 specifically for circt.
> +    grep -rl '#include <fmt/core.h>' --include='*.h' --include='*.cpp' . | \
> +      xargs sed -i 's|#include <fmt/core.h>|#include <fmt/format.h>|'
>    '';

```suggestion
    ''
    # fmt 12 moved fmt::format's declaration out of the lightweight
    # fmt/core.h into fmt/format.h (format.h is a strict superset, so this
    # is safe everywhere it's used). Same fix as upstream slang applied for
    # 11.0 (commit 5a898b4b9225d281902fcd59fe4732b1561677d2), backported
    # here since nixpkgs pins slang 10.0 specifically for circt.
    + ''
    grep -rl '#include <fmt/core.h>' --include='*.h' --include='*.cpp' . | \
      xargs sed -i 's|#include <fmt/core.h>|#include <fmt/format.h>|'
 '';
```
Nit.

Also, can this be submitted upstream?
