From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildstream-plugins: run the test suite as a NixOS VM test
Date: Mon, 05 Oct 2026 21:35:45 +0000
Message-ID: <567698.rc4189080690@nixpkgs.nixlore.dev>
In-Reply-To: <567698.patch.56eb121e1ec0@nixpkgs.nixlore.dev>
References: <567698@nixpkgs.nixlore.dev> <567698.patch.56eb121e1ec0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567698#discussion_r4189080690
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/buildstream-plugins.nix b/nixos/tests/buildstream-plugins.nix
> @@ -0,0 +1,94 @@
> [...]
> +  # `buildstream`'s own `bst` entry point bakes its dependencies' site-packages
> +  # directories directly into that script (via `site.addsitedir`), rather than
> +  # exposing them under `${buildstream}/${python3.sitePackages}`; `toPythonModule`
> +  # is needed to pull `buildstream` and its dependencies into a shared
> +  # environment that `pytest` can import from.
> +  pythonEnv = pkgs.python3.withPackages (
> +    ps: with ps; [
> +      (ps.toPythonModule buildstream)

Why not call `toPythonModule` in the `let`?
