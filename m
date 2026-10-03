From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torch-bin: derive cuda-bindings from cudaPackages
Date: Sat, 03 Oct 2026 21:16:07 +0000
Message-ID: <564686.rc4174893017@nixpkgs.nixlore.dev>
In-Reply-To: <564686.patch.099118770e67@nixpkgs.nixlore.dev>
References: <564686@nixpkgs.nixlore.dev> <564686.patch.099118770e67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564686#discussion_r4174893017
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/bin/default.nix b/pkgs/development/python-modules/torch/bin/default.nix
> @@ -181,11 +187,12 @@ buildPythonPackage {
>        junjihashimoto
>      ];
>      # cuda-bindings<14,>=13.0.3 not satisfied by version 12.9.7
> -    problems = lib.optionalAttrs (lib.versionOlder cuda-bindings.version "13.0.3") {
> +    problems = lib.optionalAttrs (lib.versionOlder cudaBindings.version "13.0.3") {

```suggestion
    problems = lib.optionalAttrs (lib.versionOlder cuda-bindings'.version "13.0.3") {
```
