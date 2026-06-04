From: "cromachina" <cromachina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/pipewire: Delayed audio with bluetooth
Date: Thu, 04 Jun 2026 16:41:24 +0000
Message-ID: <528030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/528030
X-GitHub-Login: cromachina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

I updated recently in unstable and encountered an issue where, after some time, audio would become delayed by about a second or so after starting a video or music player. Restarting pipewire's service temporarily fixes the issue, but it soon comes back. This only seems to happen when using a bluetooth headset, as plugging into the audio jack makes the issue disappear. I last updated a month ago and it was working fine, and reverting my flake lock to that time also makes it work correctly again immediately, so it probably isn't a kernel issue (unless it's some kernel module issue).
Attempting to pin the individual packages for pipewire and bluez and assigning those pinned packages to the module `package` attribute does not fix the issue either, so maybe it's some other dependent package that I'm missing. I filing this bug under pipewire first because I see a nasty looking error in the logs after the update, around when the bug starts happening (posted in the logs below).

### Steps to reproduce

- A bluetooth headset and a computer with a bluetooth antenna/module is required.
  - Example: I use Sony WH-1000X M3 headphones and a Hakimonoe BT09 antenna.
- System audio config settings (I tried with the rtkit, pam, and pipewire config stuff disabled as well, to no avail, but I wanted to show the full picture of my config):
```nix
      services.pipewire = {
        enable = true;
        alsa.enable = true;
        alsa.support32Bit = true;
        pulse.enable = true;
        jack.enable = true;
      };

      hardware.bluetooth = {
        enable = true;
        powerOnBoot = true;
        disabledPlugins = [ "handsfree" ];
        settings = {
          General = {
            FastConnectable = true;
          };
          Policy = {
            AutoEnable = true;
          };
        };
      };

      security.rtkit.enable = true;

      # Realtime settings for needy DAWs (like renoise)
      security.pam.loginLimits = [
        {
          domain = "@audio";
          item = "memlock";
          type = "-";
          value = "unlimited";
        }
        {
          domain = "@audio";
          item = "rtprio";
          type = "-";
          value = "99";
        }
        {
          domain = "@audio";
          item = "nofile";
          type = "soft";
          value = "99999";
        }
        {
          domain = "@audio";
          item = "nofile";
          type = "hard";
          value = "99999";
        }
      ];

      # Audio pop stopper
      services.pipewire.extraConfig.pipewire."99-disable-suspend" = {
        "monitor.alsa.rules" = [
          {
            matches = [
              {
                "node.name" = "alsa_output.*";
              }
            ];
            actions = {
              update-props = {
                "session.suspend-timeout-seconds" = 0;
              };
            };
          }
        ];
      };
```
- Update to latest unstable.
- Play some video, such as on youtube.
- Pause the video, and wait for some time, perhaps until audio is suspended (maybe a few minutes?).
- Play the video again.
- Observe that the video starts playing and then sound starts playing after about 1 second, delayed and desynced from the video.

### Expected behaviour

Audio is not delayed.

### Screenshots

_No response_

### Relevant log output

```console
Jun 04 11:47:29 titan xsession[4073]: [4073:0604/114729.673851:ERROR:media/audio/pulse/pulse_util.cc:381] pa_operation is nullptr.
Jun 04 11:47:29 titan xsession[4073]: [4073:0604/114729.674320:ERROR:media/audio/pulse/pulse_util.cc:381] pa_operation is nullptr.
Jun 04 11:47:29 titan pipewire-pulse[254832]: mod.protocol-pulse: setsockopt(SO_PRIORITY) failed: Bad file descriptor
Jun 04 11:47:29 titan pipewire-pulse[254832]: mod.protocol-pulse: client 0x57fc9d954a70: no peercred: Bad file descriptor
```

### Additional context

_No response_

### System metadata

This system info is after I reverted my flake lock:
 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.10-zen1, NixOS, 26.05 (Yarara), 26.05.20260505.549bd84`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `""`
 - nixpkgs: `/nix/store/h9wn92hv33sizprch7fcp16lfs1k3w5j-source`
 - desktop env: xfce with X11

### Notify maintainers

@K900 @qweered

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/528030
