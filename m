From: "AinRyzen" <AinRyzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Geary & Grayjay: Geary Crashing & Grajay not compiling
Date: Mon, 01 Jun 2026 19:39:45 +0000
Message-ID: <526519.c4595876132@nixpkgs.nixlore.dev>
In-Reply-To: <526519@nixpkgs.nixlore.dev>
References: <526519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/526519#issuecomment-4595876132
X-GitHub-Login: AinRyzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> These are two separate issues. And you'll have to tag the respective maintainers for them to notice this issue.
> 
> EDIT: anyway, grayjay builds fine, no issues there. For geary, share your relevant config related to gnome, gtk, portals, geary itself, etc.

So i use flakes: 
nixpkgs-stable.url = "github:NixOS/nixpkgs/nixos-26.05";
{
  pkgs,
  stable,
  unstable,
  ...
}:
environment.systemPackages = [
stable.geary
];

and: 
  xdg.portal = {
    enable = true;
    configPackages = [ pkgs.xdg-desktop-portal-hyprland ];
  };

and: 
  services.gnome.gnome-keyring.enable = true;
  security.pam.services.login.enableGnomeKeyring = true;
  services.gnome.evolution-data-server.enable = true;

and:   
home-manager.users.${out-vars.linuxUsername} = {

    home.packages = with stable; [
      adw-gtk3
      colloid-icon-theme
      bibata-cursors

    gtk = {
      enable = true;

      theme = {
        package = stable.adw-gtk3;
        name = "adw-gtk3-dark";
      };

      iconTheme = {
        package = stable.colloid-icon-theme;
        name = "Colloid-Dark";
};
      font = {
        name = "Monospace";
        size = 11;
      };
let me know if you need something else
