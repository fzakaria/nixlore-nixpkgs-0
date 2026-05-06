From: "gauthsvenkat" <gauthsvenkat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/jellyfin: transcoding.hardwareDecodingCodecs.hevc10bit is a no-op
Date: Wed, 06 May 2026 15:44:33 +0000
Message-ID: <517352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/517352
X-GitHub-Login: gauthsvenkat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

`services.jellyfin.transcoding.hardwareDecodingCodecs.hevc10bit = false` has no effect.

The module writes `hevc10bit` as a string entry inside <HardwareDecodingCodecs> in encoding.xml. Jellyfin only accepts ffmpeg codec names there (h264, hevc, vp9, etc.), so the string "hevc10bit" is silently ignored.

The actual gate is the separate boolean EnableDecodingColorDepth10Hevc (default: true), which the module never emits.

Compare: hevcRExt10bit and hevcRExt12bit are correctly handled - filtered out of the codec list and written to dedicated XML elements. hevc10bit was not given the same treatment.

  Relevant Jellyfin source:
  - EncodingOptions.cs L48, L235: EnableDecodingColorDepth10Hevc - bool property, default true
    https://github.com/jellyfin/jellyfin/blob/4178e0eb/MediaBrowser.Model/Configuration/EncodingOptions.cs#L48
    https://github.com/jellyfin/jellyfin/blob/4178e0eb/MediaBrowser.Model/Configuration/EncodingOptions.cs#L235
  - EncodingHelper.cs L6481-6482: the actual 10-bit HEVC gate
    https://github.com/jellyfin/jellyfin/blob/4178e0eb/MediaBrowser.Controller/MediaEncoding/EncodingHelper.cs#L6481-L6482

  Relevant nixpkgs module:
  - jellyfin.nix L35-36: filteredDecodingCodecs only excludes hevcRExt10bit/hevcRExt12bit, not hevc10bit
    https://github.com/NixOS/nixpkgs/blob/6d727e7a/nixos/modules/services/misc/jellyfin.nix#L35-L36
  - jellyfin.nix L61-67: EnableDecodingColorDepth10Hevc is never emitted
    https://github.com/NixOS/nixpkgs/blob/6d727e7a/nixos/modules/services/misc/jellyfin.nix#L61-L67

### Steps to reproduce

1. Hardware supporting HEVC Main but not Main 10 (e.g. Intel Skylake: VAProfileHEVCMain present, VAProfileHEVCMain10 absent in vainfo).

  2. Config:
```
     services.jellyfin = {
       hardwareAcceleration = { enable = true; type = "vaapi"; device = "/dev/dri/renderD128"; };
       forceEncodingConfig = true;
       transcoding.hardwareDecodingCodecs = {
         hevc      = true;
         hevc10bit = false;
       };
     };
```
  3. Inspect `/var/lib/jellyfin/config/encoding.xml`: `EnableDecodingColorDepth10Hevc` is absent (stays true server-side); `<string>hevc10bit</string>` is present inside `<HardwareDecodingCodecs>` (unrecognized and ignored).

  4. Play a 10-bit HEVC source through a transcoding client.

### Expected behaviour

`hevc10bit = false` should emit `<EnableDecodingColorDepth10Hevc>false</EnableDecodingColorDepth10Hevc>`, causing Jellyfin to software-decode 10-bit HEVC. This mirrors how hevcRExt10bit/hevcRExt12bit are handled.

### Screenshots

_No response_

### Relevant log output
```console
[hevc] No support for codec hevc profile 2.
[hevc] Failed setup for format vaapi: hwaccel initialisation returned error.
FFmpeg exited with code 218
```
### Additional context

Fix: mirror hevcRExt10bit treatment.

  1. Exclude from `filteredDecodingCodecs`: `c != "hevc10bit"`

  2. Emit dedicated element: `<EnableDecodingColorDepth10Hevc>${boolToString
  cfg.transcoding.hardwareDecodingCodecs.hevc10bit}</EnableDecodingColorDepth10Hevc>`

  The same issue applies to `vp910bit` / `EnableDecodingColorDepth10Vp9` (also default true, also never emitted).

  Introduced by PR #457987. The test (`nixos/tests/jellyfin.nix`) does not assert hevc10bit, so it passed CI.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.26, NixOS, 26.05 (Yarara), 26.05.20260430.15f4ee4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.6`
 - nixpkgs: `/nix/store/wjfxdzblindbl9sp2hbwhi4iyh5jh348-source`

### Notify maintainers

@minijackson @fsnkty
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/517352
