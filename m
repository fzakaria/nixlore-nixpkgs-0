From: "dark-siders" <dark-siders@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] portprotonqt: init at 1.5.0
Date: Fri, 30 Oct 2026 17:38:56 +0000
Message-ID: <575244.rc4426639219@nixpkgs.nixlore.dev>
In-Reply-To: <575244.rc4403765091@nixpkgs.nixlore.dev>
References: <575244@nixpkgs.nixlore.dev> <575244.rc4403765091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575244#discussion_r4426639219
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

The check is a regression test for a concrete bug: the checkbox checkmarks are drawn from bundled SVG assets (QCheckBox::indicator:checked { image: url(...) }), and PySide6 ships no Qt image-format plugins, so without qtsvg on QT_PLUGIN_PATH the checkmarks silently disappear. I couldn't find a more general assertion that still catches this regression without becoming trivial. If you'd rather not have it, I'm happy to drop the test entirely.
