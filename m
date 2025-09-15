From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python313Packages.tkinter: fix build for python 3.10 and 3.11, enable tests
Date: Mon, 15 Sep 2025 15:56:42 +0000
Message-ID: <442184.rc2349453631@nixpkgs.nixlore.dev>
In-Reply-To: <442184.rc2349414402@nixpkgs.nixlore.dev>
References: <442184@nixpkgs.nixlore.dev> <442184.rc2349414402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442184#discussion_r2349453631
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tkinter/pyproject.toml b/pkgs/development/python-modules/tkinter/pyproject.toml
> @@ -11,6 +11,5 @@ requires-python = ">=@python_version@"
>  [tool.setuptools]
>  packages = ["tkinter"]
>  ext-modules = [
> -  { name = "_tkinter", sources = ["_tkinter.c"], libraries = ["tcl9.0", "tcl9tk9.0"], include-dirs = ["@python_internal_dir@/"] }
> +  { name = "_tkinter", sources = ["_tkinter.c"], libraries = ["tcl8.6", "tk8.6"], include-dirs = ["@python_internal_dir@/"] }

It probably makes sense just to track the version Python is using here, so we’d need to change this package in that case anyway?
