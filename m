From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312.pkgs.pyqtgraph: fix build with Qt 6.10
Date: Fri, 24 Oct 2025 19:01:49 +0000
Message-ID: <455146.r3378433932@nixpkgs.nixlore.dev>
In-Reply-To: <455146@nixpkgs.nixlore.dev>
References: <455146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455146#pullrequestreview-3378433932
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

fmpy fails because sundials fails. sundails 5.3.0 fails because of cmake 4 incompatibility.

(nixpkgs contain sundials 7.5.0, which [passes](https://hydra.nixos.org/build/310746416) on Hydra, but fmpy [overrides](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/fmpy/default.nix#L160) it to 5.3.0, which fails due to cmake 4 incompatibility).

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 455146`
Commit: `c86ac64a0de42f8fd6bc0c9c61f80255f693d557`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python312Packages.fmpy
- python312Packages.fmpy.dist
- python313Packages.fmpy
- python313Packages.fmpy.dist

  :white_check_mark: 35 packages built:

- cfclient
- cfclient.dist
- gnss-sdr
- gnuradio
- gnuradioPackages.bladeRF
- gnuradioPackages.fosphor
- gnuradioPackages.lora_sdr
- gnuradioPackages.lora_sdr.dev
- gnuradioPackages.osmosdr
- gnuradioPackages.osmosdr.dev
- hifiscan
- hifiscan.dist
- inkcut
- inkcut.dist
- inkscape-extensions.inkcut
- opcua-client-gui
- opcua-client-gui.dist
- python312Packages.enamlx
- python312Packages.enamlx.dist
- python312Packages.pglive
- python312Packages.pglive.dist
- python312Packages.pyqtgraph
- python312Packages.pyqtgraph.dist
- python312Packages.stytra
- python312Packages.stytra.dist
- python313Packages.enamlx
- python313Packages.enamlx.dist
- python313Packages.pglive
- python313Packages.pglive.dist
- python313Packages.pyqtgraph
- python313Packages.pyqtgraph.dist
- python313Packages.stytra
- python313Packages.stytra.dist
- qradiolink
- trunk-recorder

Reviewed-by: panicgh <panicgh@users.noreply.github.com>
