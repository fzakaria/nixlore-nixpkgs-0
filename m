From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] foks-server: init at 0.1.5
Date: Sun, 31 Aug 2025 15:12:49 +0000
Message-ID: <426432.rc2312509083@nixpkgs.nixlore.dev>
In-Reply-To: <426432.patch.4dc5df464b87@nixpkgs.nixlore.dev>
References: <426432@nixpkgs.nixlore.dev> <426432.patch.4dc5df464b87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426432#discussion_r2312509083
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/foks-server/package.nix b/pkgs/by-name/fo/foks-server/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +  buildInputs = lib.optionals (stdenv.hostPlatform.isLinux) [ pcsclite ];
> +  nativeBuildInputs = [
> +    pkg-config
> +  ];
> +  ldflags = [
> +    "-X main.LinkerVersion=v${finalAttrs.version}"
> +  ];
> +

```suggestion

  nativeInstallCheckInputs = [
    versionCheckHook
  ];
  versionCheckProgramArg = "version";
  doInstallCheck = true;
  
  passthru = {
    updateScript = nix-update-script { };
  };

```
