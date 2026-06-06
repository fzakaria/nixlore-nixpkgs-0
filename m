From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tilelang: init at 0.1.10
Date: Sat, 06 Jun 2026 10:08:07 +0000
Message-ID: <528303.rc3367122199@nixpkgs.nixlore.dev>
In-Reply-To: <528303.patch.a539b20570be@nixpkgs.nixlore.dev>
References: <528303@nixpkgs.nixlore.dev> <528303.patch.a539b20570be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528303#discussion_r3367122199
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tilelang/default.nix b/pkgs/development/python-modules/tilelang/default.nix
> @@ -0,0 +1,159 @@
> [...]
> +    psutil
> +    torch
> +    tqdm
> +    typing-extensions
> +    z3-solver
> +  ]
> +  ++ z3-solver.requiredPythonModules
> +  ++ lib.optional (pythonOlder "3.14") torch-c-dlpack-ext;

```suggestion
  ++ lib.optionals (pythonOlder "3.14") [
    torch-c-dlpack-ext
  ];
```
Always prefer using `optionals`, it makes smaller git diffs when adding elements.
