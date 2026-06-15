From: "asumbek" <asumbek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Packages in `hardware.firmware` should decide whether it wants to be compressed or not
Date: Mon, 15 Jun 2026 03:35:22 +0000
Message-ID: <531862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/531862
X-GitHub-Login: asumbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Firmware compression was controlled by `hardware.firmwareCompression` option, there's nothing wrong with this since it helps to decrease sizes of big firmwares. But when it comes to text firmwares (e.g `snd-hda-intel` patch firmwares), it prevents certain kernel modules from ever successfully reading that text firmwares because it was compressed and not recognized.

To fix this, firmware packages can simply add `passthru.dontCompressFirmware = true` into it's derivation args to prevent firmware files inside that package to be compressed.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/531862
