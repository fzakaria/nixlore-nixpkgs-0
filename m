From: "S0AndS0" <S0AndS0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] radio-active: init at 2.9.1
Date: Tue, 09 Sep 2025 04:04:43 +0000
Message-ID: <441029.rc2331951168@nixpkgs.nixlore.dev>
In-Reply-To: <441029.rc2331836539@nixpkgs.nixlore.dev>
References: <441029@nixpkgs.nixlore.dev> <441029.rc2331836539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441029#discussion_r2331951168
X-GitHub-Login: S0AndS0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/radio-active/package.nix b/pkgs/by-name/ra/radio-active/package.nix
> @@ -0,0 +1,121 @@
> [...]
> +    pyradios_1-0-2
> +    zenlog
> +    requests-cache
> +    rich
> +    pick
> +  ];
> +
> +  propagatedBuildInputs = [

Thanks for the docs link!  Seems like `substituteInPlace` is where I should put `ffmpeg` dependence (and other run-time dependencies) that ain't from Python?

> - Non-python runtime dependencies should be added via explicit wrapping or patching (using e.g. `substituteInPlace`), rather than through propagation via `dependencies`/`propagatedBuildInputs`, to reduce clutter in `$PATH`.

The other problem of focus now be that swapping `propagatedBuildInputs` with `dependencies` breaks the Home Manager module tests.

I'll give `substituteInPlace` a try when I next boot-up :-)
