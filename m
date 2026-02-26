From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guake: fix build with newer python version
Date: Thu, 26 Feb 2026 19:48:34 +0000
Message-ID: <493932.rc2860989588@nixpkgs.nixlore.dev>
In-Reply-To: <493932.rc2855268306@nixpkgs.nixlore.dev>
References: <493932@nixpkgs.nixlore.dev> <493932.rc2855268306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493932#discussion_r2860989588
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gu/guake/package.nix b/pkgs/by-name/gu/guake/package.nix
> @@ -66,18 +66,19 @@ python311Packages.buildPythonApplication (finalAttrs: {
> [...]
> -  propagatedBuildInputs = with python311Packages; [
> +  propagatedBuildInputs = with python313Packages; [
>      dbus-python
>      pycairo
>      pygobject3
>      setuptools-scm
>      pyyaml
> +    distutils

> Added -- out of curiousity, what is `build-system`? Seems like something unique to `buildPythonApplication`?

Yes, it's uniqe to `buildPythonApplication`. Docs: https://github.com/NixOS/nixpkgs/blob/61ca32080b574911d3b87c92053b08a379c2d77d/doc/languages-frameworks/python.section.md?plain=1#L216
