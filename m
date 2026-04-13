From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mavproxy: Fix usage
Date: Mon, 13 Apr 2026 19:16:46 +0000
Message-ID: <509509.rc3075250936@nixpkgs.nixlore.dev>
In-Reply-To: <509509.patch.e2b7c5448a74@nixpkgs.nixlore.dev>
References: <509509@nixpkgs.nixlore.dev> <509509.patch.e2b7c5448a74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509509#discussion_r3075250936
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/robotics/mavproxy/default.nix b/pkgs/applications/science/robotics/mavproxy/default.nix
> @@ -27,21 +30,36 @@ buildPythonApplication rec {
> [...]
>  
> +  pythonImportsCheck = [ "MAVProxy" ];
> +
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  doInstallCheck = true;
> +
>    # No tests
>    doCheck = false;

This doesn't actually run `versionCheckHook` because `buildPythonPackage` sets

```nix
doInstallCheck = attrs.doCheck or true;
```

and we only have `installCheckPhase` in Python packages. I'd do something like:



```suggestion
  # No tests, but we can check the version
  nativeCheckInputs = [ versionCheckHook ];
```
