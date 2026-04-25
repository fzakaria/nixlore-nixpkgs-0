From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Nixos test driver: Use ty and ruff instead of mypy and pyflakes on test scripts
Date: Sat, 25 Apr 2026 13:48:29 +0000
Message-ID: <509615.rc3142018830@nixpkgs.nixlore.dev>
In-Reply-To: <509615.patch.5b78f8515484@nixpkgs.nixlore.dev>
References: <509615@nixpkgs.nixlore.dev> <509615.patch.5b78f8515484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509615#discussion_r3142018830
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing/driver.nix b/nixos/lib/testing/driver.nix
> @@ -69,43 +74,36 @@ let
> [...]
>            echo "Running type check (enable/disable: config.skipTypeCheck)"
>            echo "See https://nixos.org/manual/nixos/stable/#test-opt-skipTypeCheck"
>  
> -          mypy  --no-implicit-optional \
> -                --pretty \
> -                --no-color-output \
> -                testScriptWithTypes
> +          ty check --error-on-warning testScriptWithTypes

The one thing I'm uneasy with is that we can't gracefully deprecate APIs anymore via `@deprecate` since this now makes all test-scripts fail hard (see e.g. `copy_from_vm`). This makes out-of-tree tests immediately fail instead of just giving a warning as a first step.

Can we make deprecations warn-only here?
What's your stance on this?
