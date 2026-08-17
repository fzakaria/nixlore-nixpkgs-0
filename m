From: "Henry-Hiles" <Henry-Hiles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flutter: fix aapt errors in flake environments
Date: Mon, 17 Aug 2026 16:34:31 +0000
Message-ID: <528976.c5317746513@nixpkgs.nixlore.dev>
In-Reply-To: <528976@nixpkgs.nixlore.dev>
References: <528976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528976#issuecomment-5317746513
X-GitHub-Login: Henry-Hiles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`NIX_AAPT2_BINARY_PATH` is indeed set in the wrapper, so I don't think my rebase was incorrect:
```
quadradical@quadraticpc ~/D/C/nexus (main)> cat /nix/store/9z2df3dqq1nq6xl3agm58iy0fmi6avcd-flutter-3.47.0-unwrapped/bin/flutter -p
#! /nix/store/byi2zpy2bgcf3dr6y0l8m50rmjj8z7q1-bash-5.3p15/bin/bash -e
export FLUTTER_ROOT=${FLUTTER_ROOT-'/nix/store/9z2df3dqq1nq6xl3agm58iy0fmi6avcd-flutter-3.47.0-unwrapped'}
export FLUTTER_ALREADY_LOCKED='true'
export NIX_AAPT2_BINARY_PATH='/nix/store/xmgsky317ap94ngsmf2kgfg7579sqx2f-aapt-8.13.2-14304508/bin/aapt2'
exec "/nix/store/9z2df3dqq1nq6xl3agm58iy0fmi6avcd-flutter-3.47.0-unwrapped/bin/dart"  --disable-dart-dev --packages='/nix/store/m21577w2wrw0lp5iijy9i68cl19vhhf7-flutter-tools-3.47.0-pubcache/package_config.json' $NIX_FLUTTER_TOOLS_VM_OPTIONS /nix/store/9z2df3dqq1nq6xl3agm58iy0fmi6avcd-flutter-3.47.0-unwrapped/bin/cache/flutter_tools.snapshot "$@"
```
