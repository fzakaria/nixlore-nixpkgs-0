From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sqlobject: remove paste from dependencies
Date: Sun, 05 Jul 2026 13:06:37 +0000
Message-ID: <538451.rc3524945083@nixpkgs.nixlore.dev>
In-Reply-To: <538451.rc3524039594@nixpkgs.nixlore.dev>
References: <538451@nixpkgs.nixlore.dev> <538451.rc3524039594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538451#discussion_r3524945083
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/paste/default.nix b/pkgs/development/python-modules/paste/default.nix
> @@ -45,6 +45,7 @@ buildPythonPackage rec {
>    pythonNamespaces = [ "paste" ];
>  
>    meta = {
> +    broken = lib.versionAtLeast setuptools.version "82"; # https://github.com/pasteorg/paste/pull/105

I don't think we need that even 

```
 ➜ rg setuptools
tox.ini
7:    setuptools

setup.py
12:from setuptools import setup, find_packages
58:        'setuptools',  # pkg_resources

docs/developer-features.txt
54:  serve using the Setuptools ``pkg_resources`` resource API.

docs/news.txt
99:* Update setup.py to work with setuptools 50.1.0+
```
