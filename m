From: "brw" <brw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] vivaldi-ffmpeg-codecs: 123075 -> 0-unstable-2026-05-18 and adapt update script to new versioning scheme
Date: Fri, 31 Jul 2026 05:11:23 +0000
Message-ID: <547639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547639
X-GitHub-Login: brw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apologies for breaking the arm builds in #540805. I thought that pulling the URLs and hashes from Vivaldi's /opt/vivaldi/update-ffmpeg script would be enough but I didn't expect the arm one to actually be behind and thus missing the same ffmpeg version.

However, I also see that the version was reverted to the one before upstream switched to using dates for their versions in #544617. As far as I know this is incorrect, and 123075 is actually a much older build. See https://forum.snapcraft.io/t/using-chromium-ffmpeg-in-third-party-browser-snaps/6545/90 @sarahec

I also realized that using the date alone did not follow the [versioning guidelines](https://github.com/NixOS/nixpkgs/blob/f25248298845468b9ead9b285365abe4c157757b/pkgs/README.md#versioning), but I'm not sure what it should be in the case of a versioning scheme change like this. I've opted for `0-unstable-2026-05-18` to follow the "incompatible versioning or tagging scheme" directive, but that also means this could be seen as a package downgrade by tooling. Would `123075-unstable-2026-05-18` and only updating the date part in the future be more appropriate so that this change isn't seen as a downgrade? Or maybe something else entirely?

Furthermore vivaldi-ffmpeg-codecs/chromium-codecs-ffmpeg-extra is now actually using a newer snap than the one specified in Vivaldi's update-ffmpeg script. Excerpt from the script in the 8.1.4087.61 deb:
```bash
  amd64|x86_64)
    <...>
    FFMPEG_URL_SNAP=https://api.snapcraft.io/api/v1/snaps/download/XXzVIXswXKHqlUATPqGCj2w2l7BxosS8_117.snap
    <...>
    ;;
  arm64|aarch64)
    <...>
    FFMPEG_URL_SNAP=https://api.snapcraft.io/api/v1/snaps/download/XXzVIXswXKHqlUATPqGCj2w2l7BxosS8_116.snap
    <...>
    ;;
```
No idea if this will realistically ever actually pose an issue, but maybe it's better to align these somehow? Should Vivaldi maybe use its own update-ffmpeg script during its build instead of depending on vivaldi-ffmpeg-codecs/chromium-codecs-ffmpg-extra?

I'm also not sure why the folder/package name is different from the pname. Should it be fully renamed to chromium-codecs-ffmpeg-extra or similar (upstream is just called "chromium-ffmpeg")? Given that other packages depend on it as well it would make sense. It has little to do with Vivaldi at this point.

For now updating it is probably the most important thing to do as it's already breaking again for people https://github.com/NixOS/nixpkgs/issues/542284#issuecomment-5136693006.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/547639
base-commit: 78ee0abaa454bc057b6e5623b188b9f4b87be24a
