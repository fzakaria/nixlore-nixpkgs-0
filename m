From: "dastarruer" <dastarruer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: librepods: Crashes when opening the QT panel
Date: Mon, 23 Nov 2026 22:17:52 +0000
Message-ID: <592302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/592302
X-GitHub-Login: dastarruer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

When attempting to open the librepods panel through the systray icon, it terminates with `SIGSEGV`.

### Steps to reproduce

1. Run librepods
2. Click on tray icon
3. Click on `Open` or `Settings`

### Minimal reproducer

```nix
{
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/REVISION";

  outputs =
    { nixpkgs, ... }:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
    in
    {
      packages.${system}.default = pkgs.librepods;
    };
}
```

### Expected behaviour

QT panel is supposed to open regularly, librepods is not supposed to crash.

### Screenshots

_No response_

### Relevant log output

```console
qt.bluetooth.bluez: Missing CAP_NET_ADMIN permission. Cannot determine whether a found address is of random or public type.
librepods:  Initializing LibrePods
librepods:  PulseAudio controller initialized
librepods:  Ear detection behavior is already set to:  0
librepods:  Connecting to device:  "AirPods Pro"
librepods:  AirPodsTrayApp initialized
QQmlApplicationEngine failed to load component
qrc:/linux/Main.qml: module "kvantum" is not installed
qt.qpa.services: Failed to register with host portal QDBusError("org.freedesktop.portal.Error.Failed", "Could not register app ID: App info not found for 'me.kavishdevar.librepods'")
librepods:  Connected to device, sending initial packets
librepods:  Parsed AirPods metadata:
librepods:  Device Name:  "AirPods Pro"
librepods:  Model Number:  "A3047"
librepods:  Manufacturer:  "Apple Inc."
librepods:  Device output name set to:  "bluez_card.70_8C_F2_65_74_82"
librepods:  Noise control mode received:  AirpodsTrayApp::Enums::NoiseControlMode::Transparency
librepods:  Conversational awareness state received:  false
librepods:  Hearing aid state received:  false
librepods:  Primary Pod: Battery::Component::Right
librepods:  Secondary Pod: Battery::Component::Left
librepods:  Battery status:  "Left: 83%, Right: 84%, Case: 0%"
librepods:  One Bud ANC mode received:  true
librepods:  Noise control mode received:  AirpodsTrayApp::Enums::NoiseControlMode::Transparency
librepods:  At least one AirPod is in ear
librepods:  Selected best available A2DP profile:  "a2dp-sink-sbc_xq"
librepods:  Activating A2DP profile for AirPods:  "a2dp-sink-sbc_xq"
librepods:  A2DP profile activated successfully
librepods:  Received Magic Cloud Keys:
librepods:  MagicAccIRK:  "1ea56f825d1ed7d6de4e8eb7cf0bf898"
librepods:  MagicAccEncKey:  "af2e5494e482c076e42871aa7bb19b27"
librepods:  Device output name set to:  "bluez_card.70_8C_F2_65_74_82"
librepods:  Selected best available A2DP profile:  "a2dp-sink-sbc_xq"
librepods:  Activating A2DP profile for AirPods:  "a2dp-sink-sbc_xq"
librepods:  A2DP profile activated successfully
librepods:  A2DP profile activation attempted for newly connected device
fish: Job 1, 'librepods' terminated by signal SIGSEGV (Address boundary error)
```

### Additional context

Note that the log output starts immediately after starting librepods, and finishes when I click `Open`.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.5-cachyos, NixOS, 26.11 (Zokor), 26.11.20261121.2786a2a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - nixpkgs: `/nix/store/qbr8hmkwvspln5nbs1qch660cfba6a1z-source`

### Notify maintainers

@thefossguy @Cameo007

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
GitHub: https://github.com/NixOS/nixpkgs/issues/592302
