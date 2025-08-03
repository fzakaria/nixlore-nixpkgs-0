From: "ony" <ony@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] openrazer: 3.10.1 -> 3.10.3
Date: Sun, 03 Aug 2025 19:41:11 +0000
Message-ID: <426784.c3148656556@nixpkgs.nixlore.dev>
In-Reply-To: <426784@nixpkgs.nixlore.dev>
References: <426784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426784#issuecomment-3148656556
X-GitHub-Login: ony
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for example. I often struggle with those nested attrset of derivations. Ended up with:

```nix
let
  mkExtendingOf = name: override: self: super: {
    ${name} = super.${name}.extend override;
  };

  mkOverridingAttrsOf = name: override: self: super: {
    ${name} = super.${name}.overrideAttrs override;
  };

  mkVersionUpdateOf = name: version: override: mkOverridingAttrsOf name (self: super:
    if lib.versionOlder version super.version
    then lib.warn "Ignoring ${name} downgrade from ${super.version} to ${version}" {}
    else { inherit version; } // (override self super)
  );

in
  # OpenRazer compatibility with kernel 6.15+
  # https://github.com/NixOS/nixpkgs/pull/426784
  mkExtendingOf "linuxPackages_latest" (
    mkVersionUpdateOf "openrazer" "3.10.3" (self: super: {
      src = super.src.override {
        tag = "v${self.version}";
        hash = "sha256-M5g3Rn9WuyudhWQfDooopjexEgGVB0rzfJsPg+dqwn4=";
      };
    })
  );
```

For some reason that `linuxPackages_latest` have to match exactly to what is used in say `boot.kernelPackages = pkgs.linuxPackages_latest`.

And actual version being overridden is `3.10.1-6.16` rather than just `3.10.1`. But I guess that's ok
