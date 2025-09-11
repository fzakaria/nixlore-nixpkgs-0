From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brush-splat: init at 0.2.0
Date: Thu, 11 Sep 2025 16:57:35 +0000
Message-ID: <442003.rc2341790775@nixpkgs.nixlore.dev>
In-Reply-To: <442003.patch.679309d85d89@nixpkgs.nixlore.dev>
References: <442003@nixpkgs.nixlore.dev> <442003.patch.679309d85d89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442003#discussion_r2341790775
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/brush-splat/package.nix b/pkgs/by-name/br/brush-splat/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +  ++ lib.optionals stdenv.isLinux [
> +    wayland
> +  ];
> +
> +  env = {
> +    ZSTD_SYS_USE_PKG_CONFIG = true;
> +  };
> +

```suggestion

  nativeInstallCheckInputs = [
    versionCheckHook
  ];
  versionCheckProgramArg = "--version";
  doInstallCheck = true;
  
  passthru = {
    updateScript = nix-update-script { };
  };

```
If possible
