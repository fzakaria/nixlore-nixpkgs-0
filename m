From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mvoice: init at 0-unstable-2025-09-19
Date: Mon, 01 Dec 2025 11:21:31 +0000
Message-ID: <466777.rc2576677979@nixpkgs.nixlore.dev>
In-Reply-To: <466777.patch.5c5876f84e0c@nixpkgs.nixlore.dev>
References: <466777@nixpkgs.nixlore.dev> <466777.patch.5c5876f84e0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466777#discussion_r2576677979
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mv/mvoice/package.nix b/pkgs/by-name/mv/mvoice/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +      ];
> +    })
> +  ];
> +
> +  preInstall = ''
> +    # fix hardcoded paths in Makefile
> +    substituteInPlace Makefile --replace "/bin/cp" "cp"
> +    substituteInPlace Makefile --replace "/bin/rm" "rm"

Nit:
```suggestion
    substituteInPlace Makefile \
      --replace "/bin/cp" "cp" \
       --replace "/bin/rm" "rm"
```

But also, is the `rm` fix even needed? To me it looks like this is only for *uninstall*, which is not invoked.
