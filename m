From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.devpi-{server,ldap,common,client}: fixes
Date: Sat, 28 Feb 2026 01:32:32 +0000
Message-ID: <494912.rc2866845372@nixpkgs.nixlore.dev>
In-Reply-To: <494912.rc2866817294@nixpkgs.nixlore.dev>
References: <494912@nixpkgs.nixlore.dev> <494912.rc2866817294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494912#discussion_r2866845372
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

We don't support python 3.11 anymore. (Current python - 2 releases). I expect you'll see a group of PRs come through that remove `disabled = pythonOlder 3.11` in the next month or two.
