From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pnpm: 11.15.0 -> 11.16.0
Date: Fri, 24 Jul 2026 16:38:56 +0000
Message-ID: <543908.c5072116753@nixpkgs.nixlore.dev>
In-Reply-To: <543908@nixpkgs.nixlore.dev>
References: <543908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543908#issuecomment-5072116753
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 543908`
Commit: `d5f13bd4cd23ef2b1d345372e65c98ccd60233e1`

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- element-desktop
- element-web (element-web-unwrapped)
- rustfs

  :white_check_mark: 67 packages built:

- ansible-language-server
- aonsoku
- astro-language-server
- authelia
- autobrr
- backrest
- bichon
- chiri
- clash-verge-rev
- deadlock-mod-manager
- emmet-language-server
- feishin
- feishin-web
- folo
- gitea
- home-assistant-custom-lovelace-modules.atomic-calendar-revive
- home-assistant-custom-lovelace-modules.weather-forecast-card
- immich
- immich-cli
- it-tools
- kulala-fmt
- lemmy-ui
- lessc
- matrix-authentication-service
- misskey
- murmure
- nezha
- nezha-theme-user
- openlist
- openspec
- papra
- pear-desktop
- pgrok
- pnpm
- prometheus
- qui
- readest
- rmfakecloud
- signal-desktop
- siyuan
- sketchybar-app-font
- sone
- sparkle
- stylelint-lsp
- styx
- tabby-agent
- taler-challenger
- taler-mdb
- taler-merchant
- taler-sync
- taler-wallet-core
- taze
- tests.pnpm.opencloud.idp-web
- tests.pnpm.opencloud.web
- tests.pnpm.pnpm-workspaces.legacy
- tests.pnpm.pnpm-workspaces.structured
- tests.pnpm.pnpm_11_v4
- tinyauth
- tranquil-pds-frontend
- vesktop
- vimPlugins.nvim-vtsls
- vtsls
- vue-language-server
- woodpecker-server
- wox
- your_spotify
- zulip

---

rustfs
<pre>
thread &#x27;storage::concurrent_get_object_test::tests::test_advanced_buffer_size_uses_expected_bounds&#x27; (23749) panicked at rustfs/src/storage/concurrent_get_object_test.rs:113:9:
assertion failed: sequential &gt;= random
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

---- storage::concurrent_get_object_test::tests::test_concurrent_request_tracking stdout ----

thread &#x27;storage::concurrent_get_object_test::tests::test_concurrent_request_tracking&#x27; (23752) panicked at rustfs/src/storage/concurrent_get_object_test.rs:44:9:
assertion `left == right` failed
  left: 2
 right: 3

failures:
    storage::concurrent_get_object_test::tests::test_advanced_buffer_size_uses_expected_bounds
    storage::concurrent_get_object_test::tests::test_concurrent_request_tracking

test result: FAILED. 2294 passed; 2 failed; 52 ignored; 0 measured; 8 filtered out; finished in 2.60s

error: test failed, to rerun pass `-p rustfs --lib`</pre>

I killed it before the failing builds could finish, previously `rustfs` didn't build for me but built on Hydra, `element-web` built on another machine.
