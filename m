From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qiling: 1.4.6 -> 1.4.7
Date: Mon, 06 Apr 2026 13:01:20 +0000
Message-ID: <506904.rc3039559551@nixpkgs.nixlore.dev>
In-Reply-To: <506904.patch.a8299ca0ec84@nixpkgs.nixlore.dev>
References: <506904@nixpkgs.nixlore.dev> <506904.patch.a8299ca0ec84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506904#discussion_r3039559551
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qiling/default.nix b/pkgs/development/python-modules/qiling/default.nix
> @@ -41,18 +45,20 @@ buildPythonPackage rec {
> [...]
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace-fail 'capstone = "^4"' 'capstone = "^5"' \
> +      --replace-fail 'unicorn = "2.1.3"' 'unicorn = ">=2.1.3"'
> +  '';
>  
> -  pythonImportsCheck = [ "qiling" ];
> +  doCheck = true;

For the tests it might be needed to add a hook.

```
  nativeCheckInputs = [  unittestCheckHook ];
```
