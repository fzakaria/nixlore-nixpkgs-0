From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pnpm_10: 10.29.2 -> 10.30.3
Date: Sun, 08 Mar 2026 00:33:34 +0000
Message-ID: <497702.c4017749524@nixpkgs.nixlore.dev>
In-Reply-To: <497702@nixpkgs.nixlore.dev>
References: <497702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497702#issuecomment-4017749524
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To check which packages contain electron-build, I used this script which builds (almost) all of the packages' `src` from a previous pnpm bump eval and greps for electron-builder in package.json and pnpm-lock.json:
```bash
# packages taken from https://github.com/NixOS/nixpkgs/pull/494320's compare, modified a bit
# - removed vscode extensions, dropped packages
# - removed mpv related packages, assuming electron is not involved
# - removed failing packages that likely don't have a GUI
packages="adl ani-cli anime-downloader apache-airflow apache-answer astro-language-server authelia auto-editor bash-language-server bilibili-tui bluebubbles bluebubbles.debug bluebubbles.pubcache botamusique bumpp castero catt cdxgen celluloid changelogen clapper clapper-enhancers claude-code-router clipgrab concurrently conventional-changelog-cli cplay-ng cspell curseradio delfin dep-scan dmlive documenso dra-cla e-search en-croissant equicord fedistar feishin ff2mpv ff2mpv-go filebrowser folo froide froide-govplan gale gallery-dl ghostfolio gitbutler gitea gitea.data gitify gitlab-duo gonic gophertube gpodder gtk-pipe-viewer gtk-pipe-viewer.devdoc haruna haskellPackages.tailwind haskellPackages.tailwind.doc heroic-unwrapped home-assistant-custom-lovelace-modules.custom-sidebar homepage-dashboard homer hydrus hydrus.doc hypnotix immich immich-cli invidtui jellyfin-mpv-shim jellyfin-tui jellytui jftui kdePackages.audiotube kdePackages.audiotube.debug kdePackages.audiotube.dev kdePackages.audiotube.devtools kdePackages.kalarm kdePackages.kalarm.debug kdePackages.kalarm.dev kdePackages.kalarm.devtools kdePackages.plasmatube kdePackages.plasmatube.debug kdePackages.plasmatube.dev kdePackages.plasmatube.devtools kikoplay klipperscreen kodiPackages.sendtokodi legcord linkwarden linux-wallpaperengine liquidsoap lollypop memento memos metacubexd mgrep minitube mkchromecast monophony moodle-dl moonlight mopidy-youtube mopidyPackages.mopidy-youtube mov-cli mpc-qt mpv-handler mpvScripts.mpv-playlistmanager mpvpaper n8n ni nrm oxfmt paperless-ngx parabolic parrot pear-desktop peertube peertube.cli peertube.runner persepolis photoqt pinchflat pipe-viewer pipe-viewer.devdoc pipeline plex-mpv-shim pocket-id podman-desktop postcss previewqt prisma_6 prisma_7 python313Packages.bgutil-ytdlp-pot-provider python313Packages.django-filingcabinet python313Packages.gradio python313Packages.gradio-client python313Packages.gradio-pdf python313Packages.mpv python313Packages.smolagents python313Packages.tubeup python313Packages.txtai python313Packages.yark python313Packages.yt-dlp-ejs python314Packages.bgutil-ytdlp-pot-provider python314Packages.gradio python314Packages.gradio-client python314Packages.gradio-pdf python314Packages.mpv python314Packages.smolagents python314Packages.tubeup python314Packages.txtai python314Packages.yark python314Packages.yt-dlp python314Packages.yt-dlp-ejs python314Packages.yt-dlp-light qimgv qtgreet radiance-vj radio-cli radioboat rembg renovate sftool-gui sharedown sharkey shira shoko-webui shopify-cli signal-desktop simple-live-app simple-live-app.debug simple-live-app.pubcache slidev-cli somafm-cli splayer spotdl sub-store sub-store-frontend subtitleedit svelte-check svelte-language-server switchfin tartube-yt-dlp teleport teleport_17 tests.home-assistant-component-tests.media_extractor tomato-c tsx tuba turborepo-remote-cache typespec umami varia vencord vencord-web-extension vesktop vidcutter video-downloader vikunja vikunja-desktop voicevox vue-language-server webcord-vencord woodpecker-server wtwitch yewtube youtube-tui yt-dlp yt-dlp-light ytcc ytdl-sub ytdownloader ytfzf ytmdl ytui-music zenn-cli zipline zulip"

# build each package's src in parallel
mkdir sources
for package in $packages; do
  bash -c "nix build -f ~/nixpkgs $package.src --out-link sources/$package || echo failed to get source for $package" &
  sleep 0.1
done

# there are mostly directories and some .tar.gz files, inside them there are no pnpm packages

# check for packages with electron-builder
for file in sources/*; do
    # Check if file is a symlink (-L) and if it points to a directory (-d)
    if [ -L "$file" ] && [ -d "$file" ]; then
        # Search for "electron-builder" inside specific files recursively
        rg "electron-builder" "$file" --glob "package.json" --glob "pnpm-lock.yaml" -q && echo $file
    fi
done
```

Detected packages:
- e-search
- feishin
- folo
- gitify
- heroic-unwrapped
- legcord
- pear-desktop
- podman-desktop
- ~~sharedown~~: it's `yt-dlp` -> `python3Packages.yt-dlp-ejs` dependency uses pnpm, doesn't have `electron-builder`
- signal-desktop
- splayer
- teleport
- teleport_17
- teleport.client
- vesktop
- vikunja
- vikunja-desktop
- voicevox
- ~~ytdownloader~~: it's `yt-dlp` -> `python3Packages.yt-dlp-ejs` dependency uses pnpm, doesn't have `electron-builder`
- zulip

I'm not sure how to make this easier on out-of-tree packages that use electron-builder.
