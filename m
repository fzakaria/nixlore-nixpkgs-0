From: "dark-siders" <dark-siders@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] portprotonqt: init at 1.5.0
Date: Thu, 29 Oct 2026 19:49:29 +0000
Message-ID: <575244.rc4417161274@nixpkgs.nixlore.dev>
In-Reply-To: <575244.rc4403765091@nixpkgs.nixlore.dev>
References: <575244@nixpkgs.nixlore.dev> <575244.rc4403765091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575244#discussion_r4417161274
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

Hello! I tried many different approaches to make it more universal, but this is the only one that worked correctly. Will this significantly hinder the possibility of publishing the package?
And thank you very much—I will incorporate the changes you suggested.
