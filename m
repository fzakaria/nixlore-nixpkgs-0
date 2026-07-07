From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fetchPnpmDeps: fix changed hashes due to sqlite bump by reverting to old format
Date: Tue, 07 Jul 2026 11:35:48 +0000
Message-ID: <538919.c4903329271@nixpkgs.nixlore.dev>
In-Reply-To: <538919@nixpkgs.nixlore.dev>
References: <538919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538919#issuecomment-4903329271
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now I bumped `fethcerVersion` 3 to 4 for these paths, removed support for 3 and dropped the related test:

```console
nixpkgs ❯ rg 'pnpm_11,|pnpm,' $(rg 'fetcherVersion = 3' -l) -l
pkgs/development/tools/continuous-integration/woodpecker/webui.nix
pkgs/by-name/sp/sparkle/package.nix
pkgs/by-name/fo/folo/package.nix
pkgs/by-name/au/authelia/web.nix
pkgs/build-support/node/fetch-pnpm-deps/default.nix
pkgs/by-name/el/element-desktop/package.nix
pkgs/by-name/el/element-web-unwrapped/package.nix
pkgs/servers/home-assistant/custom-lovelace-modules/atomic-calendar-revive/package.nix
pkgs/by-name/mu/murmure/package.nix
pkgs/by-name/ir/ironcalc/nodejs.nix
pkgs/by-name/gi/gitbutler/package.nix
pkgs/test/pnpm/pnpm_11_v3/default.nix
doc/languages-frameworks/javascript.section.md
pkgs/by-name/ch/chiri/package.nix
pkgs/development/tools/language-servers/ansible-language-server/default.nix
```
