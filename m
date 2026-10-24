From: "silikeite" <silikeite@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: audacity: build failure
Date: Sat, 24 Oct 2026 12:01:48 +0000
Message-ID: <578298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/578298
X-GitHub-Login: silikeite
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Audacity 4.0.0 build fails with error in log.

### Steps to reproduce

Add audacity to packages.

### Minimal reproducer
```nix

```
### Expected behaviour

Build succeeds. (Alternatively, binaries already available in Hydra.)

### Screenshots

_No response_

### Relevant log output
```console
error: Cannot build '/nix/store/c5gjvlbfm5m490c8916xwi4d7lj5pnjf-audacity-4.0.0.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/bxq1xmglq2m95l0wjmxs2kr93mjk9hjl-audacity-4.0.0
       Last 25 log lines:
       >     • candidate 2: 'struct QQmlPrivate::AOTLookupValidation::Type'
       >       /nix/store/qfqa0b1fjxgl641xiwdhrlgbav6zr34a-qtdeclarative-6.12.0/include/QtQml/qqmlprivate.h:1317:12:
       >        1317 |     struct Type
       >             |            ^~~~
       > /build/audacity-4.0.0/build/muse/framework/extensions/qml/Muse/Extensions/.rcc/qmlcache/muse_extensions_qml_ExtensionsListPanel_qml.cpp:42:152: error: expected '}' before '{' token
       >    42 |         { Lookup{ Type{ u"Muse.UiComponents"_s, u"StyledFlickable"_s, u""_s, IsComposite::Yes, IsIC::No }, u"width"_s, u""_s }, PropertySignature{ Type{ u""_s, u"double"_s, u""_s, IsComposite::No, IsIC::No }, 7 } },
       >       |                                                                                                                                                  ~     ^
       > /build/audacity-4.0.0/build/muse/framework/extensions/qml/Muse/Extensions/.rcc/qmlcache/muse_extensions_qml_ExtensionsListPanel_qml.cpp:42:152: note: probably missing a comma or an operator before
       > /build/audacity-4.0.0/build/muse/framework/extensions/qml/Muse/Extensions/.rcc/qmlcache/muse_extensions_qml_ExtensionsListPanel_qml.cpp:43:5: error: could not convert '{{<expression error>, <expression error>}, {<expression error>, <expression error>}, {<expression error>, <expression error>}, {<expression error>, <expression error>}, {<expression error>, <expression error>}, {<expression error>, <expression error>}, {<expression error>, <expression error>}, {<expression error>, <expression error>}, {<expression error>, <expression error>}, {<expression error>, <expression error>}, {<expression error>, <expression error>}, {<expression error>, <expression error>}, {<expression error>, <expression error>}, {<expression error>, <expression error>}, {<expression error>, <expression error>}, {<expression error>, <expression error>}}' from '<brace-enclosed initializer list>' to 'QQmlPrivate::AOTLookupValidation::LookupSignatures' {aka 'QHash<QQmlPrivate::AOTLookupValidation::Lookup, std::variant<QQmlPrivate::AOTLookupValidation::PropertySignature, QQmlPrivate::AOTLookupValidation::EnumKeySignature, QQmlPrivate::AOTLookupValidation::MethodSignature> >'}
       >    43 |     };
       >       |     ^
       >       |     |
       >       |     <brace-enclosed initializer list>
       > [1643/3046] Building CXX object muse/framework/stubs/learn/qml/Muse/Learn/CMakeFiles/muse_learn_qml.dir/.qt/rcc/qrc_muse_learn_qml_raw_qml_0.cpp.o
       > [1644/3046] Building CXX object muse/framework/stubs/learn/qml/Muse/Learn/CMakeFiles/muse_learn_qml.dir/Unity/unity_0_cxx.cxx.o
       > [1645/3046] Building CXX object muse/framework/diagnostics/qml/Muse/Diagnostics/CMakeFiles/muse_diagnostics_qml.dir/Unity/unity_0_cxx.cxx.o
       > [1646/3046] Building CXX object muse/framework/dockwindow/qml/Muse/Dock/CMakeFiles/muse_dockwindow_qml.dir/Unity/unity_0_cxx.cxx.o
       > [1647/3046] Building CXX object muse/framework/extensions/qml/Muse/Extensions/CMakeFiles/muse_extensions_qml.dir/Unity/unity_1_cxx.cxx.o
       > [1648/3046] Building CXX object muse/framework/toast/qml/Muse/Toast/CMakeFiles/muse_toast_qml.dir/Unity/unity_0_cxx.cxx.o
       > [1649/3046] Building CXX object muse/framework/shortcuts/qml/Muse/Shortcuts/CMakeFiles/muse_shortcuts_qml.dir/Unity/unity_0_cxx.cxx.o
       > [1650/3046] Building CXX object muse/framework/multiwindows/CMakeFiles/muse_multiwindows.dir/Unity/unity_0_cxx.cxx.o
       > [1651/3046] Building CXX object muse/framework/interactive/CMakeFiles/muse_interactive.dir/Unity/unity_0_cxx.cxx.o
       > [1652/3046] Building CXX object src/appshell/CMakeFiles/appshell.dir/Unity/unity_0_cxx.cxx.o
       > [1653/3046] Building CXX object muse/framework/update/CMakeFiles/muse_update.dir/Unity/unity_0_cxx.cxx.o
       > ninja: build stopped: subcommand failed.
       For full logs, run:
         nix log /nix/store/c5gjvlbfm5m490c8916xwi4d7lj5pnjf-audacity-4.0.0.drv
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.57, NixOS, 26.11 (Zokor), 26.11.20261020.02c087f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - nixpkgs: `/nix/store/87lfqfz7mc5dm4w75qikxhd6lkr9jisr-source`

### Notify maintainers

@johnrichardrinehart @veprbl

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
GitHub: https://github.com/NixOS/nixpkgs/issues/578298
