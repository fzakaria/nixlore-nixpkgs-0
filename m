From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mvoice: init at 0-unstable-2025-09-19
Date: Mon, 01 Dec 2025 13:45:37 +0000
Message-ID: <466777.rc2577139049@nixpkgs.nixlore.dev>
In-Reply-To: <466777.rc2576677979@nixpkgs.nixlore.dev>
References: <466777@nixpkgs.nixlore.dev> <466777.rc2576677979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466777#discussion_r2577139049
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

the point of `--replace-fail` is to *fail early*. If something is not replaced, then it may take all the time to install test phase until the build fails. But sometimes, the build might succeed but things are broken at runtime. Ensuring a build failure as early as possible using `--replace-fail` ensures no outdated replacements are left around, which is better for stability when someone else updates the package later without explicitly checking each replacement. `--replace-warn` doesn't fail, and thus is only meaningfully better in select cases. E.g. when touching something that'd cause build failures if not replaced correctly (like here), or replacements that are not critical (e.g. in test files that don't make it into package output).
While `--replace-warn` isn't strictly wrong here, you should almost always prefer `--replace-fail` unless you have good reasons otherwise.
