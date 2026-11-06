From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: zotero (aarch64-darwin)
Date: Fri, 06 Nov 2026 22:37:43 +0000
Message-ID: <584186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/584186
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

First roadbump seems to be a sandbox issue:
```console
$ NIXPKGS_ALLOW_INSECURE=1 NIXPKGS_ALLOW_UNFREE=1 nix build --impure github:nixos/nixpkgs/1d060086d60cb76a40cf37109f979d88a5bd6396#zotero
error: Cannot build '/nix/store/w4rfdvhfbyf8kk0pl5iqg9kjcigj4vpz-zotero-10.0.6.drv'.
       Reason: builder failed with exit code 126.
       Output paths:
         /nix/store/ds95h3jn83hm03qc6jkn0vwmcpxxp756-zotero-10.0.6
       Last 25 log lines:
       > Deoptimized 0/7502 in ./omni.ja
       > Building Zotero.app
       > ChannelPrefs.framework/
       > ChannelPrefs.framework/_CodeSignature/
       > ChannelPrefs.framework/Resources/
       > ChannelPrefs.framework/ChannelPrefs
       > ChannelPrefs.framework/Resources/Info.plist
       > ChannelPrefs.framework/_CodeSignature/CodeResources
       > release
       > stringWithCString:encoding:
       > release
       > stringWithCString:encoding:
       >
       >   <key>CFBundleIdentifier</key>
       >   <string>org.zotero.zotero</string>
       >
       >      <key>CFBundleShortVersionString</key>
       >   <string>10.0.6</string>
       >
       >         <key>CFBundleVersion</key>
       >      <string>10.0.6</string>
       >
       > ~/source/app/staging/Zotero.app/Contents/Resources ~/source/app
       > ~/source/app
       > xargs: failed to run command '/usr/bin/codesign': Operation not permitted
       For full logs, run:
         nix log /nix/store/w4rfdvhfbyf8kk0pl5iqg9kjcigj4vpz-zotero-10.0.6.drv
```
No sandbox works:
```
$ NIXPKGS_ALLOW_INSECURE=1 NIXPKGS_ALLOW_UNFREE=1 nix build --option sandbox false --impure github:nixos/nixpkgs/1d060086d60cb76a40cf37109f979d88a5bd6396#zotero
$ ls result
Applications  bin  share
```
Hydra shows a failure but it seems to be a different one? Most recent run from a couple weeks ago.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/349262362

### Relevant log output
```console
...

 extracting: chrome/en-US/locale/en-US/pipnss/nsserrors.properties  
 extracting: chrome/en-US/locale/en-US/pipnss/pipnss.properties  
 extracting: chrome/en-US/locale/en-US/pippki/pippki.properties  
 extracting: chrome/en-US/locale/en-US/places/places.properties  
grep: warning: stray \ before /
grep: warning: stray \ before /
grep: warning: stray \ before /
grep: warning: stray \ before /
grep: warning: stray \ before /
grep: warning: stray \ before /
grep: warning: stray \ before /
AboutTranslations: \{ and ^  }, not found in modules/ActorManagerParent.sys.mjs -- aborting
```
### Additional context

Might be fixable with the old sub codesign for sigtool, will submit a PR if that works.

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 27.2.0, macOS 27.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.34.9`
 - channels(root): `""`
 - nixpkgs: `/nix/store/87lfqfz7mc5dm4w75qikxhd6lkr9jisr-source`

### Notify maintainers

@Mynacol

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/584186
