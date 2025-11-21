From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyrefly: 0.34.0 -> 0.43.1
Date: Fri, 21 Nov 2025 21:08:43 +0000
Message-ID: <458544.rc2550963799@nixpkgs.nixlore.dev>
In-Reply-To: <458544.patch.733d193c29cc@nixpkgs.nixlore.dev>
References: <458544@nixpkgs.nixlore.dev> <458544.patch.733d193c29cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458544#discussion_r2550963799
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/pyrefly/package.nix b/pkgs/by-name/py/pyrefly/package.nix
> @@ -8,23 +8,33 @@
> [...]
>    nativeInstallCheckInputs = [ versionCheckHook ];
>    doInstallCheck = true;
>  
> +  # redirect tests writing to /tmp
> +  preCheck = ''
> +    export TMPDIR=$(mktemp -d)
> +  '';
> +

```suggestion
```
Suggestion: add `writableTmpDirAsHomeHook` to `nativeCheckInputs` instead.
