From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gz-tools: set setup-hook for plugins; sdformat: init at 16.1.0
Date: Sun, 07 Sep 2025 01:59:22 +0000
Message-ID: <432526.rc2328440033@nixpkgs.nixlore.dev>
In-Reply-To: <432526@nixpkgs.nixlore.dev>
References: <432526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432526#discussion_r2328440033
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gz/gz-math/package.nix b/pkgs/by-name/gz/gz-math/package.nix
> @@ -0,0 +1,110 @@
> [...]
> +  '';
> +
> +  outputs = [ "out" ] ++ lib.optionals withPython [ "python" ];
> +
> +  postInstall = lib.optionalString withPython ''
> +    mkdir -p $python/${python3Packages.python.sitePackages}
> +    if [ -d "$out/lib/python" ]; then
> +      cp -r $out/lib/python*/* $python/${python3Packages.python.sitePackages}/

Wouldn't this be better as a symlink?
