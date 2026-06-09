From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ona-cli: init at 20260522.11804.0
Date: Tue, 09 Jun 2026 22:37:03 +0000
Message-ID: <529948.rc3384273810@nixpkgs.nixlore.dev>
In-Reply-To: <529948.patch.576f1b4a257e@nixpkgs.nixlore.dev>
References: <529948@nixpkgs.nixlore.dev> <529948.patch.576f1b4a257e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529948#discussion_r3384273810
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/ona-cli/package.nix b/pkgs/by-name/on/ona-cli/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +  doInstallCheck = true;
> +  installCheckPhase = ''
> +    runHook preInstallCheck
> +
> +    $out/bin/ona version --dont-check-latest | grep -F ${lib.escapeShellArg finalAttrs.version}
> +
> +    runHook postInstallCheck
> +  '';

this can probably be replaced with something like
```nix
nativeInstallCheckInputs = [ versionCheckHook ];
versionCheckProgramArg = "version --dont-check-latest";
```
you may have to convert the program arg one to a list. not sure.
