From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resetti: init at 0.7.0
Date: Sat, 21 Feb 2026 22:01:06 +0000
Message-ID: <453390.rc2836714288@nixpkgs.nixlore.dev>
In-Reply-To: <453390.patch.4adac0cb06ce@nixpkgs.nixlore.dev>
References: <453390@nixpkgs.nixlore.dev> <453390.patch.4adac0cb06ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453390#discussion_r2836714288
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/resetti/package.nix b/pkgs/by-name/re/resetti/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-H4LkXTjXCuOUB9x24lEc4ofCKkAn1Eac2zMPIAgxkSE=";
> +  };
> +
> +  vendorHash = "sha256-lhcCN5r1TSB95Y0pEoKAvftR0DMxtII3g+YOKT8I1qk=";
> +
> +  ldflags = [ "-s" ];
> +

For packages without tests [it is recommended](https://nixos.org/manual/nixpkgs/unstable/#ssec-check-phase) to have at least a version check:

```suggestion
  doInstallCheck = true;
  nativeInstallCheckInputs = [
    versionCheckHook
    writableTmpDirAsHomeHook
  ];
  versionCheckKeepEnvironment = [ "HOME" ];
  preVersionCheck = ''
    mkdir -p $HOME/.local/share/
  '';
  versionCheckProgramArg = "version";
```
