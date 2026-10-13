From: "emenel" <emenel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: plugdata
Date: Tue, 13 Oct 2026 12:51:01 +0000
Message-ID: <573588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/573588
X-GitHub-Login: emenel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

add plugdata package to profile

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/347900158

### Relevant log output

```console
error: Cannot build '/nix/store/mpb0png5ryn78c4dkvygnqm4v9qljv28-plugdata-0.9.3-2.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/rsza1lq842ia9alwvvnyvjg1zkxiy4wp-plugdata-0.9.3-2
       Last 25 log lines:
       > collect2: error: ld returned 1 exit status
       > make[2]: *** [CMakeFiles/plugdata_LV2.dir/build.make:320: /build/source/Plugins/LV2/plugdata.lv2/libplugdata.so] Error 1
       > make[1]: *** [CMakeFiles/Makefile2:884: CMakeFiles/plugdata_LV2.dir/all] Error 2
       > [100%] Built target plugdata_CLAP
       > [100%] Linking CXX shared module /build/source/Plugins/VST3/plugdata-fx.vst3/Contents/x86_64-linux/plugdata-fx.so
       > [100%] Linking CXX shared module /build/source/Plugins/VST3/plugdata.vst3/Contents/x86_64-linux/plugdata.so
       > /nix/store/y5sgl0vvrpbcwgjwpjs60r1hg0gi7i0n-binutils-2.46/bin/ld.bfd: libplugdata_core.a(PluginEditor.cpp.o): in function `PlugDataWindow::closeButtonPressed()':
       > PluginEditor.cpp:(.text._ZN14PlugDataWindow18closeButtonPressedEv[_ZN14PlugDataWindow18closeButtonPressedEv]+0x1): undefined reference to `PlugDataWindow::closeAllPatches()'
       > /nix/store/y5sgl0vvrpbcwgjwpjs60r1hg0gi7i0n-binutils-2.46/bin/ld.bfd: libplugdata_core.a(PluginEditor.cpp.o): in function `PluginEditor::quit(bool)':
       > PluginEditor.cpp:(.text._ZN12PluginEditor4quitEb+0xb2): undefined reference to `PlugDataWindow::closeAllPatches()'
       > /nix/store/y5sgl0vvrpbcwgjwpjs60r1hg0gi7i0n-binutils-2.46/bin/ld.bfd: libplugdata_core.a(PluginEditor.cpp.o): in function `PluginEditor::perform(juce::ApplicationCommandTarget::InvocationInfo const&)':
       > PluginEditor.cpp:(.text._ZN12PluginEditor7performERKN4juce24ApplicationCommandTarget14InvocationInfoE+0x1233): undefined reference to `PlugDataWindow::closeAllPatches()'
       > /nix/store/y5sgl0vvrpbcwgjwpjs60r1hg0gi7i0n-binutils-2.46/bin/ld.bfd: libplugdata_core.a(PluginEditor.cpp.o): in function `PlugDataWindow::closeButtonPressed()':
       > PluginEditor.cpp:(.text._ZN14PlugDataWindow18closeButtonPressedEv[_ZN14PlugDataWindow18closeButtonPressedEv]+0x1): undefined reference to `PlugDataWindow::closeAllPatches()'
       > /nix/store/y5sgl0vvrpbcwgjwpjs60r1hg0gi7i0n-binutils-2.46/bin/ld.bfd: libplugdata_core.a(PluginEditor.cpp.o): in function `PluginEditor::quit(bool)':
       > PluginEditor.cpp:(.text._ZN12PluginEditor4quitEb+0xb2): undefined reference to `PlugDataWindow::closeAllPatches()'
       > /nix/store/y5sgl0vvrpbcwgjwpjs60r1hg0gi7i0n-binutils-2.46/bin/ld.bfd: libplugdata_core.a(PluginEditor.cpp.o): in function `PluginEditor::perform(juce::ApplicationCommandTarget::InvocationInfo const&)':
       > PluginEditor.cpp:(.text._ZN12PluginEditor7performERKN4juce24ApplicationCommandTarget14InvocationInfoE+0x1233): undefined reference to `PlugDataWindow::closeAllPatches()'
       > collect2: error: ld returned 1 exit status
       > make[2]: *** [CMakeFiles/plugdata_fx_VST3.dir/build.make:320: /build/source/Plugins/VST3/plugdata-fx.vst3/Contents/x86_64-linux/plugdata-fx.so] Error 1
       > make[1]: *** [CMakeFiles/Makefile2:1196: CMakeFiles/plugdata_fx_VST3.dir/all] Error 2
       > collect2: error: ld returned 1 exit status
       > make[2]: *** [CMakeFiles/plugdata_VST3.dir/build.make:320: /build/source/Plugins/VST3/plugdata.vst3/Contents/x86_64-linux/plugdata.so] Error 1
       > make[1]: *** [CMakeFiles/Makefile2:970: CMakeFiles/plugdata_VST3.dir/all] Error 2
       > make: *** [Makefile:156: all] Error 2
       For full logs, run:
         nix log /nix/store/mpb0png5ryn78c4dkvygnqm4v9qljv28-plugdata-0.9.3-2.drv
```

### Additional context

_No response_

### System metadata

system: "x86_64-linux", multi-user?: no, version: nix-env (Nix) 2.32.8

### Notify maintainers

@PowerUser64 @l1npengtul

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
GitHub: https://github.com/NixOS/nixpkgs/issues/573588
