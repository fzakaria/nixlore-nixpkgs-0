From: "stealthcode" <stealthcode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_rns:_rnodeconf_fails_to_flash_six_board_types_=E2=80=94_Unb?= =?utf-8?q?oundLocalError_on_'flasher'?=
Date: Mon, 02 Nov 2026 00:19:48 +0000
Message-ID: <566575.c6566075880@nixpkgs.nixlore.dev>
In-Reply-To: <566575@nixpkgs.nixlore.dev>
References: <566575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/566575#issuecomment-6566075880
X-GitHub-Login: stealthcode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still reproducible on unstable: NixOS `26.11.20261020.02c087f`, `python3Packages.rns` 1.5.7 (`rnodeconf 2.5.0`). It failed the same way on a LilyGO T-Beam Supreme 850–950 MHz with firmware
  1.86.

  The bug has carried over from 1.2.9 to 1.5.7. [`unvendor-esptool.patch` at
  `02c087f`](https://github.com/NixOS/nixpkgs/blob/02c087f3fe673c9e317f206a627cb6b910336dbe/pkgs/development/python-modules/rns/unvendor-esptool.patch) still has no hunks for the six
  affected firmware files. Its `t3s3` hunk only covers plain `t3s3.zip`, not the `_sx127x` or `_sx1280_pa` variants.
