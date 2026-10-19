From: "PRESFIL" <PRESFIL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipewire-module-xrdp: init at 0.2
Date: Mon, 19 Oct 2026 20:19:41 +0000
Message-ID: <566658.c6276449233@nixpkgs.nixlore.dev>
In-Reply-To: <566658@nixpkgs.nixlore.dev>
References: <566658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566658#issuecomment-6276449233
X-GitHub-Login: PRESFIL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me on unstable build fails with error:
```
       > checking for libpipewire-0.3 >= 0.3.58... no
       > configure: error: please install libpipewire-0.3-dev or pipewire-devel
```
To successfully build:
```diff
--- a/pipewire-module-xrdp/default.nix
+++ b/pipewire-module-xrdp/default.nix
@@ -43,6 +43,9 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     autoreconfHook
     pkg-config
+  ];
+
+  buildInputs = [
     pipewire.dev
   ];

```
Also, please, describe environment to reproduce audio functionality.
For me, with:

server Plasma 6 + Wayland + pipewire
```nix
{
  # Enable the KDE Plasma Desktop Environment.
  services.displayManager.sddm.enable = true;
  services.desktopManager.plasma6.enable = true;

  # Enable sound with pipewire.
  services.pulseaudio.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };

  services.xserver.enable = true;

  # RDP server
  services.xrdp = {
    enable = true;
    openFirewall = true;

    # Ref: https://notes.benheater.com/books/linux-administration/page/xrdp-server-on-kde-plasma
    # Ref: https://wiki.archlinux.org/title/Xrdp#Black_screen_with_a_desktop_environment
    defaultWindowManager = "dbus-launch --exit-with-session startplasma-x11";

    audio = {
      enable = true;
      package = pkgs.pipewire-module-xrdp;
    };
  };
}
```
and with

client Plasma 6 + Wayland + pipewire
```nix
{
  # Enable the KDE Plasma Desktop Environment.
  services.displayManager.sddm.enable = true;
  services.desktopManager.plasma6.enable = true;

  # Enable sound with pipewire.
  services.pulseaudio.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };

  services.xserver.enable = true;
}
```
connection with Remmmina, doesn't works. Perhaps it's because I already have the
main session running in the background, or I need to do a full reboot, or pipewire doesn't
work in Remmina. In any case, it is advisable to know in what form it worked for you.
