From: "dark-siders" <dark-siders@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] portprotonqt: init at 1.5.0
Date: Fri, 30 Oct 2026 17:35:40 +0000
Message-ID: <575244.rc4426609081@nixpkgs.nixlore.dev>
In-Reply-To: <575244.rc4403765091@nixpkgs.nixlore.dev>
References: <575244@nixpkgs.nixlore.dev> <575244.rc4403765091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575244#discussion_r4426609081
X-GitHub-Login: dark-siders
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/portprotonqt/package.nix b/pkgs/by-name/po/portprotonqt/package.nix
> @@ -0,0 +1,126 @@
> [...]
> +        {
> +          nativeBuildInputs = [ python ];
> +        }
> +        ''
> +          QT_PLUGIN_PATH="${qt6.qtsvg}/lib/qt-6/plugins" \
> +            ${python}/bin/python3 -c "import sys; from PySide6.QtCore import QCoreApplication; from PySide6.QtGui import QImageReader; QCoreApplication(sys.argv); assert b'svg' in [bytes(f) for f in QImageReader.supportedImageFormats()], 'SVG image format plugin missing'"
> +          touch $out
> +        '';

> this is really specific to svg is missing. Can't we test a general thing?

Hello! I’ve fixed the errors that were breaking the build; could you please check it again?
