From: "Squawkykaka" <Squawkykaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS fails to boot
Date: Fri, 27 Nov 2026 06:27:19 +0000
Message-ID: <578910.c7211542244@nixpkgs.nixlore.dev>
In-Reply-To: <578910@nixpkgs.nixlore.dev>
References: <578910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/578910#issuecomment-7211542244
X-GitHub-Login: Squawkykaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Managed to figure out a hacky solution for this, and it still allows you to have lockdown=confidentiality.
```nix
{
  config,
  lib,
  pkgs,
  ...

}:
let
  inherit (lib)
    mkIf
    mkAfter
    mkOptionDefault
    getExe
    ;

  finalKernel = config.boot.kernelPackages.rebuildImage {
    target = config.system.boot.loader.kernelFile;
    inherit (config.system) modulesTree;
  };
  kernelPath = "${finalKernel}/${config.system.boot.loader.kernelFile}";
in
{
  system.systemBuilderCommands = mkIf config.boot.kernel.enable (mkAfter ''
    ln -sf -- ${kernelPath} $out/kernel
  '');
  boot.bootspec.writer = mkIf config.boot.kernel.enable (
    mkOptionDefault (
      mkAfter (
        "\n"
        + ''
          ${getExe pkgs.buildPackages.jq} --arg kernel "${kernelPath}" \
            '."org.nixos.bootspec.v1".kernel = $kernel' \
            "$out/boot.json" > "$out/boot.json.tmp"
          mv -- "$out/boot.json.tmp" "$out/boot.json"
        ''
      )
    )
  );
}
```

just add this module to nixos, and it should fix the problem
