From: "nadja-y" <nadja-y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildLakePackage, leanPackages: init
Date: Tue, 24 Mar 2026 10:07:22 +0000
Message-ID: <497946.rc2980414577@nixpkgs.nixlore.dev>
In-Reply-To: <497946.rc2978034245@nixpkgs.nixlore.dev>
References: <497946@nixpkgs.nixlore.dev> <497946.rc2978034245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497946#discussion_r2980414577
X-GitHub-Login: nadja-y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/lake/default.nix b/pkgs/build-support/lake/default.nix
> @@ -0,0 +1,326 @@
> [...]
> +        args.buildPhase or ''
> +          runHook preBuild
> +
> +          local targets="${lib.concatStringsSep " " buildTargets}"
> +          echo "buildLakePackage: building ''${targets:-default targets}"
> +
> +          lake build --no-ansi $targets
> +

String-level interrogation of a structured format is fragile across configuration variants (`lakefile.lean` exists); error suppression as an epistemic stance (`|| true`) is incompatible with `set -e` build phases. Addressed in the [thread](https://github.com/NixOS/nixpkgs/pull/497946#issuecomment-4114746178).
