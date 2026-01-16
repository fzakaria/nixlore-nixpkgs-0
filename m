From: "kwjett" <kwjett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] cockpit-{files,machines,podman}: init packages
Date: Fri, 16 Jan 2026 19:03:21 +0000
Message-ID: <447043.c3761396907@nixpkgs.nixlore.dev>
In-Reply-To: <447043@nixpkgs.nixlore.dev>
References: <447043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447043#issuecomment-3761396907
X-GitHub-Login: kwjett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Adding to the above, current working (for me) configuration for cockpit-machines using Flakes:
> 
> flake.nix
> 
> ```nix
> {
>   inputs = {
>     nixpkgs.url = "github:NixOS/nixpkgs/nixos-25.11";
>     cockpit-plugins.url = "github:andre4ik3/nixpkgs/cockpit-plugins";
>   };
> 
>   outputs = { nixpkgs, ... }@inputs: {
>     nixosConfigurations.test = nixpkgs.lib.nixosSystem {
>       specialArgs = { inherit inputs; };
>       modules = [
>         ./cockpit.nix
>       ];
>     };
>   };
> }
> ```
> 
> cockpit.nix
> 
> ```nix
> { inputs, pkgs, ... }: let
>   pkgs-cockpit = inputs.cockpit-plugins.legacyPackages.${pkgs.stdenv.hostPlatform.system};
> in {
>   disabledModules = [
>     "services/monitoring/cockpit.nix"
>   ];
> 
>   imports = [
>     "${inputs.cockpit-plugins}/nixos/modules/services/monitoring/cockpit.nix"
>   ];
> 
>   users = {
>     users.libvirtdbus = {
>       isSystemUser = true;
>       group = "libvirtdbus";
>       description = "Libvirt D-Bus bridge";
>     };
>     groups.libvirtdbus = {};
>   };
> 
>   systemd.packages = with pkgs-cockpit; [ libvirt-dbus ];
> 
>   environment.systemPackages = with pkgs-cockpit; [
>     virt-manager
>     libvirt-dbus
> 
>     cockpit
>     (cockpit-machines.overrideAttrs (finalAttrs: previousAttrs: let
>       python_with_gio = (
>         pkgs.python3.withPackages (
>           ps: with ps; [
>             pygobject3
>           ]
>         )
>       );
>     in {
>       postPatch = previousAttrs.postPatch + ''
>         substituteInPlace pkg/lib/python.ts --replace-fail "/usr/libexec/platform-python" "${python_with_gio.interpreter}"
>       '';
> 
>       postInstall = ''
>         substituteInPlace $out/share/cockpit/machines/index.js \
>          --replace-fail 'var pyinvoke = [' \
>          'var pyinvoke = ["env",
>            "GI_TYPELIB_PATH=${libosinfo}/lib/girepository-1.0:${glib.out}/lib/girepository-1.0:${pkgs.gobject-introspection}/lib/girepository-1.0",
>            "XDG_DATA_DIRS=${libosinfo}/share:${osinfo-db}/share",
>          '
>       '';
>     }))
>   ];
> 
>   services.cockpit = {
>     enable = true;
>     openFirewall = true;
>     allowed-origins = [ "*" ];
>   };
> }
> ```

I can confirm that works and allows the OS list to populate.
