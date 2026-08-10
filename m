From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] tcl*: enable strictDeps and structuredAttrs, modernize
Date: Mon, 10 Aug 2026 14:00:36 +0000
Message-ID: <551143.rc3750176998@nixpkgs.nixlore.dev>
In-Reply-To: <551143.patch.8f39f938d630@nixpkgs.nixlore.dev>
References: <551143@nixpkgs.nixlore.dev> <551143.patch.8f39f938d630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551143#discussion_r3750176998
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/tcl/generic.nix b/pkgs/development/interpreters/tcl/generic.nix
> @@ -131,41 +135,46 @@ let
> [...]
> +              inherit (finalAttrs.meta) maintainers platforms;
> +              license = lib.licenses.mit;
> +            };
> +          } ./tcl-requires-check-hook.sh
> +        ) { };
> +        # verify that Tcl's clock library can access tzdata
> +        tests.tzdata = runCommand "${finalAttrs.pname}-test-tzdata" { } ''
> +          ${baseInterp}/bin/tclsh <(echo "set t [clock scan {2004-10-30 05:00:00} \

This should probably be guarded to only run when hostSystem == buildSystem. It also probably should have the executable value appended from `stdenv.hostSystem.extensions`.
