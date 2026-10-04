From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hatch-vcs: use finalAttrs
Date: Sun, 04 Oct 2026 19:27:08 +0000
Message-ID: <569631.rc4178989165@nixpkgs.nixlore.dev>
In-Reply-To: <569631.rc4173411770@nixpkgs.nixlore.dev>
References: <569631@nixpkgs.nixlore.dev> <569631.rc4173411770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569631#discussion_r4178989165
X-GitHub-Login: SuperSandro2000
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

Neither finalAttrs, nor finalPackage offer override, so this is not possible here, hence I do not think that rule can apply here.
