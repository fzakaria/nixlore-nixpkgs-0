From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pyca: run tests, minor fixups
Date: Sat, 18 Jul 2026 00:19:14 +0000
Message-ID: <543086.rc3607084544@nixpkgs.nixlore.dev>
In-Reply-To: <543086.patch.2a4c204e2e36@nixpkgs.nixlore.dev>
References: <543086@nixpkgs.nixlore.dev> <543086.patch.2a4c204e2e36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543086#discussion_r3607084544
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/pyca/package.nix b/pkgs/by-name/py/pyca/package.nix
> @@ -40,21 +41,25 @@ let
> [...]
> +
> +      runHook postInstall
>      '';
>    };
>  
>  in
> -python3.pkgs.buildPythonApplication rec {
> +python3.pkgs.buildPythonApplication (finalAttrs: {

```suggestion
python3Packages.buildPythonApplication (finalAttrs: {
```
iirc `python3.pkgs` has splicing issues?
