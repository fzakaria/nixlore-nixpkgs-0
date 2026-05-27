From: "ariariarias" <ariariarias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: hyprlandPlugins.hyprsplit
Date: Wed, 27 May 2026 15:18:34 +0000
Message-ID: <524892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/524892
X-GitHub-Login: ariariarias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

1. Add `pkgs.hyprlandPlugins.hyprsplit` to `wayland.windowManager.hyprland.plugins` on an existing Hyprland Home Manager config.
2. Attempt to build, such as with `nixos-rebuild switch`.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/329717187

### Relevant log output

```console
hyprsplit> Running phase: unpackPhase
hyprsplit> unpacking source archive /nix/store/z1q3ihhj37rm3la3nrkv8cw9icdha3rc-source
hyprsplit> source root is source
hyprsplit> Running phase: patchPhase
hyprsplit> Running phase: updateAutotoolsGnuConfigScriptsPhase
hyprsplit> Running phase: configurePhase
hyprsplit> mesonConfigurePhase flags: --prefix=/nix/store/n9q2nymdyqrcfz388wq6iz6gmm8pi5j8-hyprsplit-0.54.2 --libdir=/nix/store/n9q2nymdyqrcfz388wq6iz6gmm8pi5j8-hyprsplit-0.54.2/lib --libexecdir=/nix/store/n9q2nymdyqrcfz388wq6iz6gmm8pi5j8-hyprsplit-0.54.2/libexec --bindir=/nix/store/n9q2nymdyqrcfz388wq6iz6gmm8pi5j8-hyprsplit-0.54.2/bin --sbindir=/nix/store/n9q2nymdyqrcfz388wq6iz6gmm8pi5j8-hyprsplit-0.54.2/sbin --includedir=/nix/store/n9q2nymdyqrcfz388wq6iz6gmm8pi5j8-hyprsplit-0.54.2/include --mandir=/nix/store/n9q2nymdyqrcfz388wq6iz6gmm8pi5j8-hyprsplit-0.54.2/share/man --infodir=/nix/store/n9q2nymdyqrcfz388wq6iz6gmm8pi5j8-hyprsplit-0.54.2/share/info --localedir=/nix/store/n9q2nymdyqrcfz388wq6iz6gmm8pi5j8-hyprsplit-0.54.2/share/locale -Dauto_features=enabled -Dwrap_mode=nodownload --buildtype=plain
hyprsplit> The Meson build system
hyprsplit> Version: 1.10.2
hyprsplit> Source dir: /build/source
hyprsplit> Build dir: /build/source/build
hyprsplit> Build type: native build
hyprsplit> Project name: hyprsplit
hyprsplit> Project version: 0.1
hyprsplit> C++ compiler for the host machine: g++ (gcc 15.2.0 "g++ (GCC) 15.2.0")
hyprsplit> C++ linker for the host machine: g++ ld.bfd 2.46
hyprsplit> Host machine cpu family: x86_64
hyprsplit> Host machine cpu: x86_64
hyprsplit> Found pkg-config: YES (/nix/store/1m05k7xgfnw6jc21xxk5681ni3ar97wf-pkg-config-wrapper-0.29.2/bin/pkg-config) 0.29.2
hyprsplit> Run-time dependency hyprland found: YES 0.55.2
hyprsplit> Run-time dependency pixman-1 found: YES 0.46.4
hyprsplit> Run-time dependency libdrm found: YES 2.4.133
hyprsplit> Build targets in project: 1
hyprsplit> hyprsplit 0.1
hyprsplit>   User defined options
hyprsplit>     auto_features: enabled
hyprsplit>     bindir       : /nix/store/n9q2nymdyqrcfz388wq6iz6gmm8pi5j8-hyprsplit-0.54.2/bin
hyprsplit>     buildtype    : plain
hyprsplit>     includedir   : /nix/store/n9q2nymdyqrcfz388wq6iz6gmm8pi5j8-hyprsplit-0.54.2/include
hyprsplit>     infodir      : /nix/store/n9q2nymdyqrcfz388wq6iz6gmm8pi5j8-hyprsplit-0.54.2/share/info
hyprsplit>     libdir       : /nix/store/n9q2nymdyqrcfz388wq6iz6gmm8pi5j8-hyprsplit-0.54.2/lib
hyprsplit>     libexecdir   : /nix/store/n9q2nymdyqrcfz388wq6iz6gmm8pi5j8-hyprsplit-0.54.2/libexec
hyprsplit>     localedir    : /nix/store/n9q2nymdyqrcfz388wq6iz6gmm8pi5j8-hyprsplit-0.54.2/share/locale
hyprsplit>     mandir       : /nix/store/n9q2nymdyqrcfz388wq6iz6gmm8pi5j8-hyprsplit-0.54.2/share/man
hyprsplit>     prefix       : /nix/store/n9q2nymdyqrcfz388wq6iz6gmm8pi5j8-hyprsplit-0.54.2
hyprsplit>     sbindir      : /nix/store/n9q2nymdyqrcfz388wq6iz6gmm8pi5j8-hyprsplit-0.54.2/sbin
hyprsplit>     wrap_mode    : nodownload
hyprsplit> Found ninja-1.13.2 at /nix/store/7a235m7crqbb4h49sak20fqxpw3n7hr0-ninja-1.13.2/bin/ninja
hyprsplit> mesonConfigurePhase: enabled\ parallel\ building
hyprsplit> Running phase: buildPhase
hyprsplit> build flags: -j8
hyprsplit> [1/2] Compiling C++ object libhyprsplit.so.p/src_main.cpp.o
hyprsplit> FAILED: [code=1] libhyprsplit.so.p/src_main.cpp.o
hyprsplit> g++ -Ilibhyprsplit.so.p -I. -I.. -I/nix/store/df838hdn9lkj4l8n8a2x24670f1d754j-hyprland-0.55.2-dev/include -I/nix/store/df838hdn9lkj4l8n8a2x24670f1d754j-hyprland-0.55.2-dev/include/hyprland/protocols -I/nix/store/df838hdn9lkj4l8n8a2x24670f1d754j-hyprland-0.55.2-dev/include/hyprland -I/nix/store/df838hdn9lkj4l8n8a2x24670f1d754j-hyprland-0.55.2-dev/include/hyprland/src -I/nix/store/1hrzr18bnq51ji4gi1bwqj6kf3bqsjkn-aquamarine-0.11.0-dev/include -I/nix/store/rjadd507fdm0mxb5gy8xbygnszg22mg8-cairo-1.18.4-dev/include/cairo -I/nix/store/xxvp72sjvk902yd2z59gw3fmg6z4rcbm-freetype-2.14.2-dev/include/freetype2 -I/nix/store/xxvp72sjvk902yd2z59gw3fmg6z4rcbm-freetype-2.14.2-dev/include -I/nix/store/6fbkwxv11i13lsgq8w1lzlaxm4c2a90b-libxcb-1.17.0-dev/include -I/nix/store/ywm8wgbb0mi4r900ahjl9n0h4ld30lp9-hyprcursor-0.1.13-dev/include -I/nix/store/ik0jblharj7fx41055pxc1k1g31zqyx9-hyprgraphics-0.5.1-dev/include -I/nix/store/9lss7hs1q6fwzdl7fwylpd1hrpw1ypic-hyprlang-0.6.8-dev/include -I/nix/store/7ldsqpb3qhazribry5211c54bmmym8nb-hyprutils-0.13.1-dev/include -I/nix/store/0jngqd8asdfjk44si8yalhrrzvyk6azh-libglvnd-1.7.0-dev/include -I/nix/store/3i890jzxi73yrw268g2glpbqqgzgrv3p-libdrm-2.4.133-dev/include -I/nix/store/3i890jzxi73yrw268g2glpbqqgzgrv3p-libdrm-2.4.133-dev/include/libdrm -I/nix/store/zv7lcgbx27k37qvxhr1g77l45ibp1afv-libinput-1.31.1-dev/include -I/nix/store/rlzm88ay9s27biynqbypdsjb64lypacy-libxkbcommon-1.13.1-dev/include -I/nix/store/v3jm5z02mx668hx7gwd9kwxqxpfyd62i-wayland-1.25.0-dev/include -I/nix/store/z0yk4piqi4m776xrl5m1y1hvsn5g2p8g-libxcb-errors-1.0.1-dev/include -I/nix/store/d1ifwrvdbmlbaf5bdwbx5b2yh9c58sjk-libxcb-wm-0.4.2-dev/include -I/nix/store/hm1ms40h2srvff9kznnj9rj40cc6qcax-pixman-0.46.4/include/pixman-1 -fdiagnostics-color=always -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -std=c++23 -DWLR_USE_UNSTABLE -fPIC -MD -MQ libhyprsplit.so.p/src_main.cpp.o -MF libhyprsplit.so.p/src_main.cpp.o.d -o libhyprsplit.so.p/src_main.cpp.o -c ../src/main.cpp
hyprsplit> ../src/main.cpp: In function 'void ensureGoodWorkspaces()':
hyprsplit> ../src/main.cpp:186:32: error: aggregate 'SWorkspaceRule wsRule' has incomplete type and cannot be defined
hyprsplit>   186 |                 SWorkspaceRule wsRule;
hyprsplit>       |                                ^~~~~~
hyprsplit> ../src/main.cpp:194:54: error: 'g_pConfigManager' was not declared in this scope; did you mean 'g_pInputManager'?
hyprsplit>   194 |                 const auto IT = std::ranges::find_if(g_pConfigManager->m_workspaceRules,
hyprsplit>       |                                                      ^~~~~~~~~~~~~~~~
hyprsplit>       |                                                      g_pInputManager
hyprsplit> ../src/main.cpp: In function 'SDispatchResult swapActiveWorkspaces(std::string)':
hyprsplit> ../src/main.cpp:339:69: error: 'class Desktop::History::CWorkspaceHistoryTracker' has no member named 'dataFor'
hyprsplit>   339 |     auto workspacePrevDataA = Desktop::History::workspaceTracker()->dataFor(PWORKSPACEA);
hyprsplit>       |                                                                     ^~~~~~~
hyprsplit> ../src/main.cpp:340:69: error: 'class Desktop::History::CWorkspaceHistoryTracker' has no member named 'dataFor'
hyprsplit>   340 |     auto workspacePrevDataB = Desktop::History::workspaceTracker()->dataFor(PWORKSPACEB);
hyprsplit>       |                                                                     ^~~~~~~
hyprsplit> ../src/main.cpp: In function 'void onMonitorRemoved(PHLMONITOR)':
hyprsplit> ../src/main.cpp:438:23: error: 'g_pConfigManager' was not declared in this scope; did you mean 'g_pInputManager'?
hyprsplit>   438 |         std::erase_if(g_pConfigManager->m_workspaceRules, [&](SWorkspaceRule const& rule) { return rule.layoutopts.contains("hyprsplit") && RANGE.contains(rule.workspaceId); });
hyprsplit>       |                       ^~~~~~~~~~~~~~~~
hyprsplit>       |                       g_pInputManager
hyprsplit> ../src/main.cpp: In lambda function:
hyprsplit> ../src/main.cpp:438:100: error: invalid use of incomplete type 'const struct SWorkspaceRule'
hyprsplit>   438 |         std::erase_if(g_pConfigManager->m_workspaceRules, [&](SWorkspaceRule const& rule) { return rule.layoutopts.contains("hyprsplit") && RANGE.contains(rule.workspaceId); });
hyprsplit>       |                                                                                                    ^~~~
hyprsplit> In file included from ../src/main.cpp:12:
hyprsplit> /nix/store/df838hdn9lkj4l8n8a2x24670f1d754j-hyprland-0.55.2-dev/include/hyprland/src/Compositor.hpp:19:8: note: forward declaration of 'struct SWorkspaceRule'
hyprsplit>    19 | struct SWorkspaceRule;
hyprsplit>       |        ^~~~~~~~~~~~~~
hyprsplit> ../src/main.cpp:438:156: error: invalid use of incomplete type 'const struct SWorkspaceRule'
hyprsplit>   438 |         std::erase_if(g_pConfigManager->m_workspaceRules, [&](SWorkspaceRule const& rule) { return rule.layoutopts.contains("hyprsplit") && RANGE.contains(rule.workspaceId); });
hyprsplit>       |                                                                                                                                                            ^~~~
hyprsplit> /nix/store/df838hdn9lkj4l8n8a2x24670f1d754j-hyprland-0.55.2-dev/include/hyprland/src/Compositor.hpp:19:8: note: forward declaration of 'struct SWorkspaceRule'
hyprsplit>    19 | struct SWorkspaceRule;
hyprsplit>       |        ^~~~~~~~~~~~~~
hyprsplit> ../src/main.cpp: In function 'PLUGIN_DESCRIPTION_INFO pluginInit(void*)':
hyprsplit> ../src/main.cpp:505:32: warning: 'bool HyprlandAPI::addConfigValue(void*, const std::string&, const Hyprlang::CConfigValue&)' is deprecated [-Wdeprecated-declarations]
hyprsplit>   505 |     HyprlandAPI::addConfigValue(PHANDLE, "plugin:hyprsplit:num_workspaces", Hyprlang::INT{10});
hyprsplit>       |     ~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
hyprsplit> In file included from ../src/globals.hpp:6,
hyprsplit>                  from ../src/main.cpp:1:
hyprsplit> /nix/store/df838hdn9lkj4l8n8a2x24670f1d754j-hyprland-0.55.2-dev/include/hyprland/src/plugins/PluginAPI.hpp:140:33: note: declared here
hyprsplit>   140 |     APICALL [[deprecated]] bool addConfigValue(HANDLE handle, const std::string& name, const Hyprlang::CConfigValue& value);
hyprsplit>       |                                 ^~~~~~~~~~~~~~
hyprsplit> ../src/main.cpp:506:32: warning: 'bool HyprlandAPI::addConfigValue(void*, const std::string&, const Hyprlang::CConfigValue&)' is deprecated [-Wdeprecated-declarations]
hyprsplit>   506 |     HyprlandAPI::addConfigValue(PHANDLE, "plugin:hyprsplit:persistent_workspaces", Hyprlang::INT{0});
hyprsplit>       |     ~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
hyprsplit> /nix/store/df838hdn9lkj4l8n8a2x24670f1d754j-hyprland-0.55.2-dev/include/hyprland/src/plugins/PluginAPI.hpp:140:33: note: declared here
hyprsplit>   140 |     APICALL [[deprecated]] bool addConfigValue(HANDLE handle, const std::string& name, const Hyprlang::CConfigValue& value);
hyprsplit>       |                                 ^~~~~~~~~~~~~~
hyprsplit> ../src/main.cpp: In function 'void pluginExit()':
hyprsplit> ../src/main.cpp:539:23: error: 'g_pConfigManager' was not declared in this scope; did you mean 'g_pInputManager'?
hyprsplit>   539 |         std::erase_if(g_pConfigManager->m_workspaceRules, [](SWorkspaceRule const& rule) { return rule.layoutopts.contains("hyprsplit"); });
hyprsplit>       |                       ^~~~~~~~~~~~~~~~
hyprsplit>       |                       g_pInputManager
hyprsplit> ../src/main.cpp: In lambda function:
hyprsplit> ../src/main.cpp:539:99: error: invalid use of incomplete type 'const struct SWorkspaceRule'
hyprsplit>   539 |         std::erase_if(g_pConfigManager->m_workspaceRules, [](SWorkspaceRule const& rule) { return rule.layoutopts.contains("hyprsplit"); });
hyprsplit>       |                                                                                                   ^~~~
hyprsplit> /nix/store/df838hdn9lkj4l8n8a2x24670f1d754j-hyprland-0.55.2-dev/include/hyprland/src/Compositor.hpp:19:8: note: forward declaration of 'struct SWorkspaceRule'
hyprsplit>    19 | struct SWorkspaceRule;
hyprsplit>       |        ^~~~~~~~~~~~~~
hyprsplit> ninja: build stopped: subcommand failed.
error: builder for '/nix/store/2zg733ngjpcppw80y432diizzn9vygkb-hyprsplit-0.54.2.drv' failed with exit code 1;
       last 25 log lines:
       >       |     ~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
       > In file included from ../src/globals.hpp:6,
       >                  from ../src/main.cpp:1:
       > /nix/store/df838hdn9lkj4l8n8a2x24670f1d754j-hyprland-0.55.2-dev/include/hyprland/src/plugins/PluginAPI.hpp:140:33: note: declared here
       >   140 |     APICALL [[deprecated]] bool addConfigValue(HANDLE handle, const std::string& name, const Hyprlang::CConfigValue& value);
       >       |                                 ^~~~~~~~~~~~~~
       > ../src/main.cpp:506:32: warning: 'bool HyprlandAPI::addConfigValue(void*, const std::string&, const Hyprlang::CConfigValue&)' is deprecated [-Wdeprecated-declarations]
       >   506 |     HyprlandAPI::addConfigValue(PHANDLE, "plugin:hyprsplit:persistent_workspaces", Hyprlang::INT{0});
       >       |     ~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
       > /nix/store/df838hdn9lkj4l8n8a2x24670f1d754j-hyprland-0.55.2-dev/include/hyprland/src/plugins/PluginAPI.hpp:140:33: note: declared here
       >   140 |     APICALL [[deprecated]] bool addConfigValue(HANDLE handle, const std::string& name, const Hyprlang::CConfigValue& value);
       >       |                                 ^~~~~~~~~~~~~~
       > ../src/main.cpp: In function 'void pluginExit()':
       > ../src/main.cpp:539:23: error: 'g_pConfigManager' was not declared in this scope; did you mean 'g_pInputManager'?
       >   539 |         std::erase_if(g_pConfigManager->m_workspaceRules, [](SWorkspaceRule const& rule) { return rule.layoutopts.contains("hyprsplit"); });
       >       |                       ^~~~~~~~~~~~~~~~
       >       |                       g_pInputManager
       > ../src/main.cpp: In lambda function:
       > ../src/main.cpp:539:99: error: invalid use of incomplete type 'const struct SWorkspaceRule'
       >   539 |         std::erase_if(g_pConfigManager->m_workspaceRules, [](SWorkspaceRule const& rule) { return rule.layoutopts.contains("hyprsplit"); });
       >       |                                                                                                   ^~~~
       > /nix/store/df838hdn9lkj4l8n8a2x24670f1d754j-hyprland-0.55.2-dev/include/hyprland/src/Compositor.hpp:19:8: note: forward declaration of 'struct SWorkspaceRule'
       >    19 | struct SWorkspaceRule;
       >       |        ^~~~~~~~~~~~~~
       > ninja: build stopped: subcommand failed.
       For full logs, run:
              nix log /nix/store/2zg733ngjpcppw80y432diizzn9vygkb-hyprsplit-0.54.2.drv
error: 1 dependencies of derivation '/nix/store/nl1243g7j3zzawcb6r7bql9lf2g8vrm0-hm_hyprhyprland.conf.drv' failed to build
```

### Additional context

Issue began with https://github.com/NixOS/nixpkgs/pull/519692. Hyprsplit has since been rewritten into a lua library, but there seems to be no official release of the new lua version outside of directly cloning the repository.

As a work around in the mean time, hyprsplit has its own flake for the lua version.

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 7.0.5, NixOS, 26.05 (Yarara), 26.05.20260510.da5ad66`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.95.2`
 - nixpkgs: `/nix/store/vp1i814m5cqfzh22bl76s1k9bc8iikkv-source`

### Notify maintainers

@aacebedo 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/524892
