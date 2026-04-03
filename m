From: "jajpater" <jajpater@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cups-kyodialog: replace pypdf3 with pypdf
Date: Fri, 03 Apr 2026 20:11:28 +0000
Message-ID: <506381.c4185027328@nixpkgs.nixlore.dev>
In-Reply-To: <506381@nixpkgs.nixlore.dev>
References: <506381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506381#issuecomment-4185027328
X-GitHub-Login: jajpater
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@steveej

Maybe this comment could be added to the filterpatch:

```
      # Patch legacy PyPDF3 imports and API calls to modern pypdf equivalents.
      # The filter also expects runtime config files below /usr/share/kyocera/.
      # Point it at the package output instead so it works from the Nix store.
      # Note: this only fixes the Python filter. The kyodialog GUI binary still
      # expects /usr/share/kyocera to exist on the running system.
```

It would also be usefull to patch the desktop file from the debian package to make it work on NixOS:

```
      # Use a plain command name in the desktop entry so it works when the package
      # is installed into PATH via environment.systemPackages or a profile.

     substituteInPlace $out/share/applications/kyodialog.desktop \
        --replace Exec=\"/usr/bin/kyodialog${kyodialog_version}\" Exec=kyodialog \
        --replace Icon=/usr/share/kyocera/appicon_H.png Icon=$out/share/${pname}/icons/appicon_H.png
```

Other comments that could be added to this package:

```
  # Integration note:
  # This derivation can patch and install the Kyocera driver payload, but the
  # kyodialog GUI still contains hardcoded runtime paths such as:
  #   - /usr/share/kyocera/ppd9.4/
  #   - /etc/cups/ppd
  # So a complete NixOS integration usually also needs system-level config, not
  # just a package.
  #
  # Typical NixOS integration looks like:
  #
  #   services.printing.drivers = [ pkgs.cups-kyodialog ];
  #   environment.systemPackages = [ pkgs.cups-kyodialog ];
  #   systemd.tmpfiles.rules = [
  #     "L+ /usr/share/kyocera - - - - ${pkgs.cups-kyodialog}/share/kyocera"
  #   ];
  #

```
