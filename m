From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] funkwhale: init at 2.0.18; nixos/funkwhale: init module
Date: Mon, 25 May 2026 10:47:33 +0000
Message-ID: <512046.rc3297652406@nixpkgs.nixlore.dev>
In-Reply-To: <512046.rc3296806406@nixpkgs.nixlore.dev>
References: <512046@nixpkgs.nixlore.dev> <512046.rc3296806406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512046#discussion_r3297652406
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/web-apps/funkwhale/default.nix b/nixos/tests/web-apps/funkwhale/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +    # Typesense integration works.
> +    machine.succeed("sudo -u funkwhale funkwhale-manage generate_typesense_index")
> +    machine.wait_for_console_text("typesense\\.build_canonical_index.*succeeded")
> +  '';
> +
> +  # Debug interactively with:
> +  # - nix build -f . nixosTests.funkwhale.driverInteractive
> +  # - ./result/bin/nixos-test-driver

I think this is fine to leave it as is.

I have this for easy copy paste and replace `nix` with `nom`. Unfortunately there is no `nom run` subcommand.

The alternative is `--log-format internal-json 2>&1 | nom --json` appended to any nix command but that is not as easy as `nix` -> `nom` and requires some shell history backward searching.
