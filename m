From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pysim: use unversioned cmd2
Date: Sun, 15 Nov 2026 23:31:58 +0000
Message-ID: <588340.rc4580745962@nixpkgs.nixlore.dev>
In-Reply-To: <588340.rc4577901157@nixpkgs.nixlore.dev>
References: <588340@nixpkgs.nixlore.dev> <588340.rc4577901157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588340#discussion_r4580745962
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysim/default.nix b/pkgs/development/python-modules/pysim/default.nix
> @@ -78,6 +78,7 @@ buildPythonPackage {
>    ];
>  
>    meta = {
> +    broken = lib.versionAtLeast cmd2.version "4";

I used `meta.problems` instead:
```
$ nix-build -A python3.pkgs.pysim                                                                                 
       error: Refusing to evaluate package 'python3.14-pysim-1.0-unstable-2026-10-09' in /home/rschuetz/devel/nixpkgs/pkgs/development/python-modules/pysim/default.nix:81 because it has problems:
       - broken: pySim currently requires cmd2 >= 2.6.2, < 4, see: https://gitea.osmocom.org/sim-card/pysim/src/commit/9aa8934da2415b161eb9726adad2ba7b4f35d1a7/setup.py#L24
       Tracking issue for updating to cmd2 version 4: https://osmocom.org/issues/7118


       See also https://nixos.org/manual/nixpkgs/unstable#sec-problems
       To allow evaluation regardless, use:
       - Nixpkgs import: import nixpkgs { config = <below code>; }
       - NixOS: nixpkgs.config = <below code>;
       - nix-* commands: Put below code in ~/.config/nixpkgs/config.nix

         {
           problems.handlers = {
             pysim.broken = "warn"; # or "ignore"
           };
         }
