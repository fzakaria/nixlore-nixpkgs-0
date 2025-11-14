From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chipsec: 1.10.6 -> 1.13.17
Date: Fri, 14 Nov 2025 10:40:56 +0000
Message-ID: <454660.rc2527007317@nixpkgs.nixlore.dev>
In-Reply-To: <454660.patch.7b85e46e822b@nixpkgs.nixlore.dev>
References: <454660@nixpkgs.nixlore.dev> <454660.patch.7b85e46e822b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454660#discussion_r2527007317
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/chipsec/default.nix b/pkgs/tools/security/chipsec/default.nix
> @@ -43,36 +35,28 @@ python3.pkgs.buildPythonApplication rec {
>    ]
>    ++ lib.optionals withDriver kernel.moduleBuildDependencies;
>  
> -  nativeCheckInputs = with python3.pkgs; [
> -    distro
> -    pytestCheckHook
> +  propagatedBuildInputs = with python3.pkgs; [

See [docs](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#buildpythonpackage-parameters-buildpythonpackage-parameters).

```suggestion
  dependencies = with python3.pkgs; [
```
