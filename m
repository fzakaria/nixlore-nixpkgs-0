From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] circuit-artist: init at 1.0.5-unstable-2026-07-07
Date: Mon, 10 Aug 2026 16:20:04 +0000
Message-ID: <489787.rc3751321597@nixpkgs.nixlore.dev>
In-Reply-To: <489787.patch.3cc46d4625af@nixpkgs.nixlore.dev>
References: <489787@nixpkgs.nixlore.dev> <489787.patch.3cc46d4625af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489787#discussion_r3751321597
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ci/circuit-artist/package.nix b/pkgs/by-name/ci/circuit-artist/package.nix
> @@ -0,0 +1,91 @@
> [...]
> +  strictDeps = true;
> +
> +  nativeBuildInputs = [
> +    cmake
> +    pkg-config
> +
> +    # override doesn't preserve splicing https://github.com/NixOS/nixpkgs/issues/132651
> +    # Has to use `makeShellWrapper` from `buildPackages` even though `makeShellWrapper` from the inputs is spliced because `propagatedBuildInputs` would pick the wrong one because of a different offset.

```suggestion
    # makeShellWrapper is required to be able to use --run and the override is required as propagatedBuildInputs as picks the wrong one
```
