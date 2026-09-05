From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pnpm_12: init at 12.3.4
Date: Sat, 05 Sep 2026 00:47:21 +0000
Message-ID: <547612.rc3938872385@nixpkgs.nixlore.dev>
In-Reply-To: <547612.rc3938215171@nixpkgs.nixlore.dev>
References: <547612@nixpkgs.nixlore.dev> <547612.rc3938215171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547612#discussion_r3938872385
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/pnpm/generic-rust.nix b/pkgs/development/tools/pnpm/generic-rust.nix
> @@ -0,0 +1,99 @@
> [...]
> +    tests = {
> +      inherit (tests) pnpm;
> +      version = testers.testVersion { package = finalAttrs.finalPackage; };
> +    };
> +
> +    updateScript = writeScript "pnpm-update-script" ''
> +      #!/usr/bin/env nix-shell
> +      #!nix-shell -i bash -p curl jq common-updater-scripts

Also `common-updater-scripts` is not used.

As an extra step we could add `--pure` and the remaining common dependencies that are needed:
`#!nix-shell --pure --keep GITHUB_TOKEN -i bash -p curl cacert jq nix-update git`
