From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] manim-slides: 5.5.1 -> 5.5.2
Date: Sun, 07 Sep 2025 21:58:38 +0000
Message-ID: <440983.rc2328862494@nixpkgs.nixlore.dev>
In-Reply-To: <440983.rc2328749169@nixpkgs.nixlore.dev>
References: <440983@nixpkgs.nixlore.dev> <440983.rc2328749169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440983#discussion_r2328862494
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/manim-slides/default.nix b/pkgs/development/python-modules/manim-slides/default.nix
> @@ -72,26 +79,49 @@ buildPythonPackage rec {
> [...]
> +      manim
> +    ];
> +    manimgl = [
> +      manimgl
> +      setuptools
> +    ];
> +    pyqt6 = [
> +      # TODO(@bpeetz): Using `pyside6` instead also works (and does not require a

Should just need qtmultimedia not full

I think overriding like this is frowned upon within the python package set and it would be safer to extend the default set of dependencies in pyqt6 to include qtmultimedia than to enable it conditionally.
