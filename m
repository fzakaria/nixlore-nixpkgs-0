From: "DrymarchonShaun" <DrymarchonShaun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gamma-launcher: init at 2.5
Date: Mon, 25 Aug 2025 23:04:51 +0000
Message-ID: <430510.rc2299323837@nixpkgs.nixlore.dev>
In-Reply-To: <430510.rc2269794156@nixpkgs.nixlore.dev>
References: <430510@nixpkgs.nixlore.dev> <430510.rc2269794156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430510#discussion_r2299323837
X-GitHub-Login: DrymarchonShaun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-unrar/default.nix b/pkgs/development/python-modules/python-unrar/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +  build-system = [
> +    setuptools
> +  ];
> +
> +  patches = [
> +    (replaceVars ./use_nix_unrar_path.patch {
> +      unrar_lib_path = "${unrar}/lib/libunrar.so";

I'm not sure what I need to do here, AFAIK everything here should support darwin, but evidently not working, (based on keenan's `nixpkgs-review` below), and I don't have a darwin system to test on. 

Just disabling darwin by setting `meta.platforms = lib.platforms.linux;` in the `python-unrar` package breaks it and gamma-launcher, both are reported as being nonexistant according to `nix shell`
```
$ nix shell .#gamma-launcher
error: flake 'git+file:///home/shaun/.src/nixpkgs' does not provide attribute 'packages.x86_64-linux.gamma-launcher', 'legacyPackages.x86_64-linux.gamma-launcher' or 'gamma-launcher'
$ nix shell .#python3Packages.python-unrar
error: flake 'git+file:///home/shaun/.src/nixpkgs' does not provide attribute 'packages.x86_64-linux.python3Packages.python-unrar', 'legacyPackages.x86_64-linux.python3Packages.python-unrar' or 'python3Packages.python-unrar'
```
