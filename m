From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] timr-tui: init at 1.6.1
Date: Wed, 03 Dec 2025 09:28:01 +0000
Message-ID: <467073.rc2584309328@nixpkgs.nixlore.dev>
In-Reply-To: <467073.patch.e7f002afaa80@nixpkgs.nixlore.dev>
References: <467073@nixpkgs.nixlore.dev> <467073.patch.e7f002afaa80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467073#discussion_r2584309328
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/timr-tui/package.nix b/pkgs/by-name/ti/timr-tui/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +  nativeCheckInputs = [
> +    writableTmpDirAsHomeHook
> +  ];
> +
> +  nativeInstallCheckInputs = [
> +    versionCheckHook
> +  ];
> +  versionCheckProgramArg = "--version";

```suggestion
  versionCheckProgramArg = "--version";
  # Error: Operation not permitted (os error 1)
  versionCheckKeepEnvironment = lib.optionals stdenv.hostPlatform.isDarwin [ "HOME" ];
```
