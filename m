From: "xvzc" <xvzc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spoofdpi: 0.12.0 -> 1.1.3
Date: Mon, 15 Dec 2025 13:19:57 +0000
Message-ID: <464748.c3655613745@nixpkgs.nixlore.dev>
In-Reply-To: <464748@nixpkgs.nixlore.dev>
References: <464748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464748#issuecomment-3655613745
X-GitHub-Login: xvzc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For better issue tracking, it is highly recommended to use `spoofdpi-${version}.tar.gz` instead of the one that we can get by using `fetchFromGitHub`. Here's an example package definition for the latest release `v1.2.0`.
```nix
{
  lib,
  fetchzip,
  buildGoModule,
  pkgs,
}:
buildGoModule rec {
  pname = "SpoofDPI";
  version = "1.2.0";
  repo = "https://github.com/xvzc/SpoofDPI";

  src = fetchzip {
    url = "${repo}/releases/download/v${version}/spoofdpi-${version}.tar.gz";
    hash = "sha256-yxrDmY/U0fMOCMN0nrkssi6tqMXoSQOiZEpMMqQoydY=";
  };

  # Include libpcap only on non-Linux systems (e.g., macOS)
  buildInputs = lib.optionals (!pkgs.stdenv.isLinux) [
    pkgs.libpcap
  ];

  vendorHash = "sha256-WqIAE5j3pqyGg5fdA75h9r40QB/lLQO7lgJyI3P7Jgk=";

  env = {
    CGO_ENABLED = if (!pkgs.stdenv.isLinux) then 1 else 0;
  };

  ldflags = [
    "-s"
    "-w"
    "-X main.version=${version}"
    "-X main.build=nixos"
  ];

  # Inject the commit hash from the COMMIT file in the artifact
  preBuild = ''
    ldflags+=" -X main.commit=$(cat COMMIT)"
  '';

  meta = {
    homepage = "https://github.com/xvzc/SpoofDPI";
    description = "Simple and fast anti-censorship tool written in Go";
    license = lib.licenses.asl20;
    maintainers = with lib.maintainers; [
      s0me1newithhand7s
      xvzc
    ];
  };
}
```
