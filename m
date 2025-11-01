From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd bootloop bug which could brick some devices
Date: Sat, 01 Nov 2025 14:46:17 +0000
Message-ID: <455398.c3476431111@nixpkgs.nixlore.dev>
In-Reply-To: <455398@nixpkgs.nixlore.dev>
References: <455398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/455398#issuecomment-3476431111
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Grub might not be an option for all users, e.g. aarch64 devices with emulated uefi that require device tree.

You might be able to just patch systemd yourself temporarily using the following snippet:
```nix
systemd.package = pkgs.systemd.overrideAttrs (old: {
  patches = old.patches or [] ++ [
    (pkgs.fetchpatch {
      url = "https://github.com/systemd/systemd/pull/39089.patch";
      hash = ""; # fill in the hash it'll tell you here
    })
  ];
});
```
