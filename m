From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tracking: Migrate from X11 to Wayland tests
Date: Wed, 26 Aug 2026 09:02:02 +0000
Message-ID: <556677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/556677
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Migrate graphical tests from X11 to Wayland where there is no explicit relation to X11 functionality.

Example migration
```
{ pkgs, ... }:
{
  name = "domination";
  [...]

  nodes.machine =
    { config, pkgs, ... }:
    {
      imports = [
        ./common/x11.nix
      ];

      services.xserver.enable = true;
      environment.systemPackages = [ pkgs.domination ];
    };

  enableOCR = true;

  testScript = ''
    machine.wait_for_x()
    [...]
    machine.execute("domination >&2 &")
    machine.wait_for_window("Menu")
    machine.wait_for_text(r"(New Game|Start Server|Load Game|Help Manual|Join Game|About|Play Online)")
    machine.screenshot("screen")
  '';
}
```
to
```
{ pkgs, ... }:
{
  name = "domination";
  meta = with pkgs.lib.maintainers; {
    maintainers = [ fgaz ];
  };
  nodes.machine =
    { config, lib, pkgs, ... }:
    {
      imports = [ ./common/wayland-cage.nix ];
      hardware.graphics.enable = true;
      services.cage.program = lib.getExe pkgs.domination;
    };
  enableOCR = true;
  testScript =
    { nodes, ... }:
    ''
      machine.wait_for_file("/run/user/${toString user.uid}/wayland-0.lock")
      [...]
      machine.wait_for_text(r"(New Game|Start Server|Load Game|Help Manual|Join Game|About|Play Online)")
      machine.screenshot("screen")
    '';
}
```

Searched for X11 tests
```
rg "common/x11" nixos/tests/ -l
```
- [ ] espanso
- [ ] mindustry
- [ ] aaaaxy
- [ ] firefoxpwa
- [ ] warzone2100
- [ ] virtualbox
- [ ] qgis
- [ ] ringboard
- [ ] intune
- [ ] vscodium
- [ ] xscreensaver
- [ ] keymap
- [ ] qownnotes
- [ ] ydotool
- [ ] vengi-tools
- [ ] i3wm
- [ ] sunshine
- [ ] oxwm
- [ ] xrdp
- [ ] emacs-daemon
- [ ] drawterm
- [ ] noto-fonts-cjk-qt-default-weight
- [ ] sdl3
- [ ] teeworlds
- [ ] openarena
- [ ] umurmur
- [ ] sfxr-qt
- [ ] firefox
- [ ] nyxt
- [ ] xss-lock
- [ ] lomiri-system-settings
- [ ] tsm-client-gui
- [ ] lomiri-calculator-app
- [ ] xautolock
- [ ] xmonad-xdg-autostart
- [ ] tuned
- [ ] e57inspector
- [ ] chromium
- [ ] armagetronad
- [ ] teleports
- [ ] tuxguitar
- [ ] veroroute
- [ ] android-translation-layer
- [ ] vscode-remote-ssh
- [ ] oku
- [ ] herbstluftwm
- [ ] signal-desktop
- [ ] omnom
- [ ] soapui
- [ ] xmonad
- [ ] lomiri-music-app
- [ ] freetube
- [ ] repath-studio
- [ ] obs-studio
- [ ] syncthing-guiPassword
- [ ] immichframe
- [ ] noto-fonts
- [ ] goupile
- [ ] pdfding-e2e
- [ ] lomiri-clock-app
- [ ] cloudcompare
- [ ] syncthing-guiPasswordFile
- [ ] lomiri-gallery-app
- [ ] mumble
- [ ] systemd
- [ ] sgt-puzzles
- [ ] libuiohook
- [ ] custom-ca
- [ ] shattered-pixel-dungeon
- [ ] tigervnc
- [ ] input-remapper
- [ ] lomiri-mediaplayer-app
- [ ] lomiri-filemanager-app
- [ ] libresprite
- [ ] xrdp-with-audio-pulseaudio
- [ ] lomiri-calendar-app
- [ ] ladybird
- [ ] musescore
- [ ] lomiri-docviewer-app
- [ ] opentabletdriver
- [ ] pt2-clone
- [ ] servo
- [ ] kaidan
- [ ] breitbandmessung
- [ ] xterm
- [ ] terminal-emulators
- [ ] shadps4
- [ ] qtile-extras
- [ ] nimdow
- [ ] zoom-us
- [ ] ft2-clone
- [ ] wmderland
- [ ] domination
- [ ] libinput
- [ ] firefox_decrypt
- [ ] morph-browser
- [ ] localsend
- [ ] galene
- [ ] lomiri-camera-app
- [ ] urn-timer
- [ ] keepassxc
- [ ] plotinus
- [ ] qtile
- [ ] installed-tests

---
GitHub: https://github.com/NixOS/nixpkgs/issues/556677
