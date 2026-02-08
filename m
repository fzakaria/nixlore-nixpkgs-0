From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubectl-oidc-login: init at 1.35.2
Date: Sun, 08 Feb 2026 01:02:02 +0000
Message-ID: <487744.rc2778315581@nixpkgs.nixlore.dev>
In-Reply-To: <487744.patch.de74d26b2200@nixpkgs.nixlore.dev>
References: <487744@nixpkgs.nixlore.dev> <487744.patch.de74d26b2200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487744#discussion_r2778315581
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ku/kubectl-oidc-login/package.nix b/pkgs/by-name/ku/kubectl-oidc-login/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +    mv $out/bin/{kubelogin,${finalAttrs.binaryName}}
> +  '';
> +
> +  passthru.tests.version = testers.testVersion {
> +    package = finalAttrs.finalPackage;
> +    command = "${finalAttrs.meta.mainProgram} version";
> +  };
> +  # let Nixpkgs bot auto-update this package.

```suggestion
  nativeInstallCheckInputs = [ versionCheckHook ];
  doInstallCheck = true;
```
