From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Autorecon: init at 0-unstable-2025-11-16
Date: Thu, 30 Jul 2026 10:55:26 +0000
Message-ID: <525356.rc3682104446@nixpkgs.nixlore.dev>
In-Reply-To: <525356.rc3679694531@nixpkgs.nixlore.dev>
References: <525356@nixpkgs.nixlore.dev> <525356.rc3679694531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525356#discussion_r3682104446
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/autorecon/package.nix b/pkgs/by-name/au/autorecon/package.nix
> @@ -0,0 +1,96 @@
> [...]
> +# oracle-scanner
> +# redis-tools
> +# smbclient smbclient-ng?
> +# snmpwalk
> +# svwar
> +# tnscmd10g
> +
> +python3Packages.buildPythonPackage (finalAttrs: {

That one is for libraries. I'm no expert on this package, so I can't say for sure if it's application only or if it is a library (or both). There are some relevant docs here:

https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#buildpythonpackage-function-buildpythonpackage-function

https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#buildpythonapplication-function-buildpythonapplication-function

Assuming this is only a application, leaving this in `pkgs/by-name` and using `buildPythonApplication` is all good
