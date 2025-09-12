From: "qoober1" <qoober1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] swhkd: add package and module
Date: Fri, 12 Sep 2025 13:10:55 +0000
Message-ID: <306159.c3285241789@nixpkgs.nixlore.dev>
In-Reply-To: <306159@nixpkgs.nixlore.dev>
References: <306159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306159#issuecomment-3285241789
X-GitHub-Login: qoober1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> swhkd now no longer requires `pkexec` after this [waycrate/swhkd#270](https://github.com/waycrate/swhkd/pull/270), so this PR needs to be updated

tried building it with help from https://github.com/nix-community/nix-init and was successful. both the server and daemon (with sudo) work as expected. not tested on darwin

```nix
{
  lib,
  rustPlatform,
  fetchFromGitHub,
  pkg-config,
  pkgs,
  udev,
  stdenv,
  darwin,
  ...
}:

rustPlatform.buildRustPackage rec {
  pname = "swhkd";
  version = "main";

  src = fetchFromGitHub {
    owner = "waycrate";
    repo = pname;
    rev = version;
    hash = "sha256-EhbRIlI+RsZjPjbYmgu4WzOHJ8udTtlxgJ2kr9iHyd0=";
  };

  cargoLock = {
    lockFile = ./Cargo.lock;
    outputHashes = {
      "sweet-0.4.0" = "sha256-Ky2afQ5HyO1a6YT8Jjl6az1jczq+MBKeuRmFwmcvg6U=";
    };
  };

  nativeBuildInputs = [
    pkg-config
  ];

  buildInputs = [
    udev
  ] ++ lib.optionals stdenv.isDarwin [
    darwin.apple_sdk.frameworks.IOKit
  ];

  meta = {
    description = "Sxhkd clone for Wayland (works on TTY and X11 too)";
    homepage = "https://github.com/waycrate/swhkd/tree/main";
    changelog = "https://github.com/waycrate/swhkd/blob/${src.rev}/CHANGELOG.md";
    license = lib.licenses.bsd2;
    maintainers = with lib.maintainers; [ ];
    mainProgram = "swhkd";
  };
}
``` 
here is the derivation it produced, hope this helps!
