From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] oci-cli: 3.74.0 -> 3.76.0; Minor improvements
Date: Wed, 01 Apr 2026 21:01:06 +0000
Message-ID: <500664.rc3024636503@nixpkgs.nixlore.dev>
In-Reply-To: <500664.patch.8bd3f73b331b@nixpkgs.nixlore.dev>
References: <500664@nixpkgs.nixlore.dev> <500664.patch.8bd3f73b331b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500664#discussion_r3024636503
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oc/oci-cli/package.nix b/pkgs/by-name/oc/oci-cli/package.nix
> @@ -100,6 +101,9 @@ py.pkgs.buildPythonApplication rec {
>      "oci_cli"
>    ];
>  
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  doInstallCheck = true;

I think `doInstallCheck` is true by default for python packages? No need to set it explicitly.

```
doc/hooks/versionCheckHook.section.md
19:  doInstallCheck = true;
25:Note that for [`buildPythonPackage`](#buildpythonpackage-function) and [`buildPythonApplication`](#buildpythonapplication-function), `doInstallCheck` is enabled by default.
```
