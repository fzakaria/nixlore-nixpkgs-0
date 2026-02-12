From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nodePackages package set removal
Date: Thu, 12 Feb 2026 23:55:55 +0000
Message-ID: <489959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/489959
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `nodePackages` package set has been deprecated and people have worked on trimming its contents for years now.

The reason is that node2nix is unmaintained and we have proper builders for npm, yarn and pnpm for a while now.

The following consumers are preventing the removal of its last 10 members:

- [x] prettier (documentation refers to package set and dead package `nodePackages.prettier-plugin-toml`) @l0b0, @S0AndS0 
	- https://github.com/NixOS/nixpkgs/pull/490344
- [x] mpv-cheatsheet (`nodePackages.browserify`) @ambroisie 
  - https://github.com/NixOS/nixpkgs/pull/490264
- [x] idmail (`nodePackages."@tailwindcss/*"`) @oddlama @PatrickDaG 
	- https://github.com/NixOS/nixpkgs/issues/490352
- [x] osmtogeojson (`nodePackages.browserify`) @ThibautMarty 
  - #493040
- [x] amp-cli (update script refers to `nodePackages.npm`) @keegancsmith @burmudar 
  - https://github.com/NixOS/nixpkgs/pull/490034
- [x] vscode-extension-update (`nodePackages.semver` in update script) @wetrustinprize @JeffLabonte @JohnRTitor @bobby285271 @eadwu
  - #494542
- [x] `js` writer test (`nodePackages.semver`) introduced by @Lassulus 
	- #495566
- [x] vim nodePackagePlugins (`nodePackages.coc-go` and `nodePackages.coc-tsserver`) @khaneliman 
  - https://github.com/NixOS/nixpkgs/pull/489984 
  - #490476
- [x] haskellPackages.tailwind (`nodePackages."@tailwind/*"`) @maralorn in emanote init
  - https://github.com/NixOS/nixpkgs/pull/489965

Please repackage these packages in terms of our in-tree Node.js build infrastructure asap. The alternative is to remove them, but please take care of that yourself.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/489959
