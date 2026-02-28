From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.devpi-{server,ldap,common,client}: fixes
Date: Sat, 28 Feb 2026 01:13:34 +0000
Message-ID: <494912.rc2866821429@nixpkgs.nixlore.dev>
In-Reply-To: <494912.rc2866817294@nixpkgs.nixlore.dev>
References: <494912@nixpkgs.nixlore.dev> <494912.rc2866817294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494912#discussion_r2866821429
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/devpi-ldap/default.nix b/pkgs/development/python-modules/devpi-ldap/default.nix
> @@ -20,37 +22,40 @@ buildPythonPackage (finalAttrs: {
>    version = "2.1.1-unstable-2026-01-22";
>    pyproject = true;
> 
> -  # build-system broken for 3.14, package incompatible <3.13
> -  disabled = pythonOlder "3.13" || pythonAtLeast "3.14";

Yes. 3.11 fails with dependencies that no longer work on that version, 3.12 works fine.
