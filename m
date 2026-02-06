From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] cryptsetup: make systemd token modules discoverable
Date: Fri, 06 Feb 2026 00:37:04 +0000
Message-ID: <477048.c3857145716@nixpkgs.nixlore.dev>
In-Reply-To: <477048@nixpkgs.nixlore.dev>
References: <477048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477048#issuecomment-3857145716
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As an example, from nixos/modules/system/boot/luksroot.nix:

```
        pbkdf2-sha512 = pkgs.runCommandCC "pbkdf2-sha512" { buildInputs = [ pkgs.openssl ]; } ''
          mkdir -p "$out/bin"
          cc -O3 -lcrypto ${./pbkdf2-sha512.c} -o "$out/bin/pbkdf2-sha512"
          strip -s "$out/bin/pbkdf2-sha512"
        '';
      in
      mkIf (!config.boot.initrd.systemd.enable) ''
        copy_bin_and_libs ${pkgs.cryptsetup}/bin/cryptsetup
        copy_bin_and_libs ${askPass}/bin/cryptsetup-askpass
        sed -i s,/bin/sh,$out/bin/sh, $out/bin/cryptsetup-askpass
...
```

One option is to not change the contract on `cryptsetup` by making the default false, but then there's the opposite problem, where people can't use it and have to opt into the new behavior. So, basically, we could do a `cryptsetupMinimal` that removes the systemd dependency or a `cryptsetupWithSystemd` that adds it, and the current `cryptsetup` package is just the "other" one.

I'm kind of in favor of the `cryptsetupWithSystemd` approach to make it less of a breaking change, FWIW.
