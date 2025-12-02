From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] checkBinaryArchHook: init
Date: Tue, 02 Dec 2025 16:25:11 +0000
Message-ID: <467183.rc2581944017@nixpkgs.nixlore.dev>
In-Reply-To: <467183.patch.19a9f7dd2d03@nixpkgs.nixlore.dev>
References: <467183@nixpkgs.nixlore.dev> <467183.patch.19a9f7dd2d03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467183#discussion_r2581944017
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/check-binary-arch.py b/pkgs/build-support/setup-hooks/check-binary-arch.py
> @@ -0,0 +1,271 @@
> [...]
> +        type=Path,
> +        help="Directories or files to check",
> +    )
> +    parser.add_argument(
> +        "--jobs",
> +        type=int,
> +        default=os.cpu_count() or 4,
> +        help="Number of parallel jobs (default: number of CPUs)",

Maybe default to `$NIX_BUILD_CORES` instead of the machine's core count (and if not `enableParallelBuilding` / `enableParallelChecking`, only use 1)?
