From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hatch-vcs: use finalAttrs
Date: Sat, 03 Oct 2026 13:45:50 +0000
Message-ID: <569631.rc4173411770@nixpkgs.nixlore.dev>
In-Reply-To: <569631.patch.8e47db2f938b@nixpkgs.nixlore.dev>
References: <569631@nixpkgs.nixlore.dev> <569631.patch.8e47db2f938b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569631#discussion_r4173411770
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hatch-vcs/default.nix b/pkgs/development/python-modules/hatch-vcs/default.nix
> @@ -43,13 +42,13 @@ buildPythonPackage rec {
>  
>    pythonImportsCheck = [ "hatch_vcs" ];
>  
> -  passthru.tests.withChecks = hatch-vcs.override { doCheck = true; };
> +  passthru.tests.withChecks = finalAttrs.finalPackage.overrideAttrs { doInstallCheck = true; };

Per https://github.com/NixOS/nixpkgs/tree/master/pkgs#overrideattrs-and-overridepythonattrs we shouldn't be introducing new uses of `overrideAttrs`.
