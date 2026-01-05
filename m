From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: move python packages qbisi maintain to finalAttrs
Date: Mon, 05 Jan 2026 10:44:42 +0000
Message-ID: <477064.rc2661062378@nixpkgs.nixlore.dev>
In-Reply-To: <477064.patch.dd9517ef2d4b@nixpkgs.nixlore.dev>
References: <477064@nixpkgs.nixlore.dev> <477064.patch.dd9517ef2d4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477064#discussion_r2661062378
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymbolic/default.nix b/pkgs/development/python-modules/pymbolic/default.nix
> @@ -44,15 +44,15 @@ buildPythonPackage rec {
>      numpy = [ numpy ];
>    };
>  
> -  nativeCheckInputs = [ pytestCheckHook ] ++ lib.concatAttrValues optional-dependencies;
> +  nativeCheckInputs = [ pytestCheckHook ] ++ lib.concatAttrValues finalAttrs.optional-dependencies;

```suggestion
  nativeCheckInputs = [ pytestCheckHook ] ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
```
