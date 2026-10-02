From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crossover: add x86_64-linux support (builds on #545022)
Date: Fri, 02 Oct 2026 21:04:49 +0000
Message-ID: <566996.rc4169829352@nixpkgs.nixlore.dev>
In-Reply-To: <566996.rc4150293529@nixpkgs.nixlore.dev>
References: <566996@nixpkgs.nixlore.dev> <566996.rc4150293529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566996#discussion_r4169829352
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crossover/package.nix b/pkgs/by-name/cr/crossover/package.nix
> @@ -1,73 +1,395 @@
> [...]
> +
> +    runtimeDependencies = compatLibs64 ++ compatLibs32;
> +
> +    appendRunpaths = [
> +      "${addDriverRunpath.driverLink}/lib"
> +    ]
> +    ++ map (p: "${lib.getLib p}/lib") (runtimeLibs ++ runtimeLibs32)
> +    ++ map (p: "${p}/lib") (compatLibs64 ++ compatLibs32);

Added — `${lib.getLib libpulseaudio}/lib/pulseaudio` and the `pkgsi686Linux` equivalent are now in `appendRunpaths`, matching upstream Wine's wrapper.
