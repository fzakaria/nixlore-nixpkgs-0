From: "DaVinci42" <DaVinci42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtk: 1.2.1 -> 1.3.0
Date: Tue, 08 Dec 2026 02:39:56 +0000
Message-ID: <597967.rc4835199773@nixpkgs.nixlore.dev>
In-Reply-To: <597967.rc4830823977@nixpkgs.nixlore.dev>
References: <597967@nixpkgs.nixlore.dev> <597967.rc4830823977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597967#discussion_r4835199773
X-GitHub-Login: DaVinci42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rt/rtk/package.nix b/pkgs/by-name/rt/rtk/package.nix
> @@ -16,19 +17,21 @@
> [...]
>    };
>  
> -  cargoHash = "sha256-X1TkZyG/aYEhUeQmpxEG/rXi1iUCFkxSNc7iD1ZGCy8=";
> +  cargoHash = "sha256-rom7Axo1S0J8mqddO3K5qZdzlyBFKTVmkzXeZzLA1qU=";
>  
>    postPatch = ''
> +    substituteInPlace tests/exec_equivalence_test.rs \
> +      --replace-fail '#!/usr/bin/env bash' '#!${stdenv.shell}'

- For NixOS at runtime, `/usr/bin/env` works
- This is for a test in the Nix build sandbox, where `/usr/bin/env` doesn't exist. Same as patching `/usr/bin/printf`, `/bin/echo`, in `tests/run_shell_test.rs` right below.
