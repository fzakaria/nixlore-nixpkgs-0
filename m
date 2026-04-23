From: "wishstudio" <wishstudio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vangers: pin to ffmpeg 7
Date: Thu, 23 Apr 2026 20:04:13 +0000
Message-ID: <512894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512894
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- #516381
- https://hydra.nixos.org/build/324351066

```
/build/source/lib/xsound/avi.cpp: In member function 'void AVIFile::draw()':
/build/source/lib/xsound/avi.cpp:179:33: error: 'avcodec_close' was not declared in this scope; did you mean 'avio_close'?
  179 |                                 avcodec_close(pCodecCtx);
      |                                 ^~~~~~~~~~~~~
      |                                 avio_close
/build/source/lib/xsound/avi.cpp: In member function 'void AVIFile::close()':
/build/source/lib/xsound/avi.cpp:237:9: error: 'avcodec_close' was not declared in this scope; did you mean 'avio_close'?
  237 |         avcodec_close(pCodecCtx);
      |         ^~~~~~~~~~~~~
      |         avio_close
```

Deprecated API removed in ffmpeg 8.
Should be easy to fix but I don't have the data files to properly test it. Pinned to ffmpeg 7 for a more reliable fix.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/512894
base-commit: 573a98feeccc0c6c393c3e116dfda846d0f70f25
