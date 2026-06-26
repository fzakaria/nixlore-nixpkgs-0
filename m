From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mpv: import from home-manager
Date: Fri, 26 Jun 2026 11:06:33 +0000
Message-ID: <484501.c4808969215@nixpkgs.nixlore.dev>
In-Reply-To: <484501@nixpkgs.nixlore.dev>
References: <484501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484501#issuecomment-4808969215
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for bringing mpv to NixOS. One suggestion: consider using `MPV_HOME` (linkFarm + wrapper) instead of `environment.etc`.
```nix
let
  mpvHome = pkgs.linkFarm "mpv-home" {
    "mpv.conf" = pkgs.writeText "mpv.conf" (
      lib.optionalString (cfg.defaultProfiles != [ ]) (renderDefaultProfiles cfg.defaultProfiles)
      + lib.optionalString (cfg.config != { }) (renderOptions cfg.config)
      + lib.optionalString (cfg.profiles != { }) (renderProfiles cfg.profiles)
      + lib.optionalString (cfg.includes != [ ]) (
        lib.concatMapStringsSep "\n" (x: "include=${x}") cfg.includes
      )
    );
    "input.conf" = pkgs.writeText "mpv-input.conf" (
      lib.optionalString (cfg.bindings != { }) (renderBindings cfg.bindings)
      + lib.optionalString (cfg.extraInput != "") cfg.extraInput
    );
  } // (lib.mapAttrs' (name: value:
    lib.nameValuePair "script-opts/${name}.conf" (
      pkgs.writeText "mpv-script-opts-${name}.conf" (renderScriptOptions value)
    )
  ) cfg.scriptOpts);

  mpvPackage = cfg.package.override (prev: {
    scripts = (prev.scripts or [ ]) ++ cfg.scripts;
    extraMakeWrapperArgs = (prev.extraMakeWrapperArgs or [ ]) ++ [ "--set" "MPV_HOME" mpvHome ];
  });
in
{
  config = mkIf cfg.enable {
    programs.mpv.finalPackage = mpvPackage;
    environment.systemPackages = [ mpvPackage ];
  };
}
```
The key advantage is that `MPV_HOME` is self-contained in the package wrapper: you can test changes by `nix run .#nixosConfigurations.<hostname>.config.programs.mpv.finalPackage` directly without `nixos-rebuild switch`.

For reference: https://github.com/azuwis/nix-config/blob/master/desktop/mpv/impl.nix
