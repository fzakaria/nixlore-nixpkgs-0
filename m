From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.unicodecsv: modernize and migrate to pyproject
Date: Sun, 24 May 2026 12:10:19 +0000
Message-ID: <522859.rc3294421224@nixpkgs.nixlore.dev>
In-Reply-To: <522859.rc3288601033@nixpkgs.nixlore.dev>
References: <522859@nixpkgs.nixlore.dev> <522859.rc3288601033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522859#discussion_r3294421224
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/unicodecsv/default.nix b/pkgs/development/python-modules/unicodecsv/default.nix
> @@ -2,18 +2,21 @@
> [...]
>    buildPythonPackage,
>    fetchPypi,
> +  setuptools,
>  }:
>  
> -buildPythonPackage rec {
> +buildPythonPackage (finalAttrs: {
>    version = "0.14.1";

Maybe we should use the repo as upstream, if it is reliable in their releases :thinking:
`fetchFromGitHub` is preferred over `fetchPypi`
