From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: immich: Thumbnail generation fails 100% of the time on raw photos with error "samples_per_pixel not a whole number of bytes"
Date: Sat, 11 Oct 2025 16:14:38 +0000
Message-ID: <450972.c3393464849@nixpkgs.nixlore.dev>
In-Reply-To: <450972@nixpkgs.nixlore.dev>
References: <450972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450972#issuecomment-3393464849
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you check whether reverting the following change fixes it?
https://github.com/NixOS/nixpkgs/commit/5456b77d6c28c848d394b2a1c2164ce19de5ec95#diff-37e15ffb322220df0f8aa5fa22304a1f5bfc9347ce6cd0d6e33f1a0b1190998aL150-L152
It should be sufficient to test this using
```nix
services.immich.package = pkgs.immich.override {
  vips = pkgs.vips.overrideAttrs (prev: {
    mesonFlags = prev.mesonFlags ++ [ "-Dtiff=disabled" ];
  });
};
```
