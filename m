From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mpm: init at 2026.3
Date: Wed, 08 Apr 2026 05:47:10 +0000
Message-ID: <506150.rc3049412206@nixpkgs.nixlore.dev>
In-Reply-To: <506150.patch.076d153c6d17@nixpkgs.nixlore.dev>
References: <506150@nixpkgs.nixlore.dev> <506150.patch.076d153c6d17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506150#discussion_r3049412206
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mp/mpm/package.nix b/pkgs/by-name/mp/mpm/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +      }
> +    else
> +      deriv;
> +in
> +finalPackage.overrideAttrs {
> +  doInstallCheck = true;
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +}

```suggestion
  });
in
(
  if stdenvNoCC.hostPlatform.isLinux && build_as_for_nixos then
    buildFHSEnv {
      inherit (deriv) pname version meta;
      targetPkgs = pkgs: [
        pam
        zlib
      ];
      runScript = lib.getExe deriv;
    }
  else
    deriv
).overrideAttrs
  {
    doInstallCheck = true;
    nativeInstallCheckInputs = [ versionCheckHook ];
  }
```
