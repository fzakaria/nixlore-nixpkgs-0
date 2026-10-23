From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidenv.cmake: use patchelf 0.15.2 to fix bundled ninja
Date: Fri, 23 Oct 2026 17:34:29 +0000
Message-ID: <577949.c6370908819@nixpkgs.nixlore.dev>
In-Reply-To: <577949@nixpkgs.nixlore.dev>
References: <577949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577949#issuecomment-6370908819
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Before
```bash
sdk=$(cat <<'EOF' | nix build --no-link --print-out-paths --impure -f - | sed -n '1p'
let
  flake = builtins.getFlake "github:NixOS/nixpkgs/master";
  pkgs = import flake.outPath {
    system = "x86_64-linux";
    config = {
      allowUnfree = true;
      android_sdk.accept_license = true;
    };
  };

  androidComposition = pkgs.androidenv.composeAndroidPackages {
    buildToolsVersions = [];
    cmakeVersions = [ "3.22.1" ];
    platformVersions = [];
    ndkVersions = [];
  };
in
androidComposition.androidsdk
EOF
)

"$sdk/libexec/android-sdk/cmake/3.22.1/bin/ninja" --version
```
Fails with segfault.

---

## After
```bash
sdk=$(cat <<'EOF' | nix build --no-link --print-out-paths --impure -f - | sed -n '1p'
let
  flake = builtins.getFlake "github:NixOS/nixpkgs/pull/577949/head";
  pkgs = import flake.outPath {
    system = "x86_64-linux";
    config = {
      allowUnfree = true;
      android_sdk.accept_license = true;
    };
  };

  androidComposition = pkgs.androidenv.composeAndroidPackages {
    buildToolsVersions = [];
    cmakeVersions = [ "3.22.1" ];
    platformVersions = [];
    ndkVersions = [];
  };
in
androidComposition.androidsdk
EOF
)

"$sdk/libexec/android-sdk/cmake/3.22.1/bin/ninja" --version
```
Prints `1.10.2`
