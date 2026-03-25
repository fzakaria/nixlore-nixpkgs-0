From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] krita: 5.2.14 -> 6.0.0, switch to Qt6
Date: Wed, 25 Mar 2026 04:20:51 +0000
Message-ID: <487214.rc2985640876@nixpkgs.nixlore.dev>
In-Reply-To: <487214.patch.96275e218802@nixpkgs.nixlore.dev>
References: <487214@nixpkgs.nixlore.dev> <487214.patch.96275e218802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487214#discussion_r2985640876
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kr/krita-unwrapped/package.nix b/pkgs/by-name/kr/krita-unwrapped/package.nix
> @@ -143,8 +130,11 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    cmakeFlags = [
> -    "-DPYQT5_SIP_DIR=${python3Packages.pyqt5}/${python3Packages.python.sitePackages}/PyQt5/bindings"
> -    "-DPYQT_SIP_DIR_OVERRIDE=${python3Packages.pyqt5}/${python3Packages.python.sitePackages}/PyQt5/bindings"
> +    "-DBUILD_WITH_QT6=ON"
> +    "-DALLOW_UNSTABLE=QT6"
> +    "-DENABLE_UPDATERS=OFF"
> +    "-DPYQT6_SIP_DIR=${python3Packages.pyqt6}/${python3Packages.python.sitePackages}/PyQt6/bindings"
> +    "-DPYQT_SIP_DIR_OVERRIDE=${python3Packages.pyqt6}/${python3Packages.python.sitePackages}/PyQt6/bindings"

IIRC we can drop `PYQT6_SIP_DIR` and `PYQT_SIP_DIR_OVERRIDE`. Probably want to try rebuild krita without them and confirm if builtin python scripts (e.g. ten brushes), plugins, etc still works
