From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diffoscope: skip failing elf-related test
Date: Fri, 06 Nov 2026 13:35:59 +0000
Message-ID: <583783.rc4492967918@nixpkgs.nixlore.dev>
In-Reply-To: <583783.patch.e346d25ad5bd@nixpkgs.nixlore.dev>
References: <583783@nixpkgs.nixlore.dev> <583783.patch.e346d25ad5bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583783#discussion_r4492967918
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/diffoscope/package.nix b/pkgs/by-name/di/diffoscope/package.nix
> @@ -320,7 +320,10 @@ python.pkgs.buildPythonApplication rec {
>      "test_libmix_differences"
>    ];
>  
> -  disabledTestPaths = lib.optionals stdenv.hostPlatform.isDarwin [
> +  disabledTestPaths = [
> +    "tests/comparators/test_elf.py::test_lib_differences"

```suggestion
    # slight difference how files are listed
    "tests/comparators/test_elf.py::test_lib_differences"
```
