From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixosTests/cosmic: move core logic into a dedicated script
Date: Fri, 05 Jun 2026 08:16:55 +0000
Message-ID: <519448.rc3361361865@nixpkgs.nixlore.dev>
In-Reply-To: <519448.patch.5b01aec3e870@nixpkgs.nixlore.dev>
References: <519448@nixpkgs.nixlore.dev> <519448.patch.5b01aec3e870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519448#discussion_r3361361865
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

Would be replaced with


```suggestion
        --cosmic-reader-pdf ${emptyPDF} \
```

or 

```suggestion
        --cosmic-reader-pdf ${config.node.pkgs.emptyPDF} \
```
