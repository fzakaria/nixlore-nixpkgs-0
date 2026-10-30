From: "janvhs" <janvhs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Fix GNOME Initial Setup
Date: Fri, 30 Oct 2026 21:20:06 +0000
Message-ID: <581083.c6533692733@nixpkgs.nixlore.dev>
In-Reply-To: <581083@nixpkgs.nixlore.dev>
References: <581083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581083#issuecomment-6533692733
X-GitHub-Login: janvhs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This would be a `configuration.nix` for a VM showcasing the change:

```nix
{
  config,
  lib,
  pkgs,
  modulesPath,
  ...
}:

{
  # Enable the GNOME Desktop Environment.
  services.displayManager.gdm.enable = true;
  # GNOME Initial Setup is enabled by this.
  services.desktopManager.gnome.enable = true;

  # Set to true to allow the user to select the locale in gnome-initial-setup.
  i18n.imperativeLocale = true;
  # Set to false to skip the language page.
  # i18n.imperativeLocale = false;

  # Influence the default language in gnome-initial-setup.
  i18n.defaultLocale = "en_US.UTF-8";
  # Make sure the user can select any every language.
  i18n.extraLocales = [ "all" ];

  # Set to null to allow the time zone to be changed in gnome-initial-setup.
  time.timeZone = null;
  # Set to a concrete value to skip the timezone page.
  # time.timeZone = "Europe/Amsterdam";

  # Set to true to allow users to be created in gnome-initial-setup.
  users.mutableUsers = true;
  # Set to false to trigger the assertion.
  # users.mutableUsers = false;

  # Define a user to prevent GNOME Initial Setup from running.
  # users.users.alice = {
  #   isNormalUser = true;
  #   extraGroups = [ "wheel" ];
  #   password = "alice";
  # };

  # Add the privacy page to the skipped pages:
  # services.gnome.gnome-initial-setup = {
  #   settings.pages = {
  #     skip = [ "privacy" ];
  #   };
  # };

  # Disable GNOME Initial Setup completely.
  # services.gnome.gnome-initial-setup.enable = false;

  # Force the skipped pages to be a specific value:
  # services.gnome.gnome-initial-setup = {
  #   settings.pages = {
  #     skip = lib.mkForce [ "software" ];
  #   };
  # };

  # On stateVersion 26.11, gnome-initial-setup will not appear
  # system.stateVersion = "26.11";
  system.stateVersion = "27.05";

  ############################################################################

  # Basic configuration
  imports = [
    (modulesPath + "/installer/scan/not-detected.nix")
    {
      nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";
      virtualisation.vmVariant = {
        virtualisation.memorySize = 4096;
        virtualisation.cores = 2;
      };
    }
  ];
}
```
