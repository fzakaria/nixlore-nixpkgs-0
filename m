From: "douzebis" <douzebis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prototools: init at 0.2.0
Date: Mon, 08 Jun 2026 13:36:36 +0000
Message-ID: <525997.rc3373608651@nixpkgs.nixlore.dev>
In-Reply-To: <525997.rc3373014179@nixpkgs.nixlore.dev>
References: <525997@nixpkgs.nixlore.dev> <525997.rc3373014179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525997#discussion_r3373608651
X-GitHub-Login: douzebis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/protoscan/default.nix b/pkgs/development/python-modules/protoscan/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +
> +  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
> +    installShellCompletion --cmd protoscan \
> +      --bash <(_PROTOSCAN_COMPLETE=bash_source $out/bin/protoscan) \
> +      --zsh  <(_PROTOSCAN_COMPLETE=zsh_source  $out/bin/protoscan) \
> +      --fish <(_PROTOSCAN_COMPLETE=fish_source $out/bin/protoscan)
> +    $out/bin/protoscan-gen-man $out/share/man/man1
> +  '';

Added a comment to clarify that the directory is created by the generator.
