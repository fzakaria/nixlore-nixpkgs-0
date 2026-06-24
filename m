From: "Rend0e" <Rend0e@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/limine: fwupd is broken with secureboot
Date: Wed, 24 Jun 2026 10:15:29 +0000
Message-ID: <534574.c4788189386@nixpkgs.nixlore.dev>
In-Reply-To: <534574@nixpkgs.nixlore.dev>
References: <534574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/534574#issuecomment-4788189386
X-GitHub-Login: Rend0e
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've encountered the same issue as well upon a pending firmware update. I believe it's due to upstream dropping support for `FWUPD_EFIAPPDIR` envar (https://github.com/fwupd/fwupd/issues/10202) which limine uses to provide signed efi binaries to fwupd.
https://github.com/NixOS/nixpkgs/blob/567a49d1913ce81ac6e9582e3553dd90a955875f/nixos/modules/system/boot/loader/limine/limine.nix#L488

It will be fixed in nixpkgs once https://github.com/NixOS/nixpkgs/pull/524756 is merged. In the meantime, a temporary workaround (from https://github.com/nix-community/lanzaboote/issues/591#issue-4310621988) is to patch fwupd:
```nix
{pkgs, ...}: {
  services.fwupd.package = pkgs.fwupd.overrideAttrs (old: {
    postPatch =
      (old.postPatch or "")
      + ''
        substituteInPlace meson.build \
          --replace-fail \
          "efi_app_location = join_paths(dependency('fwupd-efi').get_variable(pkgconfig: 'prefix'), 'libexec', 'fwupd', 'efi')" \
          "efi_app_location = '/run/fwupd-efi'"
      '';
  });
}
```
