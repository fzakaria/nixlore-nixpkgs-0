From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kdePackages.plasma-nm: does not find prison
Date: Wed, 18 Feb 2026 17:26:08 +0000
Message-ID: <491818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/491818
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

`plasma-nm` is given `prison` as an input, but is unable to locate `qmkdir`.

The consequence of this is that `plasma-nm` is unable to generate QR codes for the wifi connections it knows about.

I'm not sure what is the consquence of the build also not being able to locale `quickcharts`.


```
plasma-nm> CMake Warning at build/Findorg.kde.prison-QMLModule.cmake:25 (message):
plasma-nm>   qmldir not found in
plasma-nm>   /nix/store/x8wgymb4vlqqy1dka2w1wmb81jr5g2dl-plasma-nm-6.6.0/lib/qt-6/qml/org/kde/prison
plasma-nm>   or
plasma-nm>   /nix/store/kavwy4v9p1jhf952dzipkjj5l1hjx110-qtbase-6.10.1/lib/qt-6/qml/org/kde/prison/qmldir
plasma-nm> Call Stack (most recent call first):
plasma-nm>   /nix/store/hnkgrpi1yl3a85ssywsk5179fiz9gh09-extra-cmake-modules-6.23.0/share/ECM/modules/ECMFindQmlModule.cmake:58 (find_package)
plasma-nm>   CMakeLists.txt:80 (ecm_find_qmlmodule)
plasma-nm> 
plasma-nm> 
plasma-nm> -- Could NOT find org.kde.prison-QMLModule (missing: org.kde.prison-QMLModule_FOUND)

plasma-nm> -- Found OpenMP_C: -fopenmp (found version "4.5")
plasma-nm> -- Found OpenMP_CXX: -fopenmp (found version "4.5")
plasma-nm> -- Found OpenMP: TRUE (found version "4.5")
plasma-nm> CMake Warning at build/Findorg.kde.quickcharts-QMLModule.cmake:25 (message):
plasma-nm>   qmldir not found in
plasma-nm>   /nix/store/x8wgymb4vlqqy1dka2w1wmb81jr5g2dl-plasma-nm-6.6.0/lib/qt-6/qml/org/kde/quickcharts
plasma-nm>   or
plasma-nm>   /nix/store/kavwy4v9p1jhf952dzipkjj5l1hjx110-qtbase-6.10.1/lib/qt-6/qml/org/kde/quickcharts/qmldir
plasma-nm> Call Stack (most recent call first):
plasma-nm>   /nix/store/hnkgrpi1yl3a85ssywsk5179fiz9gh09-extra-cmake-modules-6.23.0/share/ECM/modules/ECMFindQmlModule.cmake:58 (find_package)
plasma-nm>   /nix/store/zy43lh5wpg7qliczazll94wz5ax7xj12-kquickcharts-6.23.0-dev/lib/cmake/KF6QuickCharts/KF6QuickChartsConfig.cmake:33 (ecm_find_qmlmodule)
plasma-nm>   CMakeLists.txt:101 (find_package)
plasma-nm> 
plasma-nm> 
plasma-nm> -- Could NOT find org.kde.quickcharts-QMLModule (missing: org.kde.quickcharts-QMLModule_FOUND)
```

### Steps to reproduce

There isn't much to do to reproduce it other than build `kdePackages.plasma-nm` and observe the errors.

### Expected behaviour

For plasma-nm to find prison and thus be able to generate QRs

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

Latest nixos-unstable but my guess is that this has been a problem a long time as the QR code has never been visible.

### Notify maintainers

@K900 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/491818
