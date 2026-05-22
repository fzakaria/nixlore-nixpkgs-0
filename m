From: "thesn10" <thesn10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solana-cli: 3.0.12 -> 4.0.0
Date: Fri, 22 May 2026 11:42:13 +0000
Message-ID: <521159.c4518340878@nixpkgs.nixlore.dev>
In-Reply-To: <521159@nixpkgs.nixlore.dev>
References: <521159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521159#issuecomment-4518340878
X-GitHub-Login: thesn10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@0xgsvs Hey man, really appreciate your work, and also thanks for adding surfpool package recently!

I just wanted to give you some input on the platform tools problem. I actually had it solved locally by fetching the platform tools locally and symlinking it to the expected directory in solana cli.

It works like this:
- Have seperate platform tools package
- Wrap cargo-build-sbf in a wrapper script that does the following:
    - Copy the sbf-sdk to a writable location (so the symlink creation doesnt fail)
    - Link our platform tools package from the nix store into this sbf-sdk directory
- Done: cargo-build-sbf uses our platform tools without redownloading

Here is the nix code i used, maybe it will help you as a reference for this draft. (This is for version 3.1.14 but should still fix the same problem as in 4.0.0)
```nix
solana-platform-tools = pkgs-unstable.stdenv.mkDerivation {
  pname = "solana-platform-tools";
  version = "v1.52";

  src = pkgs-unstable.fetchurl {
    url = "https://github.com/anza-xyz/platform-tools/releases/download/v1.52/platform-tools-linux-x86_64.tar.bz2";
    hash = "sha256-izhh6T2vCF7BK2XE+sN02b7EWHo94Whx2msIqwwdkH4=";
  };

  nativeBuildInputs = [ pkgs-unstable.autoPatchelfHook ];
  buildInputs = with pkgs-unstable; [
    stdenv.cc.cc.lib  # libstdc++
    zlib
    libffi
    ncurses
    xz
  ];

  # Tarball extracts llvm/ rust/ env-vars/ version.md at the top level.
  # Disable sourceRoot auto-detection (would fail with multiple top-level dirs).
  sourceRoot = ".";

  installPhase = ''
    runHook preInstall
    mkdir -p "$out"
    for d in llvm rust env-vars; do
      [ -d "$d" ] && cp -r "$d" "$out/"
    done
    [ -f version.md ] && cp version.md "$out/"
    runHook postInstall
  '';

  # lldb/liblldb pull in python3.10/libxml2/libedit which we don't need
  # for building Solana programs — remove them before autoPatchelf runs.
  preFixup = ''
    find $out/llvm/lib -name "liblldb*" -delete
    find $out/llvm/bin -name "lldb*" -delete
    rm -rf $out/llvm/lib/python3.10
  '';
};

solana-cli = (pkgs-unstable.solana-cli.override {
  solanaPkgs = [
    #AGAVE_BINS_DEV
    "cargo-build-sbf"
    "cargo-test-sbf"
    "solana-test-validator"
    #AGAVE_BINS_END_USER
    "agave-install"
    "solana"
    "solana-keygen"
    #AGAVE_BINS_VAL_OP
    "agave-validator"
    "agave-watchtower"
    "solana-gossip"
    "solana-genesis"
    "solana-faucet"
    # These bins are deprecated and will be removed in a future release
    "solana-stake-accounts"
    "solana-tokens"
    "agave-install-init"
  ];
}).overrideAttrs (old: let
  newSrc = pkgs-unstable.fetchFromGitHub {
    owner = "anza-xyz";
    repo = "agave";
    tag = "v3.1.14";
    hash = "sha256-yi71jUtFJhv6gvWQC9YrEqhe4cB6QU+hokn3hTLww30=";
  };
in {
  version = "3.1.14";
  src = newSrc;
  cargoDeps = pkgs-unstable.rustPlatform.fetchCargoVendor {
    pname = old.pname;
    version = "3.1.14";
    src = newSrc;
    hash = "sha256-klcpQRrPvCVgfbhnK/MsZB3m4u2rg7qIq7YeBL3+ajw=";
  };
  env = old.env // {
    RUSTFLAGS = old.env.RUSTFLAGS + " -Aunused_unsafe";
  };
  # cargo-build-sbf always does unlink+symlink on {sbf_sdk}/dependencies/platform-tools
  # which fails in the read-only nix store. Wrap the binaries to redirect
  # SBF_SDK_PATH to a writable user directory and pre-populate the platform-tools
  # cache via a symlink to the nix-patched derivation (avoids download).
  postInstall = (old.postInstall or "") + ''
    for bin in cargo-build-sbf cargo-test-sbf; do
      mv $out/bin/$bin $out/bin/.$bin-real
      cat > $out/bin/$bin << WRAPPER
#!/bin/sh
SBF_SDK_STORE="$out/bin/platform-tools-sdk/sbf"
SBF_SDK_USER="\$HOME/.cache/solana/sbf-sdk"
CACHE_DIR="\$HOME/.cache/solana/v1.52/platform-tools"
NIX_TOOLS="${solana-platform-tools}"

# Set up a writable copy of the SDK scripts/env (without dependencies/)
if [ ! -d "\$SBF_SDK_USER" ]; then
mkdir -p "\$SBF_SDK_USER"
cp -r "\$SBF_SDK_STORE/." "\$SBF_SDK_USER/"
chmod -R u+w "\$SBF_SDK_USER/"
fi

# Point the cache to our nix-patched platform-tools so cargo-build-sbf
# skips the download and uses the patchelf'd binaries.
if [ ! -e "\$CACHE_DIR" ]; then
mkdir -p "\$(dirname "\$CACHE_DIR")"
ln -sf "\$NIX_TOOLS" "\$CACHE_DIR"
fi

# Pre-create the symlink so cargo-build-sbf can unlink+relink it freely.
mkdir -p "\$SBF_SDK_USER/dependencies"
if [ ! -e "\$SBF_SDK_USER/dependencies/platform-tools" ]; then
ln -sf "\$CACHE_DIR" "\$SBF_SDK_USER/dependencies/platform-tools"
fi

export SBF_SDK_PATH="\$SBF_SDK_USER"
exec "$out/bin/.$bin-real" "\$@"
WRAPPER
      chmod +x $out/bin/$bin
    done
  '';
});
```
Happy to assist you and review your PR :+1:
