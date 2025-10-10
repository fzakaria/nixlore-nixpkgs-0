From: "akar1ngo" <akar1ngo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libutp (transmission)
Date: Fri, 10 Oct 2025 04:58:45 +0000
Message-ID: <449062.c3388295221@nixpkgs.nixlore.dev>
In-Reply-To: <449062@nixpkgs.nixlore.dev>
References: <449062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449062#issuecomment-3388295221
X-GitHub-Login: akar1ngo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a workaround, added the following to flake.nix:

```nix
pkgs = import nixpkgs {
  system = "aarch64-darwin";
  overlays = [ 
    (final: prev: {
      libutp = prev.libutp.overrideAttrs (final: prev: {
        cmakeFlags = (prev.cmakeFlags or [ ]) ++ [ "-DCMAKE_POLICY_VERSION_MINIMUM=3.5" ];
      });
      transmission_3 = prev.transmission_3.overrideAttrs (final: prev: {
        cmakeFlags = (prev.cmakeFlags or [ ]) ++ [ "-DCMAKE_POLICY_VERSION_MINIMUM=3.5" ];
      });
    })
  ];
};
```
