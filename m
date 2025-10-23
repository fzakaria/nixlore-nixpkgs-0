From: "Samasaur1" <Samasaur1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] apple-sdk_26: init at 26.0
Date: Thu, 23 Oct 2025 02:12:29 +0000
Message-ID: <454747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454747
X-GitHub-Login: Samasaur1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's October again, and you know what that means... a new macOS release! This year, building on the foundation of #346043 and following in the footsteps of #347862, we aim to introduce a new `apple-sdk` version, as part of what will hopefully continue to be a regular process.

This PR adds the macOS 26.0 Tahoe SDK as `apple-sdk_26`. I followed the steps that @emilazy thoroughly documented in #347862, so I won't go into too much detail, but I do have a few notes.

The biggest challenge I faced was coming up with a test package. I've never had a reason to go looking for APIs introduced in a specific version before, so I wasn't sure where to start. I ended up searching for `__sqrtf16`, which led me to the strategy of grepping inside `/Library/Developer/CommandLineTools/SDKs/MacOSX26.sdk/usr/include` for `macos(26`. This worked, and I found many new APIs. I picked an API from the new Spatial framework and got down to business.

Everything seemed to be working as expected: my test program compiled with the Xcode toolchain and ran on my Tahoe VM, but took the fallback path after failing the availability check on my Sequoia laptop. It failed to compile with the latest apple-sdk in nixpkgs (15), but when I added the 26.0 SDK it built fine, exhibiting the same behavior as my Xcode-toolchain-built binary. However, things got confusing when I added `(darwinMinVersionHook "26.0")`: the resulting binary continued to work on my Tahoe VM but surprisingly also worked on my Sequoia laptop.

This was surprising and unintuitive to me. It sounds like (based on conversations on Matrix with people who understand this better than I do) that this implies Spatial was a private framework on Sequoia that was nonetheless usable. I went back to my ripgrep results and picked an old reliable posix_spawn API, which behaved as I expected it to.

The other note I have is about the software update catalog URL. I used the same gist with a list of URLs, but I noticed that the prediction there assumed that upcoming versions would be macOS 16, macOS 17, etc., while we instead got macOS 26. I checked and both of the following URLs produced the same download:
```
https://swscan.apple.com/content/catalogs/others/index-16-15-14-13-12-10.16-10.15-10.14-10.13-10.12-10.11-10.10-10.9-mountainlion-lion-snowleopard-leopard.merged-1.sucatalog.gz
https://swscan.apple.com/content/catalogs/others/index-26-15-14-13-12-10.16-10.15-10.14-10.13-10.12-10.11-10.10-10.9-mountainlion-lion-snowleopard-leopard.merged-1.sucatalog.gz
```
Evidently this was done for backwards compatibility, but there is no guarantee that this will continue indefinitely (though admittedly, the presence of "10.16" instead of "11" supports the argument that it will). This was not an issue in practice, but is worth noting for the future, especially if this part of the process is automated. Fortunately, this was the _only_ 16/26 related issue (if it can even be called that) that I faced while working on this PR.

I have no comments on the source releases; they were very straightforward once they were finally released by Apple.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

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

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/454747
base-commit: 6903507805be289830f2e4b77e9d25694236cf42
