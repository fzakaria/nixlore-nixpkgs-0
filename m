From: "tomasriveral" <tomasriveral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: license: a lot of vimPlugins have wrong license
Date: Sun, 17 May 2026 09:43:31 +0000
Message-ID: <521202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/521202
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#43716 kinda already alerted the issue.

the vim license is already in nixpkgs for a long time ([11 years](https://github.com/NixOS/nixpkgs/commit/48b7e40f0c3ab3c384090a1ca7428cdc9d0312ce))

However, a lot of vimPlugins are define as `Unfree` althought they already use this license.

ctrl+F getLicenseFromSpdxId "Vim" in [generated.nix](https://github.com/NixOS/nixpkgs/blame/nixos-unstable/pkgs/applications/editors/vim/plugins/generated.nix) shows that it is only used height times.



More over, other License than the Vim one are wrong on multiple packages.

Some examples of wrong license:
* [PreserveNoEL](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/applications/editors/vim/plugins/generated.nix#L373) is defined as Unfree althought it uses the [Vim license](https://github.com/vim-scripts/PreserveNoEOL/blob/master/noeol)
* [augment-vim](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/applications/editors/vim/plugins/generated.nix#L1299) is defined as Unfree althought it uses the [MIT License + a propretary one](https://github.com/augmentcode/augment.vim/blob/main/LICENSE.md)
* [nvim-remote-containers](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/applications/editors/vim/plugins/generated.nix#L13242) is set as Unfree althought it uses a [(modified) Mit License](https://github.com/jamestthompson3/nvim-remote-containers/blob/master/LICENSE)
* (another weird behaviour?) [CheckAttach](https://github.com/chrisbra/CheckAttach) :  [search.nixos.org](https://search.nixos.org/packages?channel=unstable&query=checkattach#show=vimPlugins.CheckAttach) shows as Vim license (Correct) but the [nixpkgs source](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/editors/vim/plugins/generated.nix#L65) shows as Unfree (not correct)
* `ack-vim` have the same issue
* `arrow-nvim` have the same issue but with GPL3
* `copilot-vim` is set as Unfree althought it uses Github [ToS](https://github.com/github/copilot.vim/blob/release/LICENSE.md)

This are just some examples. The extant of the problem is much bigger, I can't check it manually.

How can one change the license ? The top of the file says "Do not edit". Maybe this needs a change to the updater? And problably, it should be done with a script as verifying the license of the 2205 vimPlugins would take too much time manually

---
GitHub: https://github.com/NixOS/nixpkgs/issues/521202
