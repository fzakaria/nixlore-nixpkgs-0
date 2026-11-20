From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pnpm_*: various updates
Date: Fri, 20 Nov 2026 21:23:03 +0000
Message-ID: <569968.c7050950500@nixpkgs.nixlore.dev>
In-Reply-To: <569968@nixpkgs.nixlore.dev>
References: <569968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569968#issuecomment-7050950500
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have checked out the latest commit here and applied the following patch on top to actually test ALL pnpmDeps attributes:
```patch
commit b74cfaf8558f1ff1db2e8b41894f9bd254aa165b (HEAD -> pr/569968)
Author: Sefa Eyeoglu <foo@foo.bar>
Date:   Thu Nov 19 20:34:14 2026 +0000

    a

diff --git a/pkgs/build-support/node/fetch-pnpm-deps/default.nix b/pkgs/build-support/node/fetch-pnpm-deps/default.nix
index f46bbd9ea919..2547e72f4430 100644
--- a/pkgs/build-support/node/fetch-pnpm-deps/default.nix
+++ b/pkgs/build-support/node/fetch-pnpm-deps/default.nix
@@ -12,6 +12,7 @@
   writableTmpDirAsHomeHook,
   yq,
   zstd,
+  testers,
 }:
 let
   pnpmLatest = pnpm;
@@ -23,7 +24,7 @@ let
   ];
 in
 {
-  fetchPnpmDeps = lib.makeOverridable (
+  fetchPnpmDeps = testers.invalidateFetcherByDrvHash (lib.makeOverridable (
     {
       hash ? "",
       pname,
@@ -261,7 +262,7 @@ in
         // hash'
       )
     )
-  );
+  ));
 
   pnpmConfigHook = makeSetupHook {
     name = "pnpm-config-hook";
```
yay *only* 10% are failing!!!!

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review --skip-package-regex electron`
Commit: `b74cfaf8558f1ff1db2e8b41894f9bd254aa165b`

---
### `x86_64-linux`

  ⏩ 14 packages marked as broken and skipped:

- deltachat-tauri
- haskellPackages.cut-the-crap
- python313Packages.gradio
- python313Packages.gradio-client
- python313Packages.gradio-pdf
- python313Packages.hf-gradio
- python313Packages.smolagents
- python313Packages.txtai
- python314Packages.gradio
- python314Packages.gradio-client
- python314Packages.gradio-pdf
- python314Packages.hf-gradio
- python314Packages.smolagents
- python314Packages.txtai

  ⏩ 2 packages blacklisted:

- tests.writers.bin.js
- tests.writers.simple.js

  ❌ 40 packages failed to build:

- bash-language-server
- apify-cli
- aonsoku
- clash-verge-rev
- cspell
- deadlock-mod-manager-cef
- aurral
- elk
- castero
- gitify
- gradient-frontend
- inngest
- froide-govplan
- karakeep
- froide
- microsoft-rush
- misskey
- mealie
- n8n
- obliteratus
- project-graph
- python313Packages.django-filingcabinet
- python314Packages.django-filingcabinet
- readest
- rsshub
- shiru
- splayer-next
- rembg
- heroic-unwrapped
- umami
- vencord
- vencord-web-extension
- vikunja
- vikunja-desktop
- vesktop
- vue-language-server
- webcord-vencord
- grimmory
- heroic
- t3code

  ✅ 405 packages built:

- agent-browser
- authelia
- autobrr
- bichon
- argocd
- autoprefixer
- artalk
- akkoma-fe
- bumpp
- apache-answer
- ansible-language-server
- astro-language-server
- cdktn-cli
- cdxgen
- cf
- changelogen
- bluesky-pds
- bat-extras.prettybat
- backrest
- bilibili-tui
- claude-code-router
- cliamp
- apache-airflow
- codex-security
- concurrently
- catt
- context7-mcp
- conventional-changelog-cli
- ctx7
- cc-switch
- deadlock-mod-manager
- ani-cli
- deepseek-harness
- delfin
- chiri
- dep-scan
- curseradio
- cplay-ng
- dmlive
- dokieli
- dotagents
- documenso
- element-call
- dorion
- element-web (element-web-unwrapped)
- annot
- emerald-legacy-launcher-unwrapped
- emmet-language-server
- equicord
- discourse
- excalidraw-cli
- fedistar
- celluloid
- feishin-web
- ff2mpv
- ff2mpv-go
- filebrowser
- element-desktop
- firecrawl-cli
- discourseAllPlugins
- firecrawl-mcp
- firezone-server (firezone-server-domain)
- feishin
- firezone-gui-client
- firezone-server-web
- flood
- firezone-server-api
- fmd-server
- bluebubbles
- gale
- gallery-dl
- ghost-cli
- folo
- git-bug
- ghostfolio
- gitbeaker-cli
- freetube
- gitea
- goaway
- gonic
- goose-desktop
- gophertube
- gpodder
- gitbutler
- gtk-pipe-viewer
- gui-for-singbox
- grimoire-deadlock
- bookorbit
- haruna
- headplane
- helixnotes
- cine
- emerald-legacy-launcher
- hister
- home-assistant-custom-lovelace-modules.atomic-calendar-revive
- home-assistant-custom-lovelace-modules.custom-sidebar
- home-assistant-custom-lovelace-modules.kiosk-mode
- home-assistant-custom-lovelace-modules.lovelace-expander-card
- home-assistant-custom-lovelace-modules.weather-forecast-card
- home-assistant-matter-hub
- homebox
- homepage-dashboard
- clapper
- headlines
- homer
- image_optim
- hypnotix
- immich-cli
- invidtui
- it-tools
- iptvnator
- jellyfin-tui
- clapper-enhancers
- jellyfin-mpv-shim
- jxscout
- katex
- jftui
- jellytui
- kdePackages.audiotube
- kftray
- klipperscreen
- kodi-cli
- kodiPackages.sendtokodi
- kopuz
- kulala-fmt
- kikoplay
- lemmy-ui
- lessc
- legcord
- linkwarden
- linux-wallpaperengine
- kdePackages.plasmatube
- losange
- lollypop
- matrix-authentication-service
- matrix-hookshot
- mcpc
- mcporter
- kdePackages.kalarm
- memento
- memos
- immich
- mesh-llm
- metacubexd
- meshtastic-web
- mgrep
- minitube
- marktext
- mo-viewer
- mkchromecast
- auto-editor
- monophony
- moodle-dl
- moonfire-nvr
- modrinth-app-unwrapped
- moonlight
- mopidy-youtube (mopidyPackages.mopidy-youtube)
- mpc-qt
- mpv
- mpv-handler
- mpvScripts.mpv-playlistmanager
- mpvpaper
- n8n-nodes-evolution-api
- mov-cli
- murmure
- netbird
- netbird-combined
- netbird-management
- netbird-proxy
- netbird-relay
- netbird-signal
- netbird-upload
- netbird-ui
- nezha-theme-user
- ni
- nrm
- nezha
- liquidsoap
- obsidian-headless
- openlist
- esphome-device-builder
- openspec
- opentofu-mcp-server
- overlayed
- oxlint
- oxfmt
- papra
- parabolic
- en-croissant
- parca
- parrot
- pear-desktop
- peertube
- pgrok
- photoqt
- picgo
- nixpkgs-openjdk-updater
- pipe-viewer
- piped
- pinchflat-ngx
- persepolis
- play-with-mpv
- pipeline
- pnpm (pnpm_12)
- pnpm-fixup-state-db
- pnpm_10
- pnpm_11
- pocket-id
- plex-mpv-shim
- podman-desktop
- postcss
- prettier
- porn-vault
- prettier-plugin-tailwindcss
- prisma_6
- prisma_7
- prometheus
- pyright
- codechecker-unwrapped
- python313Packages.bgutil-ytdlp-pot-provider
- python313Packages.beets-ytimport
- pawn-appetit
- openbao
- python313Packages.mpv
- codechecker
- python313Packages.python-mpv-jsonipc
- python313Packages.optuna-dashboard
- deltachat-desktop
- python313Packages.shacl2code
- python313Packages.trailbase
- python313Packages.tubeup
- etherpad-lite
- python313Packages.yark
- python313Packages.yt-dlp
- python313Packages.yt-dlp-ejs
- python313Packages.yt-dlp-light
- python313Packages.types-lxml
- python314Packages.beets-ytimport
- python314Packages.bgutil-ytdlp-pot-provider
- python314Packages.docx2python
- previewqt
- python314Packages.mpv
- iocsearcher
- python314Packages.python-mpv-jsonipc
- python314Packages.shacl2code
- python314Packages.nexusrpc
- python314Packages.trailbase
- python314Packages.tubeup
- python314Packages.spdx-python-model
- python314Packages.types-lxml
- python314Packages.yark
- python314Packages.yt-dlp
- python314Packages.yt-dlp-ejs
- python314Packages.yt-dlp-light
- python313Packages.spdx-python-model
- qimgv
- python313Packages.nexusrpc
- qtgreet
- qui
- radiance-vj
- radio-cli
- radioboat
- qwen-code
- remark42
- python313Packages.temporalio
- quantframe
- rmfakecloud
- rolldown
- rquickshare
- rustfs
- rayburst
- sable (sable-unwrapped)
- renovate
- r2modman
- seerr
- satisfactorymodmanager
- serve
- sftool-gui
- shadcn
- session-desktop
- shelter
- shira
- shoko-webui
- shopify-cli
- signal-desktop
- scdl
- sharedown
- sing-box-dashboard
- sketchybar-app-font
- siyuan
- skills
- slidev-cli
- somafm-cli
- sone
- sparkle
- spotdl
- spotiflac
- sql-formatter
- stash
- stoat-desktop
- stremio-linux-shell
- stylelint-lsp
- slimevr
- sub-store
- styx
- sub-store-frontend
- svelte-check
- svgo
- svelte-language-server
- hydrus
- synchrony
- svp
- switchfin
- syncyomi
- tabby-agent
- szurubooru.server
- tabularis
- tailwindcss-language-server
- simple-live-app
- modrinth-app
- taler-wallet-core
- tartube
- python314Packages.iocsearcher
- taze
- teleport (teleport_18)
- tdarr
- tests.pnpm.opencloud.idp-web
- tests.pnpm.opencloud.web
- tests.pnpm.pnpm-empty-lockfile
- tests.pnpm.pnpm-fixup-state-db
- tests.pnpm.pnpm-workspaces.legacy
- tests.pnpm.pnpm-workspaces.structured
- tests.pnpm.pnpm_11_v4
- tests.pnpm.pnpm_12_v4
- tests.pnpm.pnpm_12_v5
- tests.pnpm.pnpm_12_v5_gvs
- texlyre
- pitchfork
- textlint
- textlint-rule-preset-ai-words-ja
- tinyauth
- tplay
- trailbase
- tranquil-pds-frontend
- tsx
- ttnn-visualizer
- tuba
- turborepo-remote-cache
- tinymediamanager
- typescript-language-server
- typespec
- upbrr
- varia
- sbom-cve-check
- video-downloader
- vidcutter
- tests.home-assistant-components.media_extractor
- python313Packages.docx2python
- python314Packages.temporalio
- vitejs
- vscode-extensions.eamodio.gitlens
- voicevox
- vscode-extensions.oxc.oxc-vscode
- vscode-extensions.rooveterinaryinc.roo-cline
- vtsls
- vivliostyle
- python313Packages.iocsearcher
- wealthfolio
- vscode-extensions.ms-python.vscode-pylance
- weaver
- vimPlugins.nvim-vtsls
- woodpecker-server
- vimPlugins.typescript-tools-nvim
- wox
- vrcvideocacher
- wrangler
- yoinks
- yewtube
- youtube-tui
- yt-dlp
- yt-dlp-light
- webeep-sync
- ytcc
- your_spotify
- ytdl-sub
- ytmdl
- ytui-music
- ytdownloader
- zashboard
- zenn-cli
- zigbee2mqtt
- zulip
- ytfzf
- zammad
- music-assistant
- wtwitch
- taler-merchant
- taler-challenger
- waypaper-engine
- paperless-ngx
- taler-sync
- taler-mdb
- twemoji-color-font-src
- zipline
- wealthfolio-server
