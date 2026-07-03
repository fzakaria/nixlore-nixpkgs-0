From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/image/repart: nondeterminstic 2/5 of the time
Date: Fri, 03 Jul 2026 12:09:01 +0000
Message-ID: <537940.c4875986065@nixpkgs.nixlore.dev>
In-Reply-To: <537940@nixpkgs.nixlore.dev>
References: <537940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/537940#issuecomment-4875986065
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like the issue comes from the ordering in the resulting EFI volume. `BOOT` and `LINUX` switch order from time to time in the created EFI image, which causes the output to be non-deterministic.

```nix
let
  pkgs = import ./. { };
in
(
  pkgs.nixos (
    {
      modulesPath,
      pkgs,
      ...
    }:
    {
      imports = [ "${modulesPath}/image/repart.nix" ];

      image.repart = {
        name = "repart-vfat-order";
        partitions."esp" = {
          contents = {
            "/EFI/BOOT/BOOTX64.EFI".source = pkgs.writeText "bootx64.efi" "boot";
            "/EFI/Linux/nixos.efi".source = pkgs.writeText "nixos.efi" "linux";
          };
          repartConfig = {
            Type = "esp";
            Format = "vfat";
            Label = "ESP";
            SizeMinBytes = "32M";
          };
        };
      };
    }
  )
).config.system.build.image
```
Building it multiple times until a mismatch occurs:
```bash
esp_offset=1048576

out=$(nix build --file img.nix --no-link --print-out-paths)

raw="$out/repart-vfat-order.raw"

for i in $(seq 1 20); do
  if nix build --file img.nix --rebuild --keep-failed --no-link; then
    continue
  fi
  check_raw="${out}.check/repart-vfat-order.raw"
  echo "Baseline ESP listing:"
  mdir -i "${raw}@@${esp_offset}" -/ ::
  echo "Rebuilt ESP listing:"
  mdir -i "${check_raw}@@${esp_offset}" -/ ::
  exit 0
done
```
In one build, the EFI listing contains `LINUX` before `BOOT`, while in the other it contains `BOOT` before `LINUX`.
