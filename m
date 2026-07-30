From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.{qscintilla,pyqt6-qscintilla}: update attribute name and pname to match python metadata
Date: Thu, 30 Jul 2026 13:54:08 +0000
Message-ID: <544955.rc3683251735@nixpkgs.nixlore.dev>
In-Reply-To: <544955.rc3640596492@nixpkgs.nixlore.dev>
References: <544955@nixpkgs.nixlore.dev> <544955.rc3640596492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544955#discussion_r3683251735
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qscintilla/default.nix b/pkgs/development/python-modules/qscintilla/default.nix
> @@ -21,7 +21,9 @@ let
>      ;
>  in
>  pythonPackages.buildPythonPackage {
> -  pname = "qscintilla-qt${qtVersion}";
> +  # Matches the `name` declared in Python/pyproject-qt${qtVersion}.toml upstream,
> +  # which is inconsistent between Qt5 ("QScintilla") and Qt6 ("PyQt6-QScintilla").
> +  pname = if qtVersion == "5" then "qscintilla" else "pyqt${qtVersion}-qscintilla";

@SuperSandro2000 what do you mean?
