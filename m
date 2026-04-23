From: "notaclementine" <notaclementine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: plezy: Invisible Font on Asahi-NixOS
Date: Thu, 23 Apr 2026 19:59:45 +0000
Message-ID: <512891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/512891
X-GitHub-Login: notaclementine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Plezy renders completely invisible text on my NixOS.

I attempted to fix this upstream by submitting a PR [here](https://github.com/edde746/plezy/pull/906) but I was told it's an environmental issue. It did however partially fix the issue so it may provide a clue.

This does NOT affect subtitles.

### Steps to reproduce

1. Install `plezy` on NixOS.
2. Launch the application.
3. Observe that all standard text and settings headers are invisible.

### What I've Tried (System Configuration)
Upstream advised to install Roboto however, even with Roboto and monospace fonts installed and set as the default in my `configuration.nix`, the Plezy binary still renders invisible text:
```nix
  fonts = {
    fontconfig = {
      enable = true;
      defaultFonts = {
        sansSerif = [ "Roboto" ];
        monospace = [ "Roboto Mono" ];
      };
    };

    packages = with pkgs; [
      noto-fonts
      noto-fonts-cjk-sans
      noto-fonts-color-emoji
      liberation_ttf
      roboto
      ubuntu-classic
      nerd-fonts.jetbrains-mono
    ];

    enableDefaultPackages = true;
    fontDir.enable = true;
  };
```
### Expected behaviour

I am supposed to be able to see font.

### Screenshots

https://github.com/user-attachments/assets/1a7df91f-93a4-4cd3-8842-a1acf8540e30

https://github.com/user-attachments/assets/b436715a-dd5e-4285-8b80-b706f735cb9d

### Relevant log output
```console
(com.edde746.plezy:15039): Atk-CRITICAL **: 21:53:38.627: atk_socket_embed: assertion 'plug_id != NULL' failed
** Message: 21:53:38.628: MPRIS interface initialized successfully
Gdk-Message: 21:53:38.644: Unable to load  from the cursor theme
[I]  Plezy v1.30.0+62
[I]  GamepadService: Starting on linux
[I]  GamepadService: Found 0 gamepad(s)
[I]  GamepadService: Listening for gamepad events
[I]  Refreshed 1 servers from API
[I]  Connecting to 1 servers...
[I]  Connecting to 1 servers...
[I]  Loaded 0 episode counts from StorageService
[I]  Loaded 0 downloads, 0 metadata entries, and 0 episode counts
[I]  Cached endpoint succeeded, using immediately  ERROR: {uri: imhidingthisurl}
[I]  Successfully connected to MyServer
[I]  Connected to 1/1 servers successfully
[I]  Starting network monitoring for all servers
[I]  Successfully connected to 1 servers
[I]  Connectivity restored - starting bidirectional watch sync
[I]  LibrariesProvider: Loaded 4 libraries
[I]  Servers connected - performing startup sync
[I]  Fetched 5 on deck items from all servers
[I]  Fetched 6 global hubs from all servers
[I]  Successfully fetched user profile settings from API
[I]  HTTPS upgrade succeeded for candidate endpoint  ERROR: {httpsUrl: imhidingthisurl}
```
### Additional context

_No response_

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.19.11, NixOS, 26.05 (Yarara), 26.05.20260418.b12141e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.6`
 - nixpkgs: `/nix/store/qmqfjcv57sha8g976zqycdkvairb461j-source`

### Notify maintainers

@MiniHarinn
@BatteredBunny

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/512891
