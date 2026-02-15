From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mole-cleaner: init at 1.21.0
Date: Sun, 15 Feb 2026 07:17:16 +0000
Message-ID: <480523.rc2808697850@nixpkgs.nixlore.dev>
In-Reply-To: <480523.patch.2783179290cf@nixpkgs.nixlore.dev>
References: <480523@nixpkgs.nixlore.dev> <480523.patch.2783179290cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480523#discussion_r2808697850
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/mole-cleaner/package.nix b/pkgs/by-name/mo/mole-cleaner/package.nix
> @@ -0,0 +1,102 @@
> [...]
> +  nativeInstallCheckInputs = [
> +    versionCheckHook
> +    writableTmpDirAsHomeHook
> +  ];
> +  doInstallCheck = true;
> +  versionCheckKeepEnvironment = [ "HOME" ];
> +  versionCheckProgramArg = "--version";
> +

Make it possible to run `nix-shell maintainers/scripts/update.nix --argstr package mole-cleaner` by adding:

```suggestion

  passthru.updateScript = nix-update-script {
    extraArgs = [ "--version-regex=^V(\\d+\\.\\d+\\.\\d+)$" ];
  };
```
