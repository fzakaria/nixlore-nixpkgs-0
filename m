From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.essentials: fix build
Date: Sat, 30 Aug 2025 01:55:57 +0000
Message-ID: <438472.rc2311734652@nixpkgs.nixlore.dev>
In-Reply-To: <438472.patch.b474b7cb3e24@nixpkgs.nixlore.dev>
References: <438472@nixpkgs.nixlore.dev> <438472.patch.b474b7cb3e24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438472#discussion_r2311734652
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/essentials/default.nix b/pkgs/development/python-modules/essentials/default.nix
> @@ -18,9 +20,13 @@ buildPythonPackage rec {
>      hash = "sha256-wOZ0y6sAPEy2MgcwmM9SjnULe6oWlVuNeC7Zl070CK4=";
>    };
>  
> -  nativeBuildInputs = [ setuptools ];
> +  build-system = [ hatchling ];
>  
>    nativeCheckInputs = [ pytestCheckHook ];
> +  checkInputs = [

```suggestion
  nativeCheckInputs = [
    pytestCheckHook
```
