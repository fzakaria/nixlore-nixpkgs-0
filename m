From: "dingiso" <dingiso@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: obsidian: Window is empty
Date: Wed, 28 Oct 2026 01:04:24 +0000
Message-ID: <578970.c6457860716@nixpkgs.nixlore.dev>
In-Reply-To: <578970@nixpkgs.nixlore.dev>
References: <578970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/578970#issuecomment-6457860716
X-GitHub-Login: dingiso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 Same here (Ubuntu 24.04 + home-manager, Wayland, Intel UHD 750). Cross-testing points at the nixpkgs-built `electron_43` 43.8.3 rather than
  Obsidian or upstream Electron:

  | electron | obsidian | result |
  |---|---|---|
  | nixpkgs electron 43.7.11 | 1.14.4 / 1.14.5 | renders |
  | nixpkgs electron 43.8.3 | 1.14.4 / 1.14.5 | empty window, `renderer_init` `defineProperty` TypeError; `JSON` is undefined in the page |
  | official upstream electron v43.8.3 zip | 1.14.5 | renders |
  | nixpkgs electron_42 (42.11.18) | 1.14.5 | renders |

  GPU flags (`--disable-gpu`, `--ozone-platform=x11`, disabling Vulkan) and nixGL make no difference.

  Workaround: `pkgs.obsidian.override { electron = pkgs.electron_42; }`
