From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyexiv2: init at 2.16.0
Date: Mon, 10 Aug 2026 18:01:12 +0000
Message-ID: <546026.rc3752071590@nixpkgs.nixlore.dev>
In-Reply-To: <546026.patch.4c8b30e2ecdf@nixpkgs.nixlore.dev>
References: <546026@nixpkgs.nixlore.dev> <546026.patch.4c8b30e2ecdf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546026#discussion_r3752071590
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyexiv2/default.nix b/pkgs/development/python-modules/pyexiv2/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +
> +  build-system = [
> +    setuptools
> +    pybind11
> +  ];
> +
> +  preBuild = ''
> +    ln -s ${pkgs.exiv2.lib}/lib/libexiv2.so pyexiv2/lib/libexiv2.so

Please use stdenv.hostPlatform.extensions.sharedLibrary to be cross-platform friendly from the beginning.
