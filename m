From: "DOCtorActoAntohich" <DOCtorActoAntohich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] puddletag: `aarch64-darwin` support
Date: Tue, 14 Apr 2026 20:15:01 +0000
Message-ID: <509690.rc3082127957@nixpkgs.nixlore.dev>
In-Reply-To: <509690.rc3076058372@nixpkgs.nixlore.dev>
References: <509690@nixpkgs.nixlore.dev> <509690.rc3076058372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509690#discussion_r3082127957
X-GitHub-Login: DOCtorActoAntohich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pu/puddletag/package.nix b/pkgs/by-name/pu/puddletag/package.nix
> @@ -33,10 +33,14 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
> [...]
> -  ];
> +  buildInputs =
> +    with qt;
> +    [
> +      qtbase
> +    ]
> +    ++ lib.optionals stdenv.isLinux [
> +      qtwayland

from what i see, the current release `2.5.0` [requires pyqt5](https://github.com/puddletag/puddletag/blob/9b757e700bdde6880e8dba2d91648e667326f364/requirements.txt#L27)

if i just shamelessly replace qt5 packages with qt6, on `aarch64-darwin`, the build doesn't fail, but i get the following error on startup

```txt
Error: The PyQt5 module wasn't found. Please check that it's installed properly. Download it from your distro's repository (python3-pyqt5 usually) or directly from http://www.riverbankcomputing.co.uk/software/pyqt/intro
```

as seen on [puddletag's latest master commit as of now](https://github.com/puddletag/puddletag/blob/da6fd539acd8871429605332dadab7f4a90c8e96/requirements.txt#L27), they switched to qt6, but haven't released it yet
