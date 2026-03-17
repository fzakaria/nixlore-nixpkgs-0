From: "mana-byte" <mana-byte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python-ly: add yiyu as maintainer, cleanup
Date: Tue, 17 Mar 2026 20:20:25 +0000
Message-ID: <498736.rc2949358217@nixpkgs.nixlore.dev>
In-Reply-To: <498736.patch.90e4e9a25bea@nixpkgs.nixlore.dev>
References: <498736@nixpkgs.nixlore.dev> <498736.patch.90e4e9a25bea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498736#discussion_r2949358217
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-ly/default.nix b/pkgs/development/python-modules/python-ly/default.nix
> @@ -29,11 +30,25 @@ buildPythonPackage rec {
> [...]
>    ];
>  
> +  doInstallCheck = true;
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +
>    meta = {
> -    changelog = "https://github.com/frescobaldi/python-ly/releases/tag/${src.tag}";
> +    changelog = "https://github.com/frescobaldi/python-ly/blob/${src.tag}/CHANGELOG.md";

```suggestion
    changelog = "https://github.com/frescobaldi/python-ly/blob/${finalAttrs.src.tag}/CHANGELOG.md";
```
