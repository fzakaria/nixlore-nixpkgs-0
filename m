From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hatch-vcs: use finalAttrs
Date: Sun, 04 Oct 2026 21:17:28 +0000
Message-ID: <569631.rc4179352981@nixpkgs.nixlore.dev>
In-Reply-To: <569631.rc4173411770@nixpkgs.nixlore.dev>
References: <569631@nixpkgs.nixlore.dev> <569631.rc4173411770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569631#discussion_r4179352981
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

Neither `finalAttrs` nor `finalPackage` offers `override`, but I don't see why that would prevent the rule applying here.  The approach without your changes provided access to `override`, complies with the rule, and has plenty of precedent elsewhere under `python-modules`.
