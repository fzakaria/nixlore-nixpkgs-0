From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/services: fix reload/readiness bugs and add compliance coverage
Date: Fri, 17 Jul 2026 19:09:37 +0000
Message-ID: <540857.rc3605551964@nixpkgs.nixlore.dev>
In-Reply-To: <540857.rc3605130329@nixpkgs.nixlore.dev>
References: <540857@nixpkgs.nixlore.dev> <540857.rc3605130329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540857#discussion_r3605551964
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/system-services-compliance.nix b/nixos/tests/system-services-compliance.nix
> @@ -49,6 +59,80 @@ let
> [...]
> +    };
> +
> +  systemdEval = pkgs.stdenvNoCC.mkDerivation (finalAttrs: {
> +    __structuredAttrs = true;
> +    name = "system-services-compliance-systemd-eval-report";
> +    passthru = {
> +      tests = systemdEvalTests;
> +      failures = lib.runTests finalAttrs.passthru.tests;

had to settle for `finalAttrs.finalPackage.tests` here - but thanks
