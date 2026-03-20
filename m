From: "OldUser101" <OldUser101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noctalia-shell: 4.6.7 -> 4.7.1
Date: Fri, 20 Mar 2026 22:58:41 +0000
Message-ID: <501377.c4101362044@nixpkgs.nixlore.dev>
In-Reply-To: <501377@nixpkgs.nixlore.dev>
References: <501377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501377#issuecomment-4101362044
X-GitHub-Login: OldUser101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > > Audio: Native Pipewire spectrum (no external Cava needed)
> > > 
> > > 
> > > Are we depending on cava anywhere and if so can we drop it?
> > 
> > 
> > It's still referenced in some source files upstream, though it seems to work fine without it. I'll leave the option present, but disabled by default.
> 
> These are just leftovers, someone should open an upstream PR removing them, we can safety drop cava.
> 
> ```
> nix/package.nix
> 6:    cava
> 24:  cava,
> 
> Scripts/bash/template-apply.sh
> 7:    echo "Usage: $0 {kitty|ghostty|foot|alacritty|wezterm|fuzzel|walker|pywalfox|cava|yazi|labwc|niri|hyprland|sway|scroll|mango|btop|zathura} [dark|light]" >&2
> 222:cava)
> 223:    CONFIG_FILE="$HOME/.config/cava/config"
> 250:        # Reload cava if it's running, but only if it's not using stdin config
> 251:        if pgrep -f cava >/dev/null; then
> 252:            # Check if Cava is running with -p /dev/stdin (standalone cava)
> 253:            if ! pgrep -af cava | grep -q -- "-p.*stdin"; then
> 254:                pkill -USR1 cava
> 258:        echo "Error: cava config file not found at $CONFIG_FILE" >&2
> 
> CREDITS.md
> 25:- **[Cava](https://github.com/karlstav/cava)** - Audio visualizer component
> 
> Commons/Migrations/Migration57.qml
> 7:    logger.i("Settings", "Migrating settings to v57 (cavaFrameRate -> spectrumFrameRate)");
> 9:    if (rawJson && rawJson.audio && rawJson.audio.cavaFrameRate !== undefined) {
> 10:      adapter.audio.spectrumFrameRate = rawJson.audio.cavaFrameRate;
> 11:      logger.i("Settings", "Migrated cavaFrameRate:", rawJson.audio.cavaFrameRate, "-> spectrumFrameRate");
> 
> Commons/Migrations/Migration40.qml
> 7:  readonly property var templateIds: ["gtk", "qt", "kcolorscheme", "alacritty", "kitty", "ghostty", "foot", "wezterm", "fuzzel", "discord", "pywalfox", "vicinae", "walker", "code", "spicetify", "telegram", "cava", "yazi", "emacs", "niri", "hyprland", "mango", "zed", "helix", "zenBrowser"]
> 
> Services/Theming/TemplateRegistry.qml
> 292:      "id": "cava",
> 295:      "input": "cava.ini",
> 298:          "path": "~/.config/cava/themes/noctalia"
> 301:      "postProcess": () => `${templateApplyScript} cava`
> ```

Done.
