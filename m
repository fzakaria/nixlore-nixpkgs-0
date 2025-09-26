From: "6543" <6543@obermui.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 041/100] services.hostapd: convert iwd assertion ito an warning
Date: Fri, 26 Sep 2025 09:32:06 +0000
Message-ID: <446288.patch.2cc946d89775@nixpkgs.nixlore.dev>
In-Reply-To: <446288@nixpkgs.nixlore.dev>
References: <446288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446288/commits/2cc946d89775ce58c0e10fc2ed2c7c7f9e2c2083
X-GitHub-Login: DannyDannyDanny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/modules.nix                               |   16 +-
 maintainers/maintainer-list.nix               |    6 -
 nixos/modules/services/networking/hostapd.nix |   25 +-
 nixos/modules/services/web-apps/outline.nix   |    2 +-
 .../systemd-boot/systemd-boot-builder.py      |    6 +-
 nixos/tests/all-tests.nix                     |    1 -
 nixos/tests/docker-tools-nix-shell.nix        |    2 +-
 nixos/tests/outline.nix                       |   49 +-
 .../emulators/libretro/cores/fbneo.nix        |    6 +-
 .../browsers/firefox-bin/release_sources.nix  | 1650 ++++++-------
 .../firefox/packages/firefox-esr-140.nix      |    4 +-
 .../browsers/firefox/packages/firefox.nix     |    4 +-
 pkgs/by-name/ai/airdrop-cli/package.nix       |    6 +-
 pkgs/by-name/da/dashy-ui/package.nix          |   16 +-
 pkgs/by-name/ev/evil-helix/package.nix        |    4 +-
 pkgs/by-name/fa/factoriolab/package.nix       |    4 +-
 pkgs/by-name/go/go2rtc/package.nix            |    6 +-
 pkgs/by-name/gr/grimblast/package.nix         |    6 +-
 pkgs/by-name/is/isle-portable/package.nix     |    6 +-
 pkgs/by-name/ke/keyguard/deps.json            | 2169 +++++++++--------
 pkgs/by-name/ke/keyguard/package.nix          |    6 +-
 pkgs/by-name/la/lapce/package.nix             |    6 +-
 pkgs/by-name/la/laszip_2/package.nix          |   14 +-
 .../by-name/mo/move-mount-beneath/package.nix |   16 +-
 pkgs/by-name/ne/newsboat/package.nix          |   10 +-
 pkgs/by-name/ob/oboete/package.nix            |    6 +-
 pkgs/by-name/oe/oelint-adv/package.nix        |    4 +-
 pkgs/by-name/pr/process-compose/package.nix   |   11 +-
 pkgs/by-name/py/pyrefly/package.nix           |    6 +-
 pkgs/by-name/sc/scalapack/package.nix         |   69 +-
 pkgs/by-name/sc/scalingo/package.nix          |    4 +-
 pkgs/by-name/st/stash/package.nix             |  212 +-
 pkgs/by-name/ve/verilator/package.nix         |    7 +-
 pkgs/by-name/xc/xc3sprog/package.nix          |   14 +-
 .../apps/elementary-terminal/default.nix      |    4 +-
 .../packages/setupCudaHook/setup-cuda-hook.sh |    9 +-
 .../interpreters/spidermonkey/140.nix         |    4 +-
 pkgs/development/misc/h3/default.nix          |    4 +-
 .../aiohttp-client-cache/default.nix          |    4 +-
 .../python-modules/aranet4/default.nix        |   10 -
 .../python-modules/arch/default.nix           |    4 +-
 .../python-modules/authlib/default.nix        |    4 +-
 .../python-modules/bleak/default.nix          |    4 +-
 .../bluetooth-adapters/default.nix            |    6 +-
 .../python-modules/boto3-stubs/default.nix    |    4 +-
 .../python-modules/daphne/default.nix         |   24 +-
 .../python-modules/dashscope/default.nix      |    4 +-
 .../python-modules/mypy-boto3/default.nix     |   12 +-
 .../python-modules/pyais/default.nix          |    8 -
 .../python-modules/safety-schemas/default.nix |    4 +-
 .../python-modules/safety/default.nix         |    4 +-
 .../tree-sitter-language-pack/default.nix     |   26 +-
 pkgs/servers/web-apps/outline/default.nix     |    6 +-
 53 files changed, 2279 insertions(+), 2239 deletions(-)

[nixlore: this patch is 389031 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/lib/modules.nix b/lib/modules.nix
diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
diff --git a/nixos/modules/services/networking/hostapd.nix b/nixos/modules/services/networking/hostapd.nix
diff --git a/nixos/modules/services/web-apps/outline.nix b/nixos/modules/services/web-apps/outline.nix
diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
diff --git a/nixos/tests/docker-tools-nix-shell.nix b/nixos/tests/docker-tools-nix-shell.nix
diff --git a/nixos/tests/outline.nix b/nixos/tests/outline.nix
diff --git a/pkgs/applications/emulators/libretro/cores/fbneo.nix b/pkgs/applications/emulators/libretro/cores/fbneo.nix
diff --git a/pkgs/applications/networking/browsers/firefox-bin/release_sources.nix b/pkgs/applications/networking/browsers/firefox-bin/release_sources.nix
diff --git a/pkgs/applications/networking/browsers/firefox/packages/firefox-esr-140.nix b/pkgs/applications/networking/browsers/firefox/packages/firefox-esr-140.nix
diff --git a/pkgs/applications/networking/browsers/firefox/packages/firefox.nix b/pkgs/applications/networking/browsers/firefox/packages/firefox.nix
diff --git a/pkgs/by-name/ai/airdrop-cli/package.nix b/pkgs/by-name/ai/airdrop-cli/package.nix
diff --git a/pkgs/by-name/da/dashy-ui/package.nix b/pkgs/by-name/da/dashy-ui/package.nix
diff --git a/pkgs/by-name/ev/evil-helix/package.nix b/pkgs/by-name/ev/evil-helix/package.nix
diff --git a/pkgs/by-name/fa/factoriolab/package.nix b/pkgs/by-name/fa/factoriolab/package.nix
diff --git a/pkgs/by-name/go/go2rtc/package.nix b/pkgs/by-name/go/go2rtc/package.nix
diff --git a/pkgs/by-name/gr/grimblast/package.nix b/pkgs/by-name/gr/grimblast/package.nix
diff --git a/pkgs/by-name/is/isle-portable/package.nix b/pkgs/by-name/is/isle-portable/package.nix
diff --git a/pkgs/by-name/ke/keyguard/deps.json b/pkgs/by-name/ke/keyguard/deps.json
diff --git a/pkgs/by-name/ke/keyguard/package.nix b/pkgs/by-name/ke/keyguard/package.nix
diff --git a/pkgs/by-name/la/lapce/package.nix b/pkgs/by-name/la/lapce/package.nix
diff --git a/pkgs/by-name/la/laszip_2/package.nix b/pkgs/by-name/la/laszip_2/package.nix
diff --git a/pkgs/by-name/mo/move-mount-beneath/package.nix b/pkgs/by-name/mo/move-mount-beneath/package.nix
diff --git a/pkgs/by-name/ne/newsboat/package.nix b/pkgs/by-name/ne/newsboat/package.nix
diff --git a/pkgs/by-name/ob/oboete/package.nix b/pkgs/by-name/ob/oboete/package.nix
diff --git a/pkgs/by-name/oe/oelint-adv/package.nix b/pkgs/by-name/oe/oelint-adv/package.nix
diff --git a/pkgs/by-name/pr/process-compose/package.nix b/pkgs/by-name/pr/process-compose/package.nix
diff --git a/pkgs/by-name/py/pyrefly/package.nix b/pkgs/by-name/py/pyrefly/package.nix
diff --git a/pkgs/by-name/sc/scalapack/package.nix b/pkgs/by-name/sc/scalapack/package.nix
diff --git a/pkgs/by-name/sc/scalingo/package.nix b/pkgs/by-name/sc/scalingo/package.nix
diff --git a/pkgs/by-name/st/stash/package.nix b/pkgs/by-name/st/stash/package.nix
diff --git a/pkgs/by-name/ve/verilator/package.nix b/pkgs/by-name/ve/verilator/package.nix
diff --git a/pkgs/by-name/xc/xc3sprog/package.nix b/pkgs/by-name/xc/xc3sprog/package.nix
diff --git a/pkgs/desktops/pantheon/apps/elementary-terminal/default.nix b/pkgs/desktops/pantheon/apps/elementary-terminal/default.nix
diff --git a/pkgs/development/cuda-modules/packages/setupCudaHook/setup-cuda-hook.sh b/pkgs/development/cuda-modules/packages/setupCudaHook/setup-cuda-hook.sh
diff --git a/pkgs/development/interpreters/spidermonkey/140.nix b/pkgs/development/interpreters/spidermonkey/140.nix
diff --git a/pkgs/development/misc/h3/default.nix b/pkgs/development/misc/h3/default.nix
diff --git a/pkgs/development/python-modules/aiohttp-client-cache/default.nix b/pkgs/development/python-modules/aiohttp-client-cache/default.nix
diff --git a/pkgs/development/python-modules/aranet4/default.nix b/pkgs/development/python-modules/aranet4/default.nix
diff --git a/pkgs/development/python-modules/arch/default.nix b/pkgs/development/python-modules/arch/default.nix
diff --git a/pkgs/development/python-modules/authlib/default.nix b/pkgs/development/python-modules/authlib/default.nix
diff --git a/pkgs/development/python-modules/bleak/default.nix b/pkgs/development/python-modules/bleak/default.nix
diff --git a/pkgs/development/python-modules/bluetooth-adapters/default.nix b/pkgs/development/python-modules/bluetooth-adapters/default.nix
diff --git a/pkgs/development/python-modules/boto3-stubs/default.nix b/pkgs/development/python-modules/boto3-stubs/default.nix
diff --git a/pkgs/development/python-modules/daphne/default.nix b/pkgs/development/python-modules/daphne/default.nix
diff --git a/pkgs/development/python-modules/dashscope/default.nix b/pkgs/development/python-modules/dashscope/default.nix
diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
diff --git a/pkgs/development/python-modules/pyais/default.nix b/pkgs/development/python-modules/pyais/default.nix
diff --git a/pkgs/development/python-modules/safety-schemas/default.nix b/pkgs/development/python-modules/safety-schemas/default.nix
diff --git a/pkgs/development/python-modules/safety/default.nix b/pkgs/development/python-modules/safety/default.nix
diff --git a/pkgs/development/python-modules/tree-sitter-language-pack/default.nix b/pkgs/development/python-modules/tree-sitter-language-pack/default.nix
diff --git a/pkgs/servers/web-apps/outline/default.nix b/pkgs/servers/web-apps/outline/default.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/2cc946d89775ce58c0e10fc2ed2c7c7f9e2c2083.patch
