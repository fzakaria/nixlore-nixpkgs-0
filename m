From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixosTests/cosmic: move core logic into a dedicated script
Date: Fri, 05 Jun 2026 08:39:16 +0000
Message-ID: <519448.rc3361470167@nixpkgs.nixlore.dev>
In-Reply-To: <519448.rc3361361865@nixpkgs.nixlore.dev>
References: <519448@nixpkgs.nixlore.dev> <519448.rc3361361865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519448#discussion_r3361470167
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/cosmic/default.nix b/nixos/tests/cosmic/default.nix
> @@ -0,0 +1,179 @@
> [...]
> +    '';
> +  };
> +  # Use `writeShellScriptBin` instead of `writeShellScript` so that the
> +  # process name in the journald log appears as 'cosmicTest[$pid]'
> +  cosmicTest = config.node.pkgs.writeShellScriptBin "cosmicTest" ''
> +    exec ${config.node.pkgs.python3Minimal}/bin/python3 ${./test-script.py} \
> +        --log-file-path ${logFilePath} \
> +        --cosmic-reader-pdf ${emptyPDF}/empty.pdf \

The 1st suggestion doesn't apply here because the `installPhase` copies the PDF to `$out/empty.pdf`. We could simply copy it to `$out`, will test that.

As for the 2nd suggestion, that doesn't work since `emptyPDF` is part of the let-in block, not part of nixpkgs' packages. And I don't see a reason to add it to `pkgs/by-name` for a derivation that doesn't provide an executable binary. I'm not opposed. Just not sure if adding it to nixkpgs is the right call here.
