From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pnpmConfigHook: strip pnpm install state from outputs
Date: Wed, 26 Aug 2026 11:49:58 +0000
Message-ID: <556271.rc3862412821@nixpkgs.nixlore.dev>
In-Reply-To: <556271.patch.0846fd2fec04@nixpkgs.nixlore.dev>
References: <556271@nixpkgs.nixlore.dev> <556271.patch.0846fd2fec04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556271#discussion_r3862412821
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-pnpm-deps/pnpm-config-hook.sh b/pkgs/build-support/node/fetch-pnpm-deps/pnpm-config-hook.sh
> @@ -122,3 +121,50 @@ pnpmConfigHook() {
> [...]
> +    done
> +}
> +
> +# dontPnpmConfigure is documented as fully disabling pnpmConfigHook, so it has
> +# to disable this half too -- a derivation that opts out is not necessarily one
> +# where deleting files is safe. netbird sets it on its goModules, which is
> +# fixed-output: a deletion there would change content the declared hash covers.
> +# dontPnpmStripInstallState opts out of only the strip.

```suggestion
```
