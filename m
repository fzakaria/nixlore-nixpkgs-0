From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.rds2py: init at 0.7.3
Date: Tue, 23 Sep 2025 18:24:26 +0000
Message-ID: <442058.rc2373129494@nixpkgs.nixlore.dev>
In-Reply-To: <442058.rc2368563261@nixpkgs.nixlore.dev>
References: <442058@nixpkgs.nixlore.dev> <442058.rc2368563261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442058#discussion_r2373129494
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rds2py/default.nix b/pkgs/development/python-modules/rds2py/default.nix
> @@ -0,0 +1,148 @@
> [...]
> +  # setuptools drives the build, not the cmake hook, so cmakeFlags/CMAKE_ARGS
> +  # have no effect. Upstream's CMake tries to find zlib, which fails unless we
> +  # inject include/lib paths. To solve this, we wrap cmake in a script:
> +  #   - If invoked with "--build", we forward arguments unmodified.
> +  #   - Otherwise (the configure step), we add ZLIB_* paths explicitly.
> +  # This ensures only the configure step is patched, while the build step works
> +  # normally.
> +  preConfigure = ''

Great detective work, that did it!
