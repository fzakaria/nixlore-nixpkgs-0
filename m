From: "nicolas-goudry" <nicolas-goudry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] akeyless: init at 1.143.0
Date: Tue, 27 Oct 2026 20:19:23 +0000
Message-ID: <518105.rc4393678528@nixpkgs.nixlore.dev>
In-Reply-To: <518105.patch.3679c4038a97@nixpkgs.nixlore.dev>
References: <518105@nixpkgs.nixlore.dev> <518105.patch.3679c4038a97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518105#discussion_r4393678528
X-GitHub-Login: nicolas-goudry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ak/akeyless/package.nix b/pkgs/by-name/ak/akeyless/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +
> +  installPhase = ''
> +    runHook preInstall
> +    install -Dm755 $src $out/bin/akeyless
> +    installShellCompletion --bash --name akeyless ${completionSrc}
> +    runHook postInstall
> +  '';
> +

Please add a version check.

Note: `AKEYLESS_CLI_NON_INTERACTIVE` is required here because without it the CLI starts its interactive first-run wizard instead of printing the version, and the check fails.

```suggestion
  '';

  nativeInstallCheckInputs = [ versionCheckHook ];
  doInstallCheck = true;
  # Skip the interactive first-run wizard, which also writes to ~/.akeyless
  preVersionCheck = ''
    export AKEYLESS_CLI_NON_INTERACTIVE=true
  '';
  versionCheckKeepEnvironment = [ "AKEYLESS_CLI_NON_INTERACTIVE" ];

```
