From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vivaldi-ffmpeg-codecs: update.sh fails due to change in JSON
Date: Tue, 21 Jul 2026 17:43:08 +0000
Message-ID: <544294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/544294
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

`update.sh` queries the snap store for x86_84 and arm64 snaps,then reads the `revision` field of the returned JSON. If the field doesn't match between architectures, it fails:
```sh
# If this fails too often, consider finding the max common version between the two architectures
if [[ "$x86CodecVersion" != "$arm64CodecVersion" ]]; then
    >&2 echo "Multiple chromium versions found: $x86CodecVersion (intel) and $arm64CodecVersion (arm); no update"
    exit 1
fi
```

This isn't the right way to match versions. It's a per-architecture build number and they aren't kept in sync across the architectures.

### What information do we have?

```sh
❯ curl -H 'Snap-Device-Series: 16' http://api.snapcraft.io/v2/snaps/info/chromium-ffmpeg | jq '.'
  % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
                                 Dload  Upload  Total   Spent   Left   Speed
100   4456 100   4456   0      0   8466      0                              0
{
  "channel-map": [
    {
      "channel": {
        "architecture": "amd64",
        "name": "stable",
        "released-at": "2026-07-03T12:49:19.895170+00:00",
        "risk": "stable",
        "track": "latest"
      },
      "created-at": "2026-06-18T12:07:37.014830+00:00",
      "download": {
        "deltas": [],
        "sha3-384": "f35d21d6d9f3c056eded0639f33c267e26b352e4cb80a977fb2a6cfcf15ebfee6501b3030c40ae29af3b146d3e9fecf4",
        "size": 9846784,
        "url": "https://api.snapcraft.io/api/v1/snaps/download/XXzVIXswXKHqlUATPqGCj2w2l7BxosS8_118.snap"
      },
      "revision": 118,
      "type": "app",
      "version": "May18-Mar16-Feb09-Jan28-etc"
    },
    {
      "channel": {
        "architecture": "arm64",
        "name": "stable",
        "released-at": "2026-07-03T12:49:20.625001+00:00",
        "risk": "stable",
        "track": "latest"
      },
      "created-at": "2026-06-18T13:36:52.542780+00:00",
      "download": {
        "deltas": [],
        "sha3-384": "5261357d54101b650c5ae5a7b43fa4c5f53d257f2b0bb454ca8f59c6e3309382da73a3ee48eeb212b5c51c5560c0765b",
        "size": 8716288,
        "url": "https://api.snapcraft.io/api/v1/snaps/download/XXzVIXswXKHqlUATPqGCj2w2l7BxosS8_119.snap"
      },
      "revision": 119,
      "type": "app",
      "version": "May18-Mar16-Feb09-Jan28-etc"
    },
    {
      "channel": {
        "architecture": "armhf",
        "name": "stable",
        "released-at": "2026-05-20T09:52:54.388010+00:00",
        "risk": "stable",
        "track": "latest"
      },
      "created-at": "2026-05-08T07:36:41.927286+00:00",
      "download": {
        "deltas": [],
        "sha3-384": "8606ad2501bd8f5d6e1bec232b1498c477d0c4bd19593dffc8dfa0ea36e36af9da50f90e130c1086677d69f429de7b36",
        "size": 7655424,
        "url": "https://api.snapcraft.io/api/v1/snaps/download/XXzVIXswXKHqlUATPqGCj2w2l7BxosS8_114.snap"
      },
      "revision": 114,
      "type": "app",
      "version": "Mar16-Feb09-Jan28-Jan05-etc"
    },
    {
      "channel": {
        "architecture": "i386",
        "name": "stable",
        "released-at": "2023-05-31T09:44:12.837959+00:00",
        "risk": "stable",
        "track": "latest"
      },
      "created-at": "2023-05-31T07:23:19.102500+00:00",
      "download": {
        "deltas": [],
        "sha3-384": "de4b33853c63b93dc72e29d34a57c64251c602d7610aa6f26b313006aa88bcc3133f88ccdd9e63793076067bd63fd561",
        "size": 9863168,
        "url": "https://api.snapcraft.io/api/v1/snaps/download/XXzVIXswXKHqlUATPqGCj2w2l7BxosS8_35.snap"
      },
      "revision": 35,
      "type": "app",
      "version": "0.1"
    },

    ... "candidate" builds elided for readability [sec]

  ],
  "default-track": null,
  "name": "chromium-ffmpeg",
  "snap": {
    "license": "GPL-2.0+ OR LGPL-2.1+",
    "name": "chromium-ffmpeg",
    "prices": {},
    "publisher": {
      "display-name": "Canonical",
      "id": "canonical",
      "username": "canonical",
      "validation": "verified"
    },
    "snap-id": "XXzVIXswXKHqlUATPqGCj2w2l7BxosS8",
    "store-url": "https://snapcraft.io/chromium-ffmpeg",
    "summary": "FFmpeg codecs (free and proprietary) for use by third-party browser snaps",
    "title": "chromium-ffmpeg"
  },
  "snap-id": "XXzVIXswXKHqlUATPqGCj2w2l7BxosS8"
}
```

### What information do we need?

>  "architecture": "amd64",
>  "url": "https://api.snapcraft.io/api/v1/snaps/download/XXzVIXswXKHqlUATPqGCj2w2l7BxosS8_118.snap"
>
>  "architecture": "arm64",
>  "url": "https://api.snapcraft.io/api/v1/snaps/download/XXzVIXswXKHqlUATPqGCj2w2l7BxosS8_119.snap"

Notice that the snap ID is the same in both cases (XXzVIXswXKHqlUATPqGCj2w2l7BxosS8)

This yields two URLs: `XXzVIXswXKHqlUATPqGCj2w2l7BxosS8_118.snap` (intel) and `XXzVIXswXKHqlUATPqGCj2w2l7BxosS8_119.snap` (arm)

### How do we get the release number?

We need to look inside the snap.

```sh
❯ unsquashfs -l XXzVIXswXKHqlUATPqGCj2w2l7BxosS8_119.snap
squashfs-root
squashfs-root/chromium-ffmpeg-120726
squashfs-root/chromium-ffmpeg-120726/chromium-ffmpeg
squashfs-root/chromium-ffmpeg-120726/chromium-ffmpeg/libffmpeg.so
squashfs-root/chromium-ffmpeg-121586
squashfs-root/chromium-ffmpeg-121586/chromium-ffmpeg
squashfs-root/chromium-ffmpeg-121586/chromium-ffmpeg/libffmpeg.so
squashfs-root/chromium-ffmpeg-122056
squashfs-root/chromium-ffmpeg-122056/chromium-ffmpeg
squashfs-root/chromium-ffmpeg-122056/chromium-ffmpeg/libffmpeg.so
squashfs-root/chromium-ffmpeg-123075
squashfs-root/chromium-ffmpeg-123075/chromium-ffmpeg
squashfs-root/chromium-ffmpeg-123075/chromium-ffmpeg/libffmpeg.so
squashfs-root/chromium-ffmpeg-git-2026-01-05
squashfs-root/chromium-ffmpeg-git-2026-01-05/chromium-ffmpeg
squashfs-root/chromium-ffmpeg-git-2026-01-05/chromium-ffmpeg/libffmpeg.so
squashfs-root/chromium-ffmpeg-git-2026-01-28
squashfs-root/chromium-ffmpeg-git-2026-01-28/chromium-ffmpeg
squashfs-root/chromium-ffmpeg-git-2026-01-28/chromium-ffmpeg/libffmpeg.so
squashfs-root/chromium-ffmpeg-git-2026-02-09
squashfs-root/chromium-ffmpeg-git-2026-02-09/chromium-ffmpeg
squashfs-root/chromium-ffmpeg-git-2026-02-09/chromium-ffmpeg/libffmpeg.so
squashfs-root/chromium-ffmpeg-git-2026-03-16
squashfs-root/chromium-ffmpeg-git-2026-03-16/chromium-ffmpeg
squashfs-root/chromium-ffmpeg-git-2026-03-16/chromium-ffmpeg/libffmpeg.so
squashfs-root/chromium-ffmpeg-git-2026-05-18
squashfs-root/chromium-ffmpeg-git-2026-05-18/chromium-ffmpeg
squashfs-root/chromium-ffmpeg-git-2026-05-18/chromium-ffmpeg/libffmpeg.so
squashfs-root/meta
squashfs-root/meta/gui
squashfs-root/meta/snap.yaml
squashfs-root/snap
squashfs-root/snap/manifest.yaml
squashfs-root/snap/snapcraft.yaml
```

We need to grep the file path then extract the maximum version: `squashfs-root/chromium-ffmpeg-git-123075/chromium-ffmpeg`

We want version `123075`. (*Not* the date-based version)

If the version for arm64 and and64 don't match, stop the update. (Alternately, use the minimum of the two as a later version always contains a few earlier builds. But this is too risky.)

### Steps to reproduce

Run the update script and watch it fail.

### Expected behaviour

The update script should work and leave intel and amd with the same version.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.38, NixOS, 26.11 (Zokor), 26.11.20260719.241313f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.95.2
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/sec/.config/nix/nix.conf:/nix/store/2p72s5b7dk9j6615v4bh4q2isz6w57y9-baloo-6.28.0/etc/xdg/nix/nix.conf:/home/sec/.config/kdedefaults/nix/nix.conf:/nix/store/bg0gls4jk4zhhdn1w7mkda8cf9bnlljm-plasma-workspace-6.7.2/etc/xdg/nix/nix.conf:/nix/store/016ygsvrwz8yg887fhqb0as0qrnbbg0v-kglobalacceld-6.7.2/etc/xdg/nix/nix.conf:/nix/store/cm9sgq6pxgzm9dhqifilwjj1k2p8zxm1-baloo-6.28.0/etc/xdg/nix/nix.conf:/home/sec/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/sec/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/sec/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/sec/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/ng3bhk9dmx74y7bh7mpdwsn9v7505761-lix-2.95.2/share`
 - channels(root): `"nixos-23.05"`
 - channels(sec): `""`
 - nixpkgs: `/nix/store/7j1q60m17gf95k3s0gk2qvjqygnp1q36-source`


### Notify maintainers

@betaboon
@cawilliamson
@fptje
@sarahec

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
GitHub: https://github.com/NixOS/nixpkgs/issues/544294
