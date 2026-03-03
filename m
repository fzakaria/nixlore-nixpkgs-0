From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-annex-metadata-gui: migrate to by-name, modernize, switch to PEP517
Date: Tue, 03 Mar 2026 07:11:08 +0000
Message-ID: <495846.rc2876542135@nixpkgs.nixlore.dev>
In-Reply-To: <495846.patch.9ba2d6a74bba@nixpkgs.nixlore.dev>
References: <495846@nixpkgs.nixlore.dev> <495846.patch.9ba2d6a74bba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495846#discussion_r2876542135
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-annex-metadata-gui/package.nix b/pkgs/by-name/gi/git-annex-metadata-gui/package.nix
> @@ -1,22 +1,24 @@
> [...]
> -buildPythonApplication rec {
> +python3Packages.buildPythonApplication (finalAttrs: {
>    pname = "git-annex-metadata-gui";
>    version = "0.2.0";
> -  format = "setuptools";
> +  pyproject = true;
> +
> +  build-system = [

This should be right above `dependencies`.
