From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python313Packages.tkinter: fix build for python 3.10 and 3.11, enable tests
Date: Fri, 12 Sep 2025 11:40:06 +0000
Message-ID: <442184.rc2343934368@nixpkgs.nixlore.dev>
In-Reply-To: <442184.patch.69b8cd945c64@nixpkgs.nixlore.dev>
References: <442184@nixpkgs.nixlore.dev> <442184.patch.69b8cd945c64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442184#discussion_r2343934368
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tkinter/default.nix b/pkgs/development/python-modules/tkinter/default.nix
> @@ -64,24 +63,39 @@ buildPythonPackage {
> [...]
> +          ]
> +        else
> +          [
> +            "test.test_tcl"
> +            "test.test_tkinter"
> +            "test.test_ttk"
> +            "test.test_ttk_textonly"
> +          ];

```suggestion
      testModules =
        [
          "test.test_tcl"
          "test.test_ttk_textonly"
        ] ++ 
        if pythonOlder "3.12" then
          [
            "test.test_tk"
            # Related issue: https://github.com/python/cpython/issues/124378
            # "test.test_ttk_guionly"
          ]
        else
          [
            "test.test_tkinter"
            "test.test_ttk"
          ];
```
