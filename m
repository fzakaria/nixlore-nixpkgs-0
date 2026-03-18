From: "nouritsu" <nouritsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] periodic-table-cli: init at 2.1.2
Date: Wed, 18 Mar 2026 15:03:12 +0000
Message-ID: <478478.rc2954092509@nixpkgs.nixlore.dev>
In-Reply-To: <478478.rc2943470587@nixpkgs.nixlore.dev>
References: <478478@nixpkgs.nixlore.dev> <478478.rc2943470587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478478#discussion_r2954092509
X-GitHub-Login: nouritsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pe/periodic-table-cli/package.nix b/pkgs/by-name/pe/periodic-table-cli/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-0b6JQWIH9BpfpeMDlsnxwsg1ai4xyCosmIphtYdTR5E=";
> +  };
> +
> +  # package has no external deps
> +  postPatch = ''
> +    cp ${./package-lock.json} package-lock.json
> +    mkdir -p node_modules

Moving this to `postInstall` seems to lead to -
```
error: Cannot build '/nix/store/xdypns5pb6vgqahrgf5f1xsnvnq5dpr8-periodic-table-cli-2.1.2.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/mh7alc0sy5b5azarr4g68ylsw44v3j1f-periodic-table-cli-2.1.2
       Last 25 log lines:
       > Validating consistency between /build/source/package-lock.json and /nix/store/8lgqig864rzwaibr3yzmfa5cz8wrhg2n-periodic-table-cli-2.1.2-npm-deps/package-lock.json
       > Setting npm_config_cache to /nix/store/8lgqig864rzwaibr3yzmfa5cz8wrhg2n-periodic-table-cli-2.1.2-npm-deps
       > Installing dependencies
       >
       > up to date, audited 1 package in 290ms
       >
       > found 0 vulnerabilities
       > patching script interpreter paths in node_modules
       > find: 'node_modules': No such file or directory
       > rebuilt dependencies successfully
       > patching script interpreter paths in node_modules
       > find: 'node_modules': No such file or directory
       > Finished npmConfigHook
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: buildPhase
       > no Makefile or custom buildPhase, doing nothing
       > Running phase: installPhase
       > Executing npmInstallHook
       >
       > up to date, audited 1 package in 201ms
       >
       > found 0 vulnerabilities
       > find: 'node_modules': No such file or directory
       For full logs, run:
         nix log /nix/store/xdypns5pb6vgqahrgf5f1xsnvnq5dpr8-periodic-table-cli-2.1.2.drv
```
I have instead moved the `mkdir` to `preInstall`.
