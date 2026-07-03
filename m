From: "Holiu618" <Holiu618@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.swi-tools: init at 1.6
Date: Fri, 03 Jul 2026 11:49:20 +0000
Message-ID: <537727.rc3519644024@nixpkgs.nixlore.dev>
In-Reply-To: <537727.patch.3e4bef3e25d8@nixpkgs.nixlore.dev>
References: <537727@nixpkgs.nixlore.dev> <537727.patch.3e4bef3e25d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537727#discussion_r3519644024
X-GitHub-Login: Holiu618
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/swi-tools/default.nix b/pkgs/development/python-modules/swi-tools/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +    typer
> +    zip
> +  ];
> +
> +  # verify.py uses importlib.resources.files(__name__) but __name__ is
> +  # "switools.verify" (a module, not a package).  The cert lives in the
> +  # "switools" package directory, so we need to reference that instead.
> +  postPatch = ''

Python 3.14 build failure is due to `importlib.resources` now appears needing an import
Bulit this successfully on x86_64-linux

```suggestion
  postPatch = ''
    substituteInPlace src/switools/verify.py \
      --replace-fail 'import importlib' 'import importlib, importlib.resources' \
      --replace-fail 'importlib.resources.files(__name__)' 'importlib.resources.files("switools")'
  '';
```
