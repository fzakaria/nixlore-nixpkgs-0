From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pycayennelpp: init at 2.4.0
Date: Sat, 06 Sep 2025 17:37:33 +0000
Message-ID: <432342.rc2328015697@nixpkgs.nixlore.dev>
In-Reply-To: <432342.rc2296288582@nixpkgs.nixlore.dev>
References: <432342@nixpkgs.nixlore.dev> <432342.rc2296288582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432342#discussion_r2328015697
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pycayennelpp/default.nix b/pkgs/development/python-modules/pycayennelpp/default.nix
> @@ -0,0 +1,35 @@
> +{
> +  lib,
> +  python3Packages,

CI can not catch all evaluation errors, especially not manual throws or asserts. These are essentially ignored *on purpose* in the outpaths step, because there are a lot of other cases where these have been chosen as the way to "disable" some attributes. That's for example the case for everything that requires acceptance of a custom license or for disabled packages in the python or ocaml package sets etc. - when the package is not supported on the specific version of the interpreter/compiler, then it will throw.

I have worked on fixing this in #426629, but only for the attrpath generation step. The outpath step requires more changes. I have a local branch to fix that for x86_64-linux, but have not looked into other systems, yet.

So CI not failing is well understood here.

But:

> Makes sense that numinit and Haylin didn’t run into any issue because aliases are enabled by default

This is not, imho. Clearly the build worked for numinit in `nixpkgs-review` - but it should have failed at this time with an eval error already. That's what confusing for me.
