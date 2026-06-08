From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prototools: init at 0.2.0
Date: Mon, 08 Jun 2026 22:54:44 +0000
Message-ID: <525997.rc3376810426@nixpkgs.nixlore.dev>
In-Reply-To: <525997.patch.d5a18920720a@nixpkgs.nixlore.dev>
References: <525997@nixpkgs.nixlore.dev> <525997.patch.d5a18920720a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525997#discussion_r3376810426
X-GitHub-Login: copilot-pull-request-reviewer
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

`$out/bin/protoscan` and `$out/bin/protoscan-gen-man` are Python entrypoints; at `postInstall` time they are typically not wrapped yet (wrapping happens in fixup), so these commands can fail due to missing `PYTHONPATH`/runtime deps. Prefer moving this block to `postFixup` (after wrapping) or invoke the module via `${python.interpreter}` with an explicit `PYTHONPATH` that includes `$out/${python.sitePackages}`.
