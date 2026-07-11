From: "sadorowo" <sadorowo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: syncstorage-rs
Date: Sat, 11 Jul 2026 08:40:03 +0000
Message-ID: <540669.c4943983588@nixpkgs.nixlore.dev>
In-Reply-To: <540669@nixpkgs.nixlore.dev>
References: <540669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/540669#issuecomment-4943983588
X-GitHub-Login: sadorowo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's a temporary fix if you don't want to wait for an update.
We can't just set `PYO3_USE_ABI3_FORWARD_COMPATIBILITY` because we're getting Rust exception, therefore we must update the package manually or wait for PR to be merged.

Add this to your overlays in order to temporarily pin `syncstorage-rs` to the latest version:
```nix
syncstorage-rs = prev.syncstorage-rs.overrideAttrs (old: let
  swaggerSrc = prev.fetchurl {
    url = "https://github.com/swagger-api/swagger-ui/archive/refs/tags/v5.17.14.zip";
    hash = "sha256-SBJE0IEgl7Efuu73n3HZQrFxYX+cn5UU5jrL4T5xzNw=";
  };

  src = prev.fetchFromGitHub {
    owner = "mozilla-services";
    repo = "syncstorage-rs";
    rev = "f084c3c78f91939a69ff10303f6579f7bf538beb";
    hash = "sha256-d0rA/bWuo4gXvqI2inlvRI9NBP6ZRNSwLPkszNIkmhE=";
  };
in {
  inherit src;
  version = "0.23.3";

  cargoDeps = prev.rustPlatform.fetchCargoVendor {
    inherit src;
    hash = "sha256-BJ5+6o57WlwsTerKCmOPXATPHQfjr5cRYMbqC8CIPg0=";
  };

  env.SWAGGER_UI_DOWNLOAD_URL = "file://${swaggerSrc}";
});
```
