From: "pcressant" <pcressant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: BRLTTY: missing Polkit support prevents Orca from using BRLAPI
Date: Mon, 13 Jul 2026 17:44:05 +0000
Message-ID: <540757.c4960889808@nixpkgs.nixlore.dev>
In-Reply-To: <540757@nixpkgs.nixlore.dev>
References: <540757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/540757#issuecomment-4960889808
X-GitHub-Login: pcressant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for looking into this.

A minimal GNOME configuration should be enough:

{ ... }:

{
  services.displayManager.gdm.enable = true;
  services.desktopManager.gnome.enable = true;

  services.brltty.enable = true;

  users.users.test = {
    isNormalUser = true;
    initialPassword = "test";
  };
}

With this configuration, GDM is accessible with Orca. At the login screen, Super+Alt+S starts Orca, and after login the same shortcut starts it in the user session if needed.

With a USB Braille display connected:

BRLTTY detects and drives the display;
Orca provides speech;
with the current BRLTTY package, Orca does not get Braille output through BrlAPI;
with BRLTTY built with Polkit support, speech and Braille both work.

For a VM, the USB Braille display needs to be passed through to the guest. Physical hardware may be simpler for testing.

Useful checks:

systemctl status brltty
journalctl -u brltty
brltty -V
