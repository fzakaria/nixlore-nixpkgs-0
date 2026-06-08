From: "douzebis" <douzebis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prototools: init at 0.2.0
Date: Mon, 08 Jun 2026 22:09:38 +0000
Message-ID: <525997.rc3376643872@nixpkgs.nixlore.dev>
In-Reply-To: <525997.rc3376616253@nixpkgs.nixlore.dev>
References: <525997@nixpkgs.nixlore.dev> <525997.rc3376616253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525997#discussion_r3376643872
X-GitHub-Login: douzebis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/protoscan/default.nix b/pkgs/development/python-modules/protoscan/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
> +    installShellCompletion --cmd protoscan \
> +      --bash <(_PROTOSCAN_COMPLETE=bash_source $out/bin/protoscan) \
> +      --zsh  <(_PROTOSCAN_COMPLETE=zsh_source  $out/bin/protoscan) \
> +      --fish <(_PROTOSCAN_COMPLETE=fish_source $out/bin/protoscan)
> +    # protoscan-gen-man calls mkdir(parents=True) internally; no mkdir needed.
> +    $out/bin/protoscan-gen-man $out/share/man/man1
> +  '';

OK. Done. All four packages (fdp-scan, protoscan, prototext-codec, and the Rust prototext) now consume the same src from pkgs/by-name/pr/prototools/src.nix. The fetchFromGitHub call exists in exactly one place — future version bumps only need to update src.nix.
