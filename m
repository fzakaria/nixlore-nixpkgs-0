From: "LRFLEW" <LRFLEW@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: kdePackages.itinerary
Date: Thu, 19 Nov 2026 03:32:51 +0000
Message-ID: <590210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/590210
X-GitHub-Login: LRFLEW
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

Simply trying to reference the package results in the build failure. Note that due to #371097, you need to allow the insecure olm package to get it to install.
```nix
nixpkgs.config.permittedInsecurePackages = [ "olm-3.2.16" ];
environment.systemPackages = [ kdePackages.itinerary ];
```
Alternatively, you can use nix-shell to temporarily install it:
```sh
$ export NIXPKGS_ALLOW_INSECURE=1
$ nix-shell -p kdePackages.itinerary
```
### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/353299802

### Relevant log output
```console
...
CMake Warning at build/Findorg.kde.kosmindoormap-QMLModule.cmake:28 (message):
  qmldir not found in
  /nix/store/iacqb9pm547ryjxlgcby3k31g5lgmswz-itinerary-26.08.3/lib/qt-6/qml/org/kde/kosmindoormap
  or
  /nix/store/12sd69v2zqs0x4xys6af45hcck74mjhl-qtbase-6.12.0/lib/qt-6/qml/org/kde/kosmindoormap/qmldir
Call Stack (most recent call first):
  /nix/store/c3wd3d9wbvx891kamvf3asi3nk8fp3vn-extra-cmake-modules-6.32.0/share/ECM/modules/ECMFindQmlModule.cmake:58 (find_package)
  CMakeLists.txt:90 (ecm_find_qmlmodule)


-- Could NOT find org.kde.kosmindoormap-QMLModule (missing: org.kde.kosmindoormap-QMLModule_FOUND) 
CMake Warning at build/Findorg.kde.kopeninghours-QMLModule.cmake:28 (message):
  qmldir not found in
  /nix/store/iacqb9pm547ryjxlgcby3k31g5lgmswz-itinerary-26.08.3/lib/qt-6/qml/org/kde/kopeninghours
  or
  /nix/store/12sd69v2zqs0x4xys6af45hcck74mjhl-qtbase-6.12.0/lib/qt-6/qml/org/kde/kopeninghours/qmldir
Call Stack (most recent call first):
  /nix/store/c3wd3d9wbvx891kamvf3asi3nk8fp3vn-extra-cmake-modules-6.32.0/share/ECM/modules/ECMFindQmlModule.cmake:58 (find_package)
  CMakeLists.txt:91 (ecm_find_qmlmodule)


-- Could NOT find org.kde.kopeninghours-QMLModule (missing: org.kde.kopeninghours-QMLModule_FOUND) 
...
-- The following OPTIONAL packages have not been found:

 * SeleniumWebDriverATSPI, <https://invent.kde.org/sdk/selenium-webdriver-at-spi>
   Needed for GUI tests
 * QMapLibre
 * QtLocation-QMLModule, QML module 'QtLocation' is a dependency.
 * QtMultimedia-QMLModule, QML module 'QtMultimedia' is a dependency.
 * QtPositioning-QMLModule, QML module 'QtPositioning' is a dependency.
 * org.kde.kitemmodels-QMLModule, QML module 'org.kde.kitemmodels' is a dependency.
 * org.kde.prison-QMLModule, QML module 'org.kde.prison' is a dependency.
 * org.kde.prison.scanner-QMLModule, QML module 'org.kde.prison.scanner' is a dependency.

-- The following REQUIRED packages have not been found:

 * org.kde.kosmindoormap-QMLModule, QML module 'org.kde.kosmindoormap' is a dependency.
 * org.kde.kopeninghours-QMLModule, QML module 'org.kde.kopeninghours' is a dependency.

CMake Error at /nix/store/9xdayymn5yh1c98hg12d13d3ir0sxd4x-cmake-4.4.4/share/cmake-4.4/Modules/FeatureSummary.cmake:869 (message):
  feature_summary() Error: REQUIRED package(s) are missing, aborting CMake
  run.
Call Stack (most recent call first):
  /nix/store/c3wd3d9wbvx891kamvf3asi3nk8fp3vn-extra-cmake-modules-6.32.0/share/ECM/modules/ECMFeatureSummary.cmake:37 (feature_summary)
  CMakeLists.txt:153 (ecm_feature_summary)
```
### Additional context

Looking at the log from [the last successful build](https://hydra.nixos.org/build/353154915), it looks like it's been unable to find a few QML components before, such as `QtLocation-QMLModule` and `QtPositioning-QMLModule`. Notably, [`qtlocation` and `qtposition` are already explicit build inputs](https://github.com/NixOS/nixpkgs/blob/30a691ce22c321e72f2e4fd205b6c55cd6e66502/pkgs/kde/gear/itinerary/default.nix#L17-L18), so maybe there's something that needs to be done to make it find the QML dependencies?

Noticing this, I thought that maybe this was only now failing to build because an update added new required QML dependencies, but the successful build's log **does** show it finding the `kosmindoormap` and `kopeninghours` QML dependencies, so that's not it. I assume then that this issue is actually related to warnings about not finding a `qmldir` directory.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.63, NixOS, 26.11 (Zokor), 26.11.20261117.0490633`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - nixpkgs: `/nix/store/64d7bdawbnr6pwp2sgjm83jl6r95gimc-source`

### Notify maintainers

@K900 @NickCao @SuperSandro2000 @FRidh @LunNova @bkchr @ilya-fedin @mjm @nyanloutre @peterhoeg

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
GitHub: https://github.com/NixOS/nixpkgs/issues/590210
