From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixosTests/cosmic: move core logic into a dedicated script
Date: Fri, 05 Jun 2026 19:31:28 +0000
Message-ID: <519448.rc3364912023@nixpkgs.nixlore.dev>
In-Reply-To: <519448.rc3361361865@nixpkgs.nixlore.dev>
References: <519448@nixpkgs.nixlore.dev> <519448.rc3361361865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519448#discussion_r3364912023
X-GitHub-Login: Pandapip1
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

This is specifically if https://github.com/NixOS/nixpkgs/pull/519448#discussion_r3361332014 is applied
