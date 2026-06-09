From: "douzebis" <douzebis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prototools: init at 0.2.0
Date: Tue, 09 Jun 2026 05:11:40 +0000
Message-ID: <525997.rc3378072754@nixpkgs.nixlore.dev>
In-Reply-To: <525997.rc3376810426@nixpkgs.nixlore.dev>
References: <525997@nixpkgs.nixlore.dev> <525997.rc3376810426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525997#discussion_r3378072754
X-GitHub-Login: douzebis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/protoscan/default.nix b/pkgs/development/python-modules/protoscan/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +    installShellCompletion --cmd protoscan \
> +      --bash <(_PROTOSCAN_COMPLETE=bash_source $out/bin/protoscan) \
> +      --zsh  <(_PROTOSCAN_COMPLETE=zsh_source  $out/bin/protoscan) \
> +      --fish <(_PROTOSCAN_COMPLETE=fish_source $out/bin/protoscan)
> +    # protoscan-gen-man calls mkdir(parents=True) internally; no mkdir needed.
> +    # SOURCE_DATE_EPOCH and LC_ALL ensure reproducible man page output.
> +    SOURCE_DATE_EPOCH=0 LC_ALL=C $out/bin/protoscan-gen-man $out/share/man/man1
> +  '';

This comment looks incorrect.

The postInstall phase is the established nixpkgs convention for installShellCompletion with Click-based packages. Looking at pynitrokey, yubikey-manager, khal, pipenv, esptool, and several others in the tree — all use postInstall. No nixpkgs package uses postFixup for this.

The reason it works: buildPythonPackage (via pip/setuptools) installs the entry-point script into $out/bin/ during installPhase, before postInstall runs. The wrapPythonPrograms hook that sets PYTHONPATH in the wrapper runs later (in postFixup), but Click's bash_source/zsh_source/fish_source completion generation only needs the module importable — and PYTHONPATH is already set correctly in the build environment at that point because the package's own sitePackages are on the path during the build.
