From: "FrostKiwi" <FrostKiwi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nextcloud32: Use of `ffmpeg-headless` breaks VA-API AMD Hardware video decode for App Memories
Date: Sun, 21 Dec 2025 16:35:32 +0000
Message-ID: <473008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/473008
X-GitHub-Login: FrostKiwi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

nixpkgs defines the use of `ffmpeg-headless` for Nextcloud. This in itself, is fine. Right now, this resolves to `ffmpeg_8-headless`.

Unfortunately the update to ffmpeg 7 --> ffmpeg 8 broke Hardware decode in Nextcloud App Memories, as reported in https://github.com/pulsejet/memories/issues/1591.
ffmpeg 8 seemingly introduced a more strict requirement for `hwupload` where it now needs specified which VA-API device to use and errors out with `A hardware device reference is required to upload frames to.` (Quick google search tells me it's https://patchwork.ffmpeg.org/project/ffmpeg/patch/20240209145349.104511-3-ffmpeg@haasn.xyz/ probably)

Nextcloud app memories doesn't do this and as a result, enabling Hardware decode for video streaming errors out. This was fine in ffmpeg 7, but isn't anymore with ffmpeg 8.

Nextcloud panics with error:
```json
[memories] Error: Transcode failed: Transcoder returned 408
	GET /apps/memories/api/video/transcode/4aczm80q7zm0/7478523/1440p-000000.ts
	from 2003:ec:ef00:5300:b8f9:da63:508e:8b06 by Vlad at Dec 21, 2025, 5:05:07 PM

```
But in reality, under the hood it's `go-vod` executing that ffmpeg transcode command with `hwupload` and getting error
```
2025/12/21 15:25:47 ffmpeg-error: [hwupload @ 0x560218e84e00] A hardware device reference is required to upload frames to.
2025/12/21 15:25:47 ffmpeg-error: [AVFilterGraph @ 0x560218ef8380] Error initializing filters
```

Doing a hacky
```nix
nixpkgs.overlays = [
  (final: prev: {
    nextcloud32Packages =
      prev.nextcloud32Packages.extend (ncSelf: ncSuper: {
        apps = ncSuper.apps.extend (appSelf: appSuper: {
          memories = appSuper.memories.override {
            ffmpeg-headless = prev.ffmpeg_7-headless;
          };
        });
      });
  })
];
```
Fixes this.

So I would suggest changing `ffmpeg-headless` to `ffmpeg_7-headless` while https://github.com/pulsejet/memories/issues/1591 remains unresolved.

### Steps to reproduce

Try to view a video with VA-API Hardware Decode with the Nextcloud App Memories.

### Expected behaviour

Video should play

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.119, NixOS, 25.11 (Xantusia), 25.11.20251215.c6f52eb`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"home-manager-25.05.tar.gz, nixos-25.05"`
 - channels(flan): `""`
 - nixpkgs: `/nix/store/h804a5w2y4cqmzkrcgp37m8804ialqi4-source`

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/473008
