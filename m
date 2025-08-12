From: "evilbulgarian" <evilbulgarian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sane-backends-1.4.0: hang on lt-scanimage: trying to stop scanner
Date: Tue, 12 Aug 2025 17:04:00 +0000
Message-ID: <431528.c3180236851@nixpkgs.nixlore.dev>
In-Reply-To: <431528@nixpkgs.nixlore.dev>
References: <431528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431528#issuecomment-3180236851
X-GitHub-Login: evilbulgarian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

my config which causes the build apparently and not using cache:
```{ pkgs, ... }: {

  hardware.sane.enable = true; # enables support for SANE scanners
  hardware.sane.drivers.scanSnap.enable = true;

  # nixpkgs.overlays = [
  #   (final: prev: {
  #     sane-backends = prev.sane-backends.overrideAttrs (old: {
  #       doInstallCheck = false; # skip installCheckPhase
  #     });
  #   })
  # ];

  # nixpkgs.config.sane.snapscanFirmware = pkgs.fetchurl {
  #   # https://github.com/stevleibelt/general_vendor_products/blob/master/fujitsu/scansnap_s1300i/1300i_0D12.nal
  #   url = "https://github.com/stevleibelt/general_vendor_products/raw/master/fujitsu/scansnap_s1300i/1300i_0D12.nal";
  #   sha256 = "cbea48c6cee675c2ea970944b49b805d665ee659f753a50b83c176973f507591";
  # };

  services.udev.extraRules = ''
    # Fujitsu S1300i
    SUBSYSTEMS=="usb", ATTRS{idVendor}=="04c5", TAG+="uaccess", GROUP="input", MODE="0666"
  '';

  environment.systemPackages = with pkgs; [
    netpbm
    ghostscript
    poppler_utils
    units
    imagemagick
    unpaper
    tesseract
    # parallel only needed for fast scanner
    sane-frontends
  ];
}```
