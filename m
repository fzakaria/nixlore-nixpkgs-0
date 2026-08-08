From: "rudenkornk" <rudenkornk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fwupd: move EFI app location in /run
Date: Sat, 08 Aug 2026 22:26:23 +0000
Message-ID: <524756.c5228488287@nixpkgs.nixlore.dev>
In-Reply-To: <524756@nixpkgs.nixlore.dev>
References: <524756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524756#issuecomment-5228488287
X-GitHub-Login: rudenkornk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RaitoBezarius thank you for this PR, I am waiting for it to be merged 👉👈

If that helps, I suppose @r-vdp wants this to be added [here](https://github.com/NixOS/nixpkgs/blob/171b03a1e33986ff81a56e86a889d2b4d1b4e0b2/nixos/modules/services/hardware/fwupd.nix#L204):
```diff
+      tmpfiles.rules = [
+        "C+ /run/fwupd-efi - - - - ${cfg.package.fwupd-efi}/libexec/fwupd/efi"
+      ];
```

And [this](https://github.com/NixOS/nixpkgs/blob/171b03a1e33986ff81a56e86a889d2b4d1b4e0b2/nixos/modules/system/boot/loader/limine/limine.nix#L510) probably can be removed since `fwupd` no longer reads this var: FWUPD_EFIAPPDIR.
