From: "jemand771" <jemand771@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/incus/virtual-machine: switch to repart image for more customization
Date: Fri, 16 Oct 2026 20:22:44 +0000
Message-ID: <560600.c6223995827@nixpkgs.nixlore.dev>
In-Reply-To: <560600@nixpkgs.nixlore.dev>
References: <560600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560600#issuecomment-6223995827
X-GitHub-Login: jemand771
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

late to the party, but this (plus https://github.com/NixOS/nixpkgs/pull/563209) creates a conflict on `image.extension` between [`repart.nix`](https://github.com/NixOS/nixpkgs/blob/28e11f6fec06ef845efe622100cde5c81e3d04b4/nixos/modules/image/repart.nix#L324) and [`lxc-image-metadata.nix`](https://github.com/NixOS/nixpkgs/blob/b513ab81920cf251803263a744b8641fa7ab076a/nixos/modules/virtualisation/lxc-image-metadata.nix#L118) (via `lxc-instance-common.nix`)

the more I think about what this means the less I understand what's going on (or rather, why). maybe this is more obvious to you

more context on my specific use case (click to expand)
I previously had this as a module in my config:
```nix
{
  config,
  lib,
  pkgs,
  ...
}:
{
  # nix build .#nixosConfigurations.foobar.config.system.build.incusImage
  # incus image import result/metadata.tar.xz result/disk.qcow2 --alias foobar
  # TODO should this just fall out of upstream (incus-virtual-machine.nix) by default?
  config.system.build.incusImage =
    lib.throwIfNot (config.system.build ? qemuImage)
      "system.build.incusImage requires virtualisation/incus-virtual-machine.nix"
      (
        pkgs.linkFarm "incus-image-${config.networking.hostName}" {
          "disk.qcow2" = "${config.system.build.qemuImage}/nixos.qcow2";
          "metadata.tar.xz" = "${config.system.build.metadata}/${config.image.filePath}";
        }
      );
}
```
but looking at it now, using `config.image.filePath` (which pulls in `extension`) like that is probably not right anyway when I just want the metadata as an aside ("_the_" image is the `qemuImage`, and I think it should win)

the conflict on evaluation is a problem either way, and my (incorrect?) use of it just brought it up
