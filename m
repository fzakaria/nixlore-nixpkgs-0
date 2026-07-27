From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libcap_ng: support building python bindings
Date: Mon, 27 Jul 2026 14:18:22 +0000
Message-ID: <546283.rc3658036112@nixpkgs.nixlore.dev>
In-Reply-To: <546283.patch.6432c4c6cc16@nixpkgs.nixlore.dev>
References: <546283@nixpkgs.nixlore.dev> <546283.patch.6432c4c6cc16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546283#discussion_r3658036112
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -9210,6 +9210,19 @@ self: super: with self; {
> [...]
> +      python,
> +      pythonImportsCheckHook,
> +    }@python3Packages:
> +    toPythonModule (
> +      pkgs.libcap_ng.override {
> +        withPython = true;
> +        inherit python3Packages;
> +      }

```suggestion
    }:
    toPythonModule (
      pkgs.libcap_ng.override {
        withPython = true;
        python3Packages = pythonPackages;
      }
```
Normally I would suggest something like this.
