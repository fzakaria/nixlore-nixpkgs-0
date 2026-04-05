From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flatcc: fix build, cleanup
Date: Sun, 05 Apr 2026 21:09:23 +0000
Message-ID: <507002.rc3037358980@nixpkgs.nixlore.dev>
In-Reply-To: <507002.patch.daa829caae26@nixpkgs.nixlore.dev>
References: <507002@nixpkgs.nixlore.dev> <507002.patch.daa829caae26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507002#discussion_r3037358980
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flatcc/package.nix b/pkgs/by-name/fl/flatcc/package.nix
> @@ -42,18 +46,47 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      url = "https://github.com/dvidelabs/flatcc/commit/7c199e3b191a6f714694035f1eba40112e71675c.patch";
> +      hash = "sha256-kGupiMVa2r+hsQnknatRK+EfscNjJD0T75NY1ELkJ5U=";
> +    })
> +
> +    # Fix implicit int conversion on negation for int8/int16
> +    # Manual backport of:
> +    # https://github.com/dvidelabs/flatcc/commit/5df663837c93eb7516890c27574dcc4b042890cb
> +    ./fix-pprintint-implicit-int-conversion.patch

```suggestion
    (fetchpatch {
      name = "fix-pprintint-implicit-int-conversion.patch";
      url = "https://github.com/dvidelabs/flatcc/commit/5df663837c93eb7516890c27574dcc4b042890cb.patch";
      hash = "sha256-pntpatUDkZbj5pEViA8jDvXP+9KNdfhUDQCUd598Lxg=";
      excludes = [ "CHANGELOG.md" ];
    })
```
