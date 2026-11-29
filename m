From: "Stroopwafe1" <Stroopwafe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: steam: Remote Play Together fails (cannot find library libXtst.so)
Date: Sun, 29 Nov 2026 15:07:06 +0000
Message-ID: <595072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/595072
X-GitHub-Login: Stroopwafe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Beta (26.11)

### Describe the bug

When trying to play a game together with friends through Remote Play Together, the game launches and instantly crashes. Running Steam through the CLI it becomes clear that it can't find the necessary libraries (see log output field below)

```nix
programs.steam = {
  enable = true;
  gamescopeSession.enable = true;
  protontricks.enable = true;
  extraCompatPackages = with pkgs; [
    absolute-latest.proton-ge-bin
  ];
};
```

It has worked before, but I guess after a Steam update that the patched `streaming_client` no longer is patched with all the X11 libs. I tried running steam through `steam-run steam` to see if I could solve the issue but the logs provided are from that instance.

Would adding all the X11 packages to `programs.steam` work? Or would I need to patchelf the `streaming_client` after every steam client update?

### Steps to reproduce

1. Open Steam (version 1795567705)
2. Get invited for Remote Play Together
3. Accept the invite
4. Observe the failure

### Minimal reproducer

```nix

```

### Expected behaviour

The Remote Play Together game to launch successfully

### Screenshots

_No response_

### Relevant log output

```console
chdir "/home/lilith/.local/share/Steam/steamrt64"
Game Recording - would start recording game 202355, but recording for this game is disabled
Adding process 54662 for gameID 202355
ERROR: ld.so: object '/home/lilith/.local/share/Steam/steamrt32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
ERROR: ld.so: object '/home/lilith/.local/share/Steam/steamrt32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
ERROR: ld.so: object '/home/lilith/.local/share/Steam/steamrt32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
ERROR: ld.so: object '/home/lilith/.local/share/Steam/steamrt64/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS64): ignored.
Adding process 54670 for gameID 202355
ERROR: ld.so: object '/home/lilith/.local/share/Steam/steamrt32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
/home/lilith/.local/share/Steam/steamrt64/streaming_client: error while loading shared libraries: libXtst.so.6: cannot open shared object file: No such file or directory
Game Recording - game stopped [gameid=202355]
Removing process 54670 for gameID 202355
Removing process 54662 for gameID 202355
[1129/152702.763539:WARNING:crash_reporting.cc(271)] Failed to set crash key: UserID with value: 0
[1129/152702.763580:WARNING:crash_reporting.cc(271)] Failed to set crash key: BuildID with value: 1795567705
[1129/152702.763583:WARNING:crash_reporting.cc(271)] Failed to set crash key: SteamUniverse with value: Public
[1129/152702.763584:WARNING:crash_reporting.cc(271)] Failed to set crash key: Vendor with value: Valve
[1129/152702.763587:WARNING:crash_reporting.cc(271)] Failed to set crash key: Platform with value: Linux
[1129/152704.508265:WARNING:crash_reporting.cc(271)] Failed to set crash key: UserID with value: 0
[1129/152704.508312:WARNING:crash_reporting.cc(271)] Failed to set crash key: BuildID with value: 1795567705
[1129/152704.508315:WARNING:crash_reporting.cc(271)] Failed to set crash key: SteamUniverse with value: Public
[1129/152704.508317:WARNING:crash_reporting.cc(271)] Failed to set crash key: Vendor with value: Valve
[1129/152704.508318:WARNING:crash_reporting.cc(271)] Failed to set crash key: Platform with value: Linux
[1129/152928.932700:WARNING:crash_reporting.cc(271)] Failed to set crash key: UserID with value: 0
[1129/152928.932743:WARNING:crash_reporting.cc(271)] Failed to set crash key: BuildID with value: 1795567705
[1129/152928.932745:WARNING:crash_reporting.cc(271)] Failed to set crash key: SteamUniverse with value: Public
[1129/152928.932746:WARNING:crash_reporting.cc(271)] Failed to set crash key: Vendor with value: Valve
[1129/152928.932749:WARNING:crash_reporting.cc(271)] Failed to set crash key: Platform with value: Linux
```

### Additional context

Steam Beta Branch:  Steam Beta Update
Steam Version:  1795567705
Steam Client Build Date:  Tue, Nov 24, 2026 23:23 UTC +01:00
Steam Web Build Date:  Tue, Nov 24, 2026 22:42 UTC +01:00
Steam API Version:  SteamClient023

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.58, NixOS, 26.11 (Zokor), 26.11.20261020.02c087f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - nixpkgs: `/nix/store/87lfqfz7mc5dm4w75qikxhd6lkr9jisr-source`

### Notify maintainers

@Atemu @K900 @mkg20001

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/595072
