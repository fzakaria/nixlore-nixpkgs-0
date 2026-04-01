From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] glaze: 7.1.0 -> 7.2.2
Date: Wed, 01 Apr 2026 22:03:11 +0000
Message-ID: <504129.c4173231245@nixpkgs.nixlore.dev>
In-Reply-To: <504129@nixpkgs.nixlore.dev>
References: <504129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504129#issuecomment-4173231245
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#504129](https://github.com/NixOS/nixpkgs/pull/504129)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 504129`
Commit: [`f34b5e5b67f94c2ea421aef8ee208eeb4da14c50`](https://github.com/NixOS/nixpkgs/commit/f34b5e5b67f94c2ea421aef8ee208eeb4da14c50) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f34b5e5b67f94c2ea421aef8ee208eeb4da14c50..pull/504129/head))
Merge: [`069986973945d02653ec416b3c2d457ed8d1ecc7`](https://github.com/NixOS/nixpkgs/commit/069986973945d02653ec416b3c2d457ed8d1ecc7)

Logs: https://github.com/NickCao/nixpkgs-review-gha/actions/runs/23870735826

---
### `x86_64-linux`

  :x: 12 packages failed to build:

- hyprlandPlugins.borders-plus-plus
- hyprlandPlugins.csgo-vulkan-fix
- hyprlandPlugins.hyprbars
- hyprlandPlugins.hyprexpo
- hyprlandPlugins.hyprfocus
- hyprlandPlugins.hyprgrass
- hyprlandPlugins.hyprscrolling
- hyprlandPlugins.hyprspace
- hyprlandPlugins.hyprsplit
- hyprlandPlugins.hyprtrails
- hyprlandPlugins.hyprwinwrap
- hyprlandPlugins.xtra-dispatchers

  :white_check_mark: 22 packages built:

- contour
- contour.terminfo
- glaze
- grimblast
- hdrop
- hyprland
- hyprland.dev
- hyprland.man
- hyprlandPlugins.hy3
- hyprlandPlugins.hypr-darkwindow
- hyprlandPlugins.hypr-dynamic-cursors
- hyprpanel
- hyprshade
- hyprshade.dist
- hyprshell
- hyprshot
- hyprshutdown
- nwg-panel
- nwg-panel.dist
- termbench-pro
- vicinae
- xdg-desktop-portal-hyprland

---

Error logs: `x86_64-linux`

hyprlandPlugins.borders-plus-plus
<pre>   48 |     static auto P = HyprlandAPI::registerCallbackDynamic(PHANDLE, &quot;openWindow&quot;, [&amp;](void* self, SCallbackInfo&amp; info, std::any data) { onNewWindow(self, data); });
      |                                                                                                 ^~~~~~~~~~~~~
      |                                                                                                 SCallstackFrameInfo
/build/borders-plus-plus/main.cpp:48:57: warning: &#x27;SP&lt;Hypr_dummyClass&gt; HyprlandAPI::registerCallbackDynamic(void*, const std::string&amp;, HOOK_CALLBACK_FN)&#x27; is deprecated [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
   48 |     static auto P = HyprlandAPI::registerCallbackDynamic(PHANDLE, &quot;openWindow&quot;, [&amp;](void* self, SCallbackInfo&amp; info, std::any data) { onNewWindow(self, data); });
      |                     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
In file included from /build/borders-plus-plus/globals.hpp:3,
                 from /build/borders-plus-plus/main.cpp:12:
/nix/store/nddn1fhcvikabp5kcvmzvhb2rxqp2rgj-hyprland-0.54.3-dev/include/hyprland/src/plugins/PluginAPI.hpp:163:63: note: declared here
  163 |     APICALL [[deprecated]] [[nodiscard]] SP&lt;HOOK_CALLBACK_FN&gt; registerCallbackDynamic(HANDLE handle, const std::string&amp; event, HOOK_CALLBACK_FN fn);
      |                                                               ^~~~~~~~~~~~~~~~~~~~~~~
/build/borders-plus-plus/main.cpp:48:81: error: could not convert &#x27;&lt;lambda closure object&gt;pluginInit(void*)::&lt;lambda(void*, int&amp;, std::any)&gt;()&#x27; from &#x27;pluginInit(void*)::&lt;lambda(void*, int&amp;, std::any)&gt;&#x27; to &#x27;HOOK_CALLBACK_FN&#x27; {aka &#x27;Hypr_dummyClass&#x27;}
   48 |     static auto P = HyprlandAPI::registerCallbackDynamic(PHANDLE, &quot;openWindow&quot;, [&amp;](void* self, SCallbackInfo&amp; info, std::any data) { onNewWindow(self, data); });
      |                                                                                 ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
      |                                                                                 |
      |                                                                                 pluginInit(void*)::&lt;lambda(void*, int&amp;, std::any)&gt;
make[2]: *** [CMakeFiles/borders-plus-plus.dir/build.make:121: CMakeFiles/borders-plus-plus.dir/main.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/borders-plus-plus.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

hyprlandPlugins.csgo-vulkan-fix
<pre>[K~~~~~~~~~~~~~~~
  130 |
      |
  131 |         static auto* const RESX   = (Hyprlang::INT* const*)HyprlandAPI::getConfigValue(PHANDLE, &quot;plugin:csgo-vulkan-fix:res_w&quot;)-&gt;getDataStaticPtr();
      |         ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
  132 |         static auto* const RESY   = (Hyprlang::INT* const*)HyprlandAPI::getConfigValue(PHANDLE, &quot;plugin:csgo-vulkan-fix:res_h&quot;)-&gt;getDataStaticPtr();
      |         ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
  133 |         static auto* const PCLASS = (Hyprlang::STRING const*)HyprlandAPI::getConfigValue(PHANDLE, &quot;plugin:csgo-vulkan-fix:class&quot;)-&gt;getDataStaticPtr();
      |         ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
  134 |
      |
  135 |         g_appConfigs.emplace_back(SAppConfig{.szClass = *PCLASS, .res = Vector2D{(int)**RESX, (int)**RESY}});
      |         ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
  136 |     });
      |     ~
make[2]: *** [CMakeFiles/csgo-vulkan-fix.dir/build.make:93: CMakeFiles/csgo-vulkan-fix.dir/main.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/csgo-vulkan-fix.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

hyprlandPlugins.hyprbars
<pre>      |                                                           pluginInit(void*)::&lt;lambda(void*, int&amp;, std::any)&gt;
/build/hyprbars/main.cpp:154:103: error: &#x27;SCallbackInfo&#x27; has not been declared; did you mean &#x27;SCallstackFrameInfo&#x27;?
  154 |     static auto P4 = HyprlandAPI::registerCallbackDynamic(PHANDLE, &quot;preConfigReload&quot;, [&amp;](void* self, SCallbackInfo&amp; info, std::any data) { onPreConfigReload(); });
      |                                                                                                       ^~~~~~~~~~~~~
      |                                                                                                       SCallstackFrameInfo
/build/hyprbars/main.cpp:154:58: warning: &#x27;SP&lt;Hypr_dummyClass&gt; HyprlandAPI::registerCallbackDynamic(void*, const std::string&amp;, HOOK_CALLBACK_FN)&#x27; is deprecated [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
  154 |     static auto P4 = HyprlandAPI::registerCallbackDynamic(PHANDLE, &quot;preConfigReload&quot;, [&amp;](void* self, SCallbackInfo&amp; info, std::any data) { onPreConfigReload(); });
      |                      ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/nddn1fhcvikabp5kcvmzvhb2rxqp2rgj-hyprland-0.54.3-dev/include/hyprland/src/plugins/PluginAPI.hpp:163:63: note: declared here
  163 |     APICALL [[deprecated]] [[nodiscard]] SP&lt;HOOK_CALLBACK_FN&gt; registerCallbackDynamic(HANDLE handle, const std::string&amp; event, HOOK_CALLBACK_FN fn);
      |                                                               ^~~~~~~~~~~~~~~~~~~~~~~
/build/hyprbars/main.cpp:154:87: error: could not convert &#x27;&lt;lambda closure object&gt;pluginInit(void*)::&lt;lambda(void*, int&amp;, std::any)&gt;()&#x27; from &#x27;pluginInit(void*)::&lt;lambda(void*, int&amp;, std::any)&gt;&#x27; to &#x27;HOOK_CALLBACK_FN&#x27; {aka &#x27;Hypr_dummyClass&#x27;}
  154 |     static auto P4 = HyprlandAPI::registerCallbackDynamic(PHANDLE, &quot;preConfigReload&quot;, [&amp;](void* self, SCallbackInfo&amp; info, std::any data) { onPreConfigReload(); });
      |                                                                                       ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
      |                                                                                       |
      |                                                                                       pluginInit(void*)::&lt;lambda(void*, int&amp;, std::any)&gt;
make[2]: *** [CMakeFiles/hyprbars.dir/build.make:79: CMakeFiles/hyprbars.dir/BarPassElement.cpp.o] Error 1
make[2]: *** [CMakeFiles/hyprbars.dir/build.make:121: CMakeFiles/hyprbars.dir/main.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/hyprbars.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

hyprlandPlugins.hyprexpo
<pre>In file included from /build/hyprexpo/OverviewPassElement.cpp:3:
/build/hyprexpo/overview.hpp:9:10: fatal error: hyprland/src/managers/HookSystemManager.hpp: No such file or directory
    9 | #include &lt;hyprland/src/managers/HookSystemManager.hpp&gt;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make[2]: *** [CMakeFiles/hyprexpo.dir/build.make:93: CMakeFiles/hyprexpo.dir/OverviewPassElement.cpp.o] Error 1
In file included from /build/hyprexpo/overview.cpp:1:
/build/hyprexpo/overview.hpp:9:10: fatal error: hyprland/src/managers/HookSystemManager.hpp: No such file or directory
    9 | #include &lt;hyprland/src/managers/HookSystemManager.hpp&gt;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make[2]: *** [CMakeFiles/hyprexpo.dir/build.make:135: CMakeFiles/hyprexpo.dir/overview.cpp.o] Error 1
In file included from /build/hyprexpo/main.cpp:18:
/build/hyprexpo/overview.hpp:9:10: fatal error: hyprland/src/managers/HookSystemManager.hpp: No such file or directory
    9 | #include &lt;hyprland/src/managers/HookSystemManager.hpp&gt;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make[2]: *** [CMakeFiles/hyprexpo.dir/build.make:121: CMakeFiles/hyprexpo.dir/main.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/hyprexpo.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

hyprlandPlugins.hyprfocus
<pre>    CMAKE_INSTALL_LOCALEDIR
    CMAKE_INSTALL_MANDIR
    CMAKE_INSTALL_SBINDIR

-- Build files have been written to: /build/hyprfocus/build
cmake: enabled parallel building
cmake: enabled parallel installing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: -j4 SHELL=/nix/store/v8sa6r6q037ihghxfbwzjj4p59v2x0pv-bash-5.3p9/bin/bash
[ 33%] Building CXX object CMakeFiles/hyprfocus.dir/CMakeFiles/4.1.2/CompilerIdCXX/CMakeCXXCompilerId.cpp.o
[ 66%] Building CXX object CMakeFiles/hyprfocus.dir/main.cpp.o
/build/hyprfocus/main.cpp:16:10: fatal error: hyprland/src/managers/LayoutManager.hpp: No such file or directory
   16 | #include &lt;hyprland/src/managers/LayoutManager.hpp&gt;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make[2]: *** [CMakeFiles/hyprfocus.dir/build.make:93: CMakeFiles/hyprfocus.dir/main.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/hyprfocus.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

hyprlandPlugins.hyprgrass
<pre>mesonConfigurePhase: enabled\ parallel\ building
configurePhase completed in 39 seconds
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: -j4
[1/14] Compiling C++ object src/gestures/libgestures.a.p/Shared.cpp.o
[2/14] Compiling C++ object src/gestures/libgestures.a.p/CompletedGesture.cpp.o
[3/14] Compiling C++ object src/gestures/libgestures.a.p/DragGesture.cpp.o
[4/14] Compiling C++ object src/gestures/libgestures.a.p/Actions.cpp.o
[5/14] Compiling C++ object src/libhyprgrass.so.p/main.cpp.o
FAILED: [code=1] src/libhyprgrass.so.p/main.cpp.o
g++ -Isrc/libhyprgrass.so.p -Isrc -I../src -I/nix/store/y56is5mi61lm904hrrd4imdkkzy93asz-wf-touch-0-unstable-2021-03-19-dev/include -I/nix/store/df6d1ggswpdwjyj36zwh93ayhvn0nnpk-glm-1.0.2/include -I/nix/store/869g80af12y5n3dhbckh19w8p3w64s5z-pixman-0.46.4/include/pixman-1 -I/nix/store/zj092hkwgq72k5vhqnq1wfgw3jhgi3vi-libinput-1.29.2-dev/include -I/nix/store/qzg6fshx9s4ivmm38jmnijkmhzz87h2j-wayland-1.24.0-dev/include -I/nix/store/zx63hp3fkaznmi35hcpc2kkbhp2pq5hz-libxkbcommon-1.13.1-dev/include -I/nix/store/nm8vpqbxi7qx1dgq5nb4arj0hqhbxvby-libdrm-2.4.131-dev/include -I/nix/store/nm8vpqbxi7qx1dgq5nb4arj0hqhbxvby-libdrm-2.4.131-dev/include/libdrm -I/nix/store/nddn1fhcvikabp5kcvmzvhb2rxqp2rgj-hyprland-0.54.3-dev/include -I/nix/store/nddn1fhcvikabp5kcvmzvhb2rxqp2rgj-hyprland-0.54.3-dev/include/hyprland/protocols -I/nix/store/nddn1fhcvikabp5kcvmzvhb2rxqp2rgj-hyprland-0.54.3-dev/include/hyprland -I/nix/store/1bzr5n2jqpf7djpnnsv0ddvvgsks96ys-aquamarine-0.10.0-dev/include -I/nix/store/xzag246knkmldq4x4g1gkd2nz0baa6mi-cairo-1.18.4-dev/include/cairo -I/nix/store/272w1q8sg6qmglcw6xfnb4qixzzryyqb-freetype-2.13.3-dev/include/freetype2 -I/nix/store/272w1q8sg6qmglcw6xfnb4qixzzryyqb-freetype-2.13.3-dev/include -I/nix/store/8kay87gsbppxqxakv9h5p94r7zsis1sp-libxcb-1.17.0-dev/include -I/nix/store/jhxz9wg6zjvv67xzc1k6ai6ny5lrig5k-hyprcursor-0.1.13-dev/include -I/nix/store/9jf3z1f1aikn7da90bjm3ihnrn9nc1pz-hyprgraphics-0.5.0-dev/include -I/nix/store/pb0i7hsniabqfjx32v0a68p29x55y901-hyprlang-0.6.8-dev/include -I/nix/store/zzi6mbfy27qrf4l8a52mdj4dpl66z864-hyprutils-0.11.1-dev/include -I/nix/store/wznk7qyvi5v6qwd4a673v3f6zx6ngn9i-libglvnd-1.7.0-dev/include -I/nix/store/n29rdpw26zp5pggkl9vjns12qmki6gik-libxcb-errors-1.0.1-dev/include -I/nix/store/qhr2rq3z42ikdwhvca50abffm1sm0a20-libxcb-wm-0.4.2-dev/include -fdiagnostics-color=always -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -std=c++23 -fPIC -DWLR_USE_UNSTABLE -MD -MQ src/libhyprgrass.so.p/main.cpp.o -MF src/libhyprgrass.so.p/main.cpp.o.d -o src/libhyprgrass.so.p/main.cpp.o -c ../src/main.cpp
../src/main.cpp:5:10: fatal error: src/managers/HookSystemManager.hpp: No such file or directory
    5 | #include &quot;src/managers/HookSystemManager.hpp&quot;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
[6/14] Compiling C++ object src/gestures/libgestures.a.p/Gestures.cpp.o
[7/14] Compiling C++ object src/gestures/test/test-gestures.p/MockGestureManager.cpp.o
[8/14] Compiling C++ object src/gestures/test/test-gestures.p/test.cpp.o
ninja: build stopped: subcommand failed.</pre>

hyprlandPlugins.hyprscrolling
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: -j4 SHELL=/nix/store/v8sa6r6q037ihghxfbwzjj4p59v2x0pv-bash-5.3p9/bin/bash
[ 25%] Building CXX object CMakeFiles/hyprscrolling.dir/main.cpp.o
[ 50%] Building CXX object CMakeFiles/hyprscrolling.dir/CMakeFiles/4.1.2/CompilerIdCXX/CMakeCXXCompilerId.cpp.o
[ 75%] Building CXX object CMakeFiles/hyprscrolling.dir/Scrolling.cpp.o
In file included from /build/hyprscrolling/Scrolling.cpp:1:
/build/hyprscrolling/Scrolling.hpp:4:10: fatal error: hyprland/src/layout/IHyprLayout.hpp: No such file or directory
    4 | #include &lt;hyprland/src/layout/IHyprLayout.hpp&gt;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make[2]: *** [CMakeFiles/hyprscrolling.dir/build.make:79: CMakeFiles/hyprscrolling.dir/Scrolling.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
In file included from /build/hyprscrolling/main.cpp:20:
/build/hyprscrolling/Scrolling.hpp:4:10: fatal error: hyprland/src/layout/IHyprLayout.hpp: No such file or directory
    4 | #include &lt;hyprland/src/layout/IHyprLayout.hpp&gt;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make[2]: *** [CMakeFiles/hyprscrolling.dir/build.make:107: CMakeFiles/hyprscrolling.dir/main.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/hyprscrolling.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

hyprlandPlugins.hyprspace
<pre>src/Globals.hpp:8:10: fatal error: hyprland/src/managers/LayoutManager.hpp: No such file or directory
    8 | #include &lt;hyprland/src/managers/LayoutManager.hpp&gt;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
In file included from src/Overview.cpp:2:
src/Globals.hpp:8:10: fatal error: hyprland/src/managers/LayoutManager.hpp: No such file or directory
    8 | #include &lt;hyprland/src/managers/LayoutManager.hpp&gt;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
In file included from src/Render.cpp:2:
src/Globals.hpp:8:10: fatal error: hyprland/src/managers/LayoutManager.hpp: No such file or directory
    8 | #include &lt;hyprland/src/managers/LayoutManager.hpp&gt;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
In file included from src/main.cpp:5:
src/Globals.hpp:8:10: fatal error: hyprland/src/managers/LayoutManager.hpp: No such file or directory
    8 | #include &lt;hyprland/src/managers/LayoutManager.hpp&gt;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make: *** [Makefile:7: all] Error 1</pre>

hyprlandPlugins.hyprsplit
<pre>    libexecdir   : /nix/store/m1i6p8inafv4sg5y6i115v2rf7klws5b-hyprsplit-0.53.1/libexec
    localedir    : /nix/store/m1i6p8inafv4sg5y6i115v2rf7klws5b-hyprsplit-0.53.1/share/locale
    mandir       : /nix/store/m1i6p8inafv4sg5y6i115v2rf7klws5b-hyprsplit-0.53.1/share/man
    prefix       : /nix/store/m1i6p8inafv4sg5y6i115v2rf7klws5b-hyprsplit-0.53.1
    sbindir      : /nix/store/m1i6p8inafv4sg5y6i115v2rf7klws5b-hyprsplit-0.53.1/sbin
    wrap_mode    : nodownload

Found ninja-1.13.2 at /nix/store/dfcn9xjmbsf8hlj2l2vfrl67d84ylczf-ninja-1.13.2/bin/ninja
mesonConfigurePhase: enabled\ parallel\ building
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: -j4
[1/2] Compiling C++ object libhyprsplit.so.p/src_main.cpp.o
FAILED: [code=1] libhyprsplit.so.p/src_main.cpp.o
g++ -Ilibhyprsplit.so.p -I. -I.. -I/nix/store/nddn1fhcvikabp5kcvmzvhb2rxqp2rgj-hyprland-0.54.3-dev/include -I/nix/store/nddn1fhcvikabp5kcvmzvhb2rxqp2rgj-hyprland-0.54.3-dev/include/hyprland/protocols -I/nix/store/nddn1fhcvikabp5kcvmzvhb2rxqp2rgj-hyprland-0.54.3-dev/include/hyprland -I/nix/store/1bzr5n2jqpf7djpnnsv0ddvvgsks96ys-aquamarine-0.10.0-dev/include -I/nix/store/xzag246knkmldq4x4g1gkd2nz0baa6mi-cairo-1.18.4-dev/include/cairo -I/nix/store/272w1q8sg6qmglcw6xfnb4qixzzryyqb-freetype-2.13.3-dev/include/freetype2 -I/nix/store/272w1q8sg6qmglcw6xfnb4qixzzryyqb-freetype-2.13.3-dev/include -I/nix/store/8kay87gsbppxqxakv9h5p94r7zsis1sp-libxcb-1.17.0-dev/include -I/nix/store/jhxz9wg6zjvv67xzc1k6ai6ny5lrig5k-hyprcursor-0.1.13-dev/include -I/nix/store/9jf3z1f1aikn7da90bjm3ihnrn9nc1pz-hyprgraphics-0.5.0-dev/include -I/nix/store/pb0i7hsniabqfjx32v0a68p29x55y901-hyprlang-0.6.8-dev/include -I/nix/store/zzi6mbfy27qrf4l8a52mdj4dpl66z864-hyprutils-0.11.1-dev/include -I/nix/store/wznk7qyvi5v6qwd4a673v3f6zx6ngn9i-libglvnd-1.7.0-dev/include -I/nix/store/nm8vpqbxi7qx1dgq5nb4arj0hqhbxvby-libdrm-2.4.131-dev/include -I/nix/store/nm8vpqbxi7qx1dgq5nb4arj0hqhbxvby-libdrm-2.4.131-dev/include/libdrm -I/nix/store/zj092hkwgq72k5vhqnq1wfgw3jhgi3vi-libinput-1.29.2-dev/include -I/nix/store/zx63hp3fkaznmi35hcpc2kkbhp2pq5hz-libxkbcommon-1.13.1-dev/include -I/nix/store/qzg6fshx9s4ivmm38jmnijkmhzz87h2j-wayland-1.24.0-dev/include -I/nix/store/n29rdpw26zp5pggkl9vjns12qmki6gik-libxcb-errors-1.0.1-dev/include -I/nix/store/qhr2rq3z42ikdwhvca50abffm1sm0a20-libxcb-wm-0.4.2-dev/include -I/nix/store/869g80af12y5n3dhbckh19w8p3w64s5z-pixman-0.46.4/include/pixman-1 -fdiagnostics-color=always -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -std=c++23 -DWLR_USE_UNSTABLE -fPIC -MD -MQ libhyprsplit.so.p/src_main.cpp.o -MF libhyprsplit.so.p/src_main.cpp.o.d -o libhyprsplit.so.p/src_main.cpp.o -c ../src/main.cpp
../src/main.cpp:17:10: fatal error: hyprland/src/managers/HookSystemManager.hpp: No such file or directory
   17 | #include &lt;hyprland/src/managers/HookSystemManager.hpp&gt;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
ninja: build stopped: subcommand failed.</pre>

hyprlandPlugins.hyprtrails
<pre>  140 |     g_pGlobalState-&gt;trailShader.setUniformMatrix3fv(SHADER_PROJ, 1, GL_FALSE, glMatrix.getMatrix());
      |                     ^~~~~~~~~~~
/build/hyprtrails/trail.cpp:249:33: error: &#x27;struct SGlobalState&#x27; has no member named &#x27;trailShader&#x27;
  249 |     glUniform4f(g_pGlobalState-&gt;trailShader.uniformLocations[SHADER_GRADIENT], thisboxopengl.x, thisboxopengl.y, thisboxopengl.w, thisboxopengl.h);
      |                                 ^~~~~~~~~~~
/build/hyprtrails/trail.cpp:250:33: error: &#x27;struct SGlobalState&#x27; has no member named &#x27;trailShader&#x27;
  250 |     glUniform4f(g_pGlobalState-&gt;trailShader.uniformLocations[SHADER_COLOR], COLOR.r, COLOR.g, COLOR.b, COLOR.a);
      |                                 ^~~~~~~~~~~
/build/hyprtrails/trail.cpp:256:43: error: &#x27;struct SGlobalState&#x27; has no member named &#x27;trailShader&#x27;
  256 |     glVertexAttribPointer(g_pGlobalState-&gt;trailShader.uniformLocations[SHADER_POS_ATTRIB], 2, GL_FLOAT, GL_FALSE, 0, (float*)points.data());
      |                                           ^~~~~~~~~~~
/build/hyprtrails/trail.cpp:258:47: error: &#x27;struct SGlobalState&#x27; has no member named &#x27;trailShader&#x27;
  258 |     glEnableVertexAttribArray(g_pGlobalState-&gt;trailShader.uniformLocations[SHADER_POS_ATTRIB]);
      |                                               ^~~~~~~~~~~
/build/hyprtrails/trail.cpp:278:48: error: &#x27;struct SGlobalState&#x27; has no member named &#x27;trailShader&#x27;
  278 |     glDisableVertexAttribArray(g_pGlobalState-&gt;trailShader.uniformLocations[SHADER_POS_ATTRIB]);
      |                                                ^~~~~~~~~~~
make[2]: *** [CMakeFiles/hyprtrails.dir/build.make:121: CMakeFiles/hyprtrails.dir/trail.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/hyprtrails.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

hyprlandPlugins.hyprwinwrap
<pre>    CMAKE_INSTALL_LOCALEDIR
    CMAKE_INSTALL_MANDIR
    CMAKE_INSTALL_SBINDIR

-- Build files have been written to: /build/hyprwinwrap/build
cmake: enabled parallel building
cmake: enabled parallel installing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: -j4 SHELL=/nix/store/v8sa6r6q037ihghxfbwzjj4p59v2x0pv-bash-5.3p9/bin/bash
[ 33%] Building CXX object CMakeFiles/hyprwinwrap.dir/CMakeFiles/4.1.2/CompilerIdCXX/CMakeCXXCompilerId.cpp.o
[ 66%] Building CXX object CMakeFiles/hyprwinwrap.dir/main.cpp.o
/build/hyprwinwrap/main.cpp:15:10: fatal error: hyprland/src/managers/LayoutManager.hpp: No such file or directory
   15 | #include &lt;hyprland/src/managers/LayoutManager.hpp&gt;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make[2]: *** [CMakeFiles/hyprwinwrap.dir/build.make:93: CMakeFiles/hyprwinwrap.dir/main.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/hyprwinwrap.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

hyprlandPlugins.xtra-dispatchers
<pre>   47 |         focusState-&gt;fullWindowFocus(PWINDOW);
      |         ~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~
/build/xtra-dispatchers/main.cpp:47:36: note: there is 1 candidate
In file included from /build/xtra-dispatchers/main.cpp:10:
/nix/store/nddn1fhcvikabp5kcvmzvhb2rxqp2rgj-hyprland-0.54.3-dev/include/hyprland/src/desktop/state/FocusState.hpp:31:32: note: candidate 1: &#x27;void Desktop::CFocusState::fullWindowFocus(PHLWINDOW, Desktop::eFocusReason, SP&lt;CWLSurfaceResource&gt;, bool)&#x27;
   31 |         void                   fullWindowFocus(PHLWINDOW w, eFocusReason reason, SP&lt;CWLSurfaceResource&gt; surface = nullptr, bool forceFSCycle = false);
      |                                ^~~~~~~~~~~~~~~
/nix/store/nddn1fhcvikabp5kcvmzvhb2rxqp2rgj-hyprland-0.54.3-dev/include/hyprland/src/desktop/state/FocusState.hpp:31:32: note: candidate expects 4 arguments, 1 provided
/build/xtra-dispatchers/main.cpp: In function &#x27;SDispatchResult bringAllFrom(std::string)&#x27;:
/build/xtra-dispatchers/main.cpp:106:47: error: no matching function for call to &#x27;Desktop::CFocusState::fullWindowFocus(const Hyprutils::Memory::CSharedPointer&lt;Desktop::View::CWindow&gt;&amp;)&#x27;
  106 |         Desktop::focusState()-&gt;fullWindowFocus(PLASTWINDOW);
      |         ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~
/build/xtra-dispatchers/main.cpp:106:47: note: there is 1 candidate
/nix/store/nddn1fhcvikabp5kcvmzvhb2rxqp2rgj-hyprland-0.54.3-dev/include/hyprland/src/desktop/state/FocusState.hpp:31:32: note: candidate 1: &#x27;void Desktop::CFocusState::fullWindowFocus(PHLWINDOW, Desktop::eFocusReason, SP&lt;CWLSurfaceResource&gt;, bool)&#x27;
   31 |         void                   fullWindowFocus(PHLWINDOW w, eFocusReason reason, SP&lt;CWLSurfaceResource&gt; surface = nullptr, bool forceFSCycle = false);
      |                                ^~~~~~~~~~~~~~~
/nix/store/nddn1fhcvikabp5kcvmzvhb2rxqp2rgj-hyprland-0.54.3-dev/include/hyprland/src/desktop/state/FocusState.hpp:31:32: note: candidate expects 4 arguments, 1 provided
make[2]: *** [CMakeFiles/xtra-dispatchers.dir/build.make:93: CMakeFiles/xtra-dispatchers.dir/main.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/xtra-dispatchers.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

---
### `aarch64-linux`

  :x: 12 packages failed to build:

- hyprlandPlugins.borders-plus-plus
- hyprlandPlugins.csgo-vulkan-fix
- hyprlandPlugins.hyprbars
- hyprlandPlugins.hyprexpo
- hyprlandPlugins.hyprfocus
- hyprlandPlugins.hyprgrass
- hyprlandPlugins.hyprscrolling
- hyprlandPlugins.hyprspace
- hyprlandPlugins.hyprsplit
- hyprlandPlugins.hyprtrails
- hyprlandPlugins.hyprwinwrap
- hyprlandPlugins.xtra-dispatchers

  :white_check_mark: 22 packages built:

- contour
- contour.terminfo
- glaze
- grimblast
- hdrop
- hyprland
- hyprland.dev
- hyprland.man
- hyprlandPlugins.hy3
- hyprlandPlugins.hypr-darkwindow
- hyprlandPlugins.hypr-dynamic-cursors
- hyprpanel
- hyprshade
- hyprshade.dist
- hyprshell
- hyprshot
- hyprshutdown
- nwg-panel
- nwg-panel.dist
- termbench-pro
- vicinae
- xdg-desktop-portal-hyprland

---

Error logs: `aarch64-linux`

hyprlandPlugins.borders-plus-plus
<pre>   48 |     static auto P = HyprlandAPI::registerCallbackDynamic(PHANDLE, &quot;openWindow&quot;, [&amp;](void* self, SCallbackInfo&amp; info, std::any data) { onNewWindow(self, data); });
      |                                                                                                 ^~~~~~~~~~~~~
      |                                                                                                 SCallstackFrameInfo
/build/borders-plus-plus/main.cpp:48:57: warning: &#x27;SP&lt;Hypr_dummyClass&gt; HyprlandAPI::registerCallbackDynamic(void*, const std::string&amp;, HOOK_CALLBACK_FN)&#x27; is deprecated [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
   48 |     static auto P = HyprlandAPI::registerCallbackDynamic(PHANDLE, &quot;openWindow&quot;, [&amp;](void* self, SCallbackInfo&amp; info, std::any data) { onNewWindow(self, data); });
      |                     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
In file included from /build/borders-plus-plus/globals.hpp:3,
                 from /build/borders-plus-plus/main.cpp:12:
/nix/store/cs7rbaz8g13q5zlaihz33c6l4m0y0l3a-hyprland-0.54.3-dev/include/hyprland/src/plugins/PluginAPI.hpp:163:63: note: declared here
  163 |     APICALL [[deprecated]] [[nodiscard]] SP&lt;HOOK_CALLBACK_FN&gt; registerCallbackDynamic(HANDLE handle, const std::string&amp; event, HOOK_CALLBACK_FN fn);
      |                                                               ^~~~~~~~~~~~~~~~~~~~~~~
/build/borders-plus-plus/main.cpp:48:81: error: could not convert &#x27;&lt;lambda closure object&gt;pluginInit(void*)::&lt;lambda(void*, int&amp;, std::any)&gt;()&#x27; from &#x27;pluginInit(void*)::&lt;lambda(void*, int&amp;, std::any)&gt;&#x27; to &#x27;HOOK_CALLBACK_FN&#x27; {aka &#x27;Hypr_dummyClass&#x27;}
   48 |     static auto P = HyprlandAPI::registerCallbackDynamic(PHANDLE, &quot;openWindow&quot;, [&amp;](void* self, SCallbackInfo&amp; info, std::any data) { onNewWindow(self, data); });
      |                                                                                 ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
      |                                                                                 |
      |                                                                                 pluginInit(void*)::&lt;lambda(void*, int&amp;, std::any)&gt;
make[2]: *** [CMakeFiles/borders-plus-plus.dir/build.make:121: CMakeFiles/borders-plus-plus.dir/main.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/borders-plus-plus.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

hyprlandPlugins.csgo-vulkan-fix
<pre>[K~~~~~~~~~~~~~~~
  130 |
      |
  131 |         static auto* const RESX   = (Hyprlang::INT* const*)HyprlandAPI::getConfigValue(PHANDLE, &quot;plugin:csgo-vulkan-fix:res_w&quot;)-&gt;getDataStaticPtr();
      |         ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
  132 |         static auto* const RESY   = (Hyprlang::INT* const*)HyprlandAPI::getConfigValue(PHANDLE, &quot;plugin:csgo-vulkan-fix:res_h&quot;)-&gt;getDataStaticPtr();
      |         ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
  133 |         static auto* const PCLASS = (Hyprlang::STRING const*)HyprlandAPI::getConfigValue(PHANDLE, &quot;plugin:csgo-vulkan-fix:class&quot;)-&gt;getDataStaticPtr();
      |         ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
  134 |
      |
  135 |         g_appConfigs.emplace_back(SAppConfig{.szClass = *PCLASS, .res = Vector2D{(int)**RESX, (int)**RESY}});
      |         ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
  136 |     });
      |     ~
make[2]: *** [CMakeFiles/csgo-vulkan-fix.dir/build.make:93: CMakeFiles/csgo-vulkan-fix.dir/main.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/csgo-vulkan-fix.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

hyprlandPlugins.hyprbars
<pre>      |                                                           pluginInit(void*)::&lt;lambda(void*, int&amp;, std::any)&gt;
/build/hyprbars/main.cpp:154:103: error: &#x27;SCallbackInfo&#x27; has not been declared; did you mean &#x27;SCallstackFrameInfo&#x27;?
  154 |     static auto P4 = HyprlandAPI::registerCallbackDynamic(PHANDLE, &quot;preConfigReload&quot;, [&amp;](void* self, SCallbackInfo&amp; info, std::any data) { onPreConfigReload(); });
      |                                                                                                       ^~~~~~~~~~~~~
      |                                                                                                       SCallstackFrameInfo
/build/hyprbars/main.cpp:154:58: warning: &#x27;SP&lt;Hypr_dummyClass&gt; HyprlandAPI::registerCallbackDynamic(void*, const std::string&amp;, HOOK_CALLBACK_FN)&#x27; is deprecated [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
  154 |     static auto P4 = HyprlandAPI::registerCallbackDynamic(PHANDLE, &quot;preConfigReload&quot;, [&amp;](void* self, SCallbackInfo&amp; info, std::any data) { onPreConfigReload(); });
      |                      ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/cs7rbaz8g13q5zlaihz33c6l4m0y0l3a-hyprland-0.54.3-dev/include/hyprland/src/plugins/PluginAPI.hpp:163:63: note: declared here
  163 |     APICALL [[deprecated]] [[nodiscard]] SP&lt;HOOK_CALLBACK_FN&gt; registerCallbackDynamic(HANDLE handle, const std::string&amp; event, HOOK_CALLBACK_FN fn);
      |                                                               ^~~~~~~~~~~~~~~~~~~~~~~
/build/hyprbars/main.cpp:154:87: error: could not convert &#x27;&lt;lambda closure object&gt;pluginInit(void*)::&lt;lambda(void*, int&amp;, std::any)&gt;()&#x27; from &#x27;pluginInit(void*)::&lt;lambda(void*, int&amp;, std::any)&gt;&#x27; to &#x27;HOOK_CALLBACK_FN&#x27; {aka &#x27;Hypr_dummyClass&#x27;}
  154 |     static auto P4 = HyprlandAPI::registerCallbackDynamic(PHANDLE, &quot;preConfigReload&quot;, [&amp;](void* self, SCallbackInfo&amp; info, std::any data) { onPreConfigReload(); });
      |                                                                                       ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
      |                                                                                       |
      |                                                                                       pluginInit(void*)::&lt;lambda(void*, int&amp;, std::any)&gt;
make[2]: *** [CMakeFiles/hyprbars.dir/build.make:79: CMakeFiles/hyprbars.dir/BarPassElement.cpp.o] Error 1
make[2]: *** [CMakeFiles/hyprbars.dir/build.make:121: CMakeFiles/hyprbars.dir/main.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/hyprbars.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

hyprlandPlugins.hyprexpo
<pre>In file included from /build/hyprexpo/OverviewPassElement.cpp:3:
/build/hyprexpo/overview.hpp:9:10: fatal error: hyprland/src/managers/HookSystemManager.hpp: No such file or directory
    9 | #include &lt;hyprland/src/managers/HookSystemManager.hpp&gt;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make[2]: *** [CMakeFiles/hyprexpo.dir/build.make:93: CMakeFiles/hyprexpo.dir/OverviewPassElement.cpp.o] Error 1
In file included from /build/hyprexpo/main.cpp:18:
/build/hyprexpo/overview.hpp:9:10: fatal error: hyprland/src/managers/HookSystemManager.hpp: No such file or directory
    9 | #include &lt;hyprland/src/managers/HookSystemManager.hpp&gt;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make[2]: *** [CMakeFiles/hyprexpo.dir/build.make:121: CMakeFiles/hyprexpo.dir/main.cpp.o] Error 1
In file included from /build/hyprexpo/overview.cpp:1:
/build/hyprexpo/overview.hpp:9:10: fatal error: hyprland/src/managers/HookSystemManager.hpp: No such file or directory
    9 | #include &lt;hyprland/src/managers/HookSystemManager.hpp&gt;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make[2]: *** [CMakeFiles/hyprexpo.dir/build.make:135: CMakeFiles/hyprexpo.dir/overview.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/hyprexpo.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

hyprlandPlugins.hyprfocus
<pre>    CMAKE_INSTALL_LOCALEDIR
    CMAKE_INSTALL_MANDIR
    CMAKE_INSTALL_SBINDIR

-- Build files have been written to: /build/hyprfocus/build
cmake: enabled parallel building
cmake: enabled parallel installing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: -j4 SHELL=/nix/store/j927vicadxxmqjhkfkc2zcx7bhdyc7iw-bash-5.3p9/bin/bash
[ 33%] Building CXX object CMakeFiles/hyprfocus.dir/CMakeFiles/4.1.2/CompilerIdCXX/CMakeCXXCompilerId.cpp.o
[ 66%] Building CXX object CMakeFiles/hyprfocus.dir/main.cpp.o
/build/hyprfocus/main.cpp:16:10: fatal error: hyprland/src/managers/LayoutManager.hpp: No such file or directory
   16 | #include &lt;hyprland/src/managers/LayoutManager.hpp&gt;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make[2]: *** [CMakeFiles/hyprfocus.dir/build.make:93: CMakeFiles/hyprfocus.dir/main.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/hyprfocus.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

hyprlandPlugins.hyprgrass
<pre>Found ninja-1.13.2 at /nix/store/wvmz01zs5j2xlz6872sc34zw0yyb05al-ninja-1.13.2/bin/ninja
mesonConfigurePhase: enabled\ parallel\ building
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: -j4
[1/14] Compiling C++ object src/gestures/libgestures.a.p/Shared.cpp.o
[2/14] Compiling C++ object src/gestures/libgestures.a.p/CompletedGesture.cpp.o
[3/14] Compiling C++ object src/gestures/libgestures.a.p/DragGesture.cpp.o
[4/14] Compiling C++ object src/gestures/libgestures.a.p/Actions.cpp.o
[5/14] Compiling C++ object src/libhyprgrass.so.p/main.cpp.o
FAILED: [code=1] src/libhyprgrass.so.p/main.cpp.o
g++ -Isrc/libhyprgrass.so.p -Isrc -I../src -I/nix/store/mfmdrykd1fskmfl71fw60qw47aqypz2x-wf-touch-0-unstable-2021-03-19-dev/include -I/nix/store/4qq0hh5wfbhvqfgfzvkd90n4gsvbnsaj-glm-1.0.2/include -I/nix/store/g9sffgpifnsyjg96cc1381bbgy3marg4-pixman-0.46.4/include/pixman-1 -I/nix/store/2barx4mfpl8d13y68sxa8qqcklqy0c9b-libinput-1.29.2-dev/include -I/nix/store/d8g8g9q76xzg09i0ravg2y4009s5x5v6-wayland-1.24.0-dev/include -I/nix/store/bzrdfyb5fw3kzzgr9xd7hgz4a1i4v5di-libxkbcommon-1.13.1-dev/include -I/nix/store/sdas2sxafm234ybw64pydfdmahy4r8jn-libdrm-2.4.131-dev/include -I/nix/store/sdas2sxafm234ybw64pydfdmahy4r8jn-libdrm-2.4.131-dev/include/libdrm -I/nix/store/cs7rbaz8g13q5zlaihz33c6l4m0y0l3a-hyprland-0.54.3-dev/include -I/nix/store/cs7rbaz8g13q5zlaihz33c6l4m0y0l3a-hyprland-0.54.3-dev/include/hyprland/protocols -I/nix/store/cs7rbaz8g13q5zlaihz33c6l4m0y0l3a-hyprland-0.54.3-dev/include/hyprland -I/nix/store/jvi9czwahkh6qabm69inh1m57s2798ly-aquamarine-0.10.0-dev/include -I/nix/store/9q77sv0mdkc3frikw4yc8v4s4qxaq722-cairo-1.18.4-dev/include/cairo -I/nix/store/92kj9jk4qbhm9wwp70jwjv1ddi36i05j-freetype-2.13.3-dev/include/freetype2 -I/nix/store/92kj9jk4qbhm9wwp70jwjv1ddi36i05j-freetype-2.13.3-dev/include -I/nix/store/7mipigcr4p1szbl1rgxw1f8n1b047wk0-libxcb-1.17.0-dev/include -I/nix/store/v40khl307c17qd75bnviq1x4ylqqbkcr-hyprcursor-0.1.13-dev/include -I/nix/store/svazj5lidpnqwr92ndqlh8f5n76c7f4l-hyprgraphics-0.5.0-dev/include -I/nix/store/imazmj9hfsifnx2pkrlygw3h8097lyh0-hyprlang-0.6.8-dev/include -I/nix/store/gmwws16bph4qd9wn2ss4cnj3gqd2lg1i-hyprutils-0.11.1-dev/include -I/nix/store/q7b1n6ayxk1b8gh8lhr7inlbxg6fpi60-libglvnd-1.7.0-dev/include -I/nix/store/dwxkz67h9fz5n5v6h5d6rs2pnjvs7pfx-libxcb-errors-1.0.1-dev/include -I/nix/store/8x2w3rs69fi72mv5z3ni7yszmc4a44kn-libxcb-wm-0.4.2-dev/include -fdiagnostics-color=always -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -std=c++23 -fPIC -DWLR_USE_UNSTABLE -MD -MQ src/libhyprgrass.so.p/main.cpp.o -MF src/libhyprgrass.so.p/main.cpp.o.d -o src/libhyprgrass.so.p/main.cpp.o -c ../src/main.cpp
../src/main.cpp:5:10: fatal error: src/managers/HookSystemManager.hpp: No such file or directory
    5 | #include &quot;src/managers/HookSystemManager.hpp&quot;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
[6/14] Compiling C++ object src/gestures/libgestures.a.p/Gestures.cpp.o
[7/14] Compiling C++ object src/gestures/test/test-gestures.p/MockGestureManager.cpp.o
[8/14] Compiling C++ object src/gestures/test/test-gestures.p/test.cpp.o
ninja: build stopped: subcommand failed.</pre>

hyprlandPlugins.hyprscrolling
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: -j4 SHELL=/nix/store/j927vicadxxmqjhkfkc2zcx7bhdyc7iw-bash-5.3p9/bin/bash
[ 25%] Building CXX object CMakeFiles/hyprscrolling.dir/CMakeFiles/4.1.2/CompilerIdCXX/CMakeCXXCompilerId.cpp.o
[ 50%] Building CXX object CMakeFiles/hyprscrolling.dir/Scrolling.cpp.o
[ 75%] Building CXX object CMakeFiles/hyprscrolling.dir/main.cpp.o
In file included from /build/hyprscrolling/Scrolling.cpp:1:
/build/hyprscrolling/Scrolling.hpp:4:10: fatal error: hyprland/src/layout/IHyprLayout.hpp: No such file or directory
    4 | #include &lt;hyprland/src/layout/IHyprLayout.hpp&gt;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make[2]: *** [CMakeFiles/hyprscrolling.dir/build.make:79: CMakeFiles/hyprscrolling.dir/Scrolling.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
In file included from /build/hyprscrolling/main.cpp:20:
/build/hyprscrolling/Scrolling.hpp:4:10: fatal error: hyprland/src/layout/IHyprLayout.hpp: No such file or directory
    4 | #include &lt;hyprland/src/layout/IHyprLayout.hpp&gt;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make[2]: *** [CMakeFiles/hyprscrolling.dir/build.make:107: CMakeFiles/hyprscrolling.dir/main.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/hyprscrolling.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

hyprlandPlugins.hyprspace
<pre>src/Globals.hpp:8:10: fatal error: hyprland/src/managers/LayoutManager.hpp: No such file or directory
    8 | #include &lt;hyprland/src/managers/LayoutManager.hpp&gt;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
In file included from src/Overview.cpp:2:
src/Globals.hpp:8:10: fatal error: hyprland/src/managers/LayoutManager.hpp: No such file or directory
    8 | #include &lt;hyprland/src/managers/LayoutManager.hpp&gt;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
In file included from src/Render.cpp:2:
src/Globals.hpp:8:10: fatal error: hyprland/src/managers/LayoutManager.hpp: No such file or directory
    8 | #include &lt;hyprland/src/managers/LayoutManager.hpp&gt;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
In file included from src/main.cpp:5:
src/Globals.hpp:8:10: fatal error: hyprland/src/managers/LayoutManager.hpp: No such file or directory
    8 | #include &lt;hyprland/src/managers/LayoutManager.hpp&gt;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make: *** [Makefile:7: all] Error 1</pre>

hyprlandPlugins.hyprsplit
<pre>    libexecdir   : /nix/store/ikb9yvbi0z9jldgvwvr31a9m3ba4xbxk-hyprsplit-0.53.1/libexec
    localedir    : /nix/store/ikb9yvbi0z9jldgvwvr31a9m3ba4xbxk-hyprsplit-0.53.1/share/locale
    mandir       : /nix/store/ikb9yvbi0z9jldgvwvr31a9m3ba4xbxk-hyprsplit-0.53.1/share/man
    prefix       : /nix/store/ikb9yvbi0z9jldgvwvr31a9m3ba4xbxk-hyprsplit-0.53.1
    sbindir      : /nix/store/ikb9yvbi0z9jldgvwvr31a9m3ba4xbxk-hyprsplit-0.53.1/sbin
    wrap_mode    : nodownload

Found ninja-1.13.2 at /nix/store/wvmz01zs5j2xlz6872sc34zw0yyb05al-ninja-1.13.2/bin/ninja
mesonConfigurePhase: enabled\ parallel\ building
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: -j4
[1/2] Compiling C++ object libhyprsplit.so.p/src_main.cpp.o
FAILED: [code=1] libhyprsplit.so.p/src_main.cpp.o
g++ -Ilibhyprsplit.so.p -I. -I.. -I/nix/store/cs7rbaz8g13q5zlaihz33c6l4m0y0l3a-hyprland-0.54.3-dev/include -I/nix/store/cs7rbaz8g13q5zlaihz33c6l4m0y0l3a-hyprland-0.54.3-dev/include/hyprland/protocols -I/nix/store/cs7rbaz8g13q5zlaihz33c6l4m0y0l3a-hyprland-0.54.3-dev/include/hyprland -I/nix/store/jvi9czwahkh6qabm69inh1m57s2798ly-aquamarine-0.10.0-dev/include -I/nix/store/9q77sv0mdkc3frikw4yc8v4s4qxaq722-cairo-1.18.4-dev/include/cairo -I/nix/store/92kj9jk4qbhm9wwp70jwjv1ddi36i05j-freetype-2.13.3-dev/include/freetype2 -I/nix/store/92kj9jk4qbhm9wwp70jwjv1ddi36i05j-freetype-2.13.3-dev/include -I/nix/store/7mipigcr4p1szbl1rgxw1f8n1b047wk0-libxcb-1.17.0-dev/include -I/nix/store/v40khl307c17qd75bnviq1x4ylqqbkcr-hyprcursor-0.1.13-dev/include -I/nix/store/svazj5lidpnqwr92ndqlh8f5n76c7f4l-hyprgraphics-0.5.0-dev/include -I/nix/store/imazmj9hfsifnx2pkrlygw3h8097lyh0-hyprlang-0.6.8-dev/include -I/nix/store/gmwws16bph4qd9wn2ss4cnj3gqd2lg1i-hyprutils-0.11.1-dev/include -I/nix/store/q7b1n6ayxk1b8gh8lhr7inlbxg6fpi60-libglvnd-1.7.0-dev/include -I/nix/store/sdas2sxafm234ybw64pydfdmahy4r8jn-libdrm-2.4.131-dev/include -I/nix/store/sdas2sxafm234ybw64pydfdmahy4r8jn-libdrm-2.4.131-dev/include/libdrm -I/nix/store/2barx4mfpl8d13y68sxa8qqcklqy0c9b-libinput-1.29.2-dev/include -I/nix/store/bzrdfyb5fw3kzzgr9xd7hgz4a1i4v5di-libxkbcommon-1.13.1-dev/include -I/nix/store/d8g8g9q76xzg09i0ravg2y4009s5x5v6-wayland-1.24.0-dev/include -I/nix/store/dwxkz67h9fz5n5v6h5d6rs2pnjvs7pfx-libxcb-errors-1.0.1-dev/include -I/nix/store/8x2w3rs69fi72mv5z3ni7yszmc4a44kn-libxcb-wm-0.4.2-dev/include -I/nix/store/g9sffgpifnsyjg96cc1381bbgy3marg4-pixman-0.46.4/include/pixman-1 -fdiagnostics-color=always -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -std=c++23 -DWLR_USE_UNSTABLE -fPIC -MD -MQ libhyprsplit.so.p/src_main.cpp.o -MF libhyprsplit.so.p/src_main.cpp.o.d -o libhyprsplit.so.p/src_main.cpp.o -c ../src/main.cpp
../src/main.cpp:17:10: fatal error: hyprland/src/managers/HookSystemManager.hpp: No such file or directory
   17 | #include &lt;hyprland/src/managers/HookSystemManager.hpp&gt;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
ninja: build stopped: subcommand failed.</pre>

hyprlandPlugins.hyprtrails
<pre>  140 |     g_pGlobalState-&gt;trailShader.setUniformMatrix3fv(SHADER_PROJ, 1, GL_FALSE, glMatrix.getMatrix());
      |                     ^~~~~~~~~~~
/build/hyprtrails/trail.cpp:249:33: error: &#x27;struct SGlobalState&#x27; has no member named &#x27;trailShader&#x27;
  249 |     glUniform4f(g_pGlobalState-&gt;trailShader.uniformLocations[SHADER_GRADIENT], thisboxopengl.x, thisboxopengl.y, thisboxopengl.w, thisboxopengl.h);
      |                                 ^~~~~~~~~~~
/build/hyprtrails/trail.cpp:250:33: error: &#x27;struct SGlobalState&#x27; has no member named &#x27;trailShader&#x27;
  250 |     glUniform4f(g_pGlobalState-&gt;trailShader.uniformLocations[SHADER_COLOR], COLOR.r, COLOR.g, COLOR.b, COLOR.a);
      |                                 ^~~~~~~~~~~
/build/hyprtrails/trail.cpp:256:43: error: &#x27;struct SGlobalState&#x27; has no member named &#x27;trailShader&#x27;
  256 |     glVertexAttribPointer(g_pGlobalState-&gt;trailShader.uniformLocations[SHADER_POS_ATTRIB], 2, GL_FLOAT, GL_FALSE, 0, (float*)points.data());
      |                                           ^~~~~~~~~~~
/build/hyprtrails/trail.cpp:258:47: error: &#x27;struct SGlobalState&#x27; has no member named &#x27;trailShader&#x27;
  258 |     glEnableVertexAttribArray(g_pGlobalState-&gt;trailShader.uniformLocations[SHADER_POS_ATTRIB]);
      |                                               ^~~~~~~~~~~
/build/hyprtrails/trail.cpp:278:48: error: &#x27;struct SGlobalState&#x27; has no member named &#x27;trailShader&#x27;
  278 |     glDisableVertexAttribArray(g_pGlobalState-&gt;trailShader.uniformLocations[SHADER_POS_ATTRIB]);
      |                                                ^~~~~~~~~~~
make[2]: *** [CMakeFiles/hyprtrails.dir/build.make:121: CMakeFiles/hyprtrails.dir/trail.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/hyprtrails.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

hyprlandPlugins.hyprwinwrap
<pre>    CMAKE_INSTALL_LOCALEDIR
    CMAKE_INSTALL_MANDIR
    CMAKE_INSTALL_SBINDIR

-- Build files have been written to: /build/hyprwinwrap/build
cmake: enabled parallel building
cmake: enabled parallel installing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: -j4 SHELL=/nix/store/j927vicadxxmqjhkfkc2zcx7bhdyc7iw-bash-5.3p9/bin/bash
[ 33%] Building CXX object CMakeFiles/hyprwinwrap.dir/main.cpp.o
[ 66%] Building CXX object CMakeFiles/hyprwinwrap.dir/CMakeFiles/4.1.2/CompilerIdCXX/CMakeCXXCompilerId.cpp.o
/build/hyprwinwrap/main.cpp:15:10: fatal error: hyprland/src/managers/LayoutManager.hpp: No such file or directory
   15 | #include &lt;hyprland/src/managers/LayoutManager.hpp&gt;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make[2]: *** [CMakeFiles/hyprwinwrap.dir/build.make:93: CMakeFiles/hyprwinwrap.dir/main.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/hyprwinwrap.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

hyprlandPlugins.xtra-dispatchers
<pre>   47 |         focusState-&gt;fullWindowFocus(PWINDOW);
      |         ~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~
/build/xtra-dispatchers/main.cpp:47:36: note: there is 1 candidate
In file included from /build/xtra-dispatchers/main.cpp:10:
/nix/store/cs7rbaz8g13q5zlaihz33c6l4m0y0l3a-hyprland-0.54.3-dev/include/hyprland/src/desktop/state/FocusState.hpp:31:32: note: candidate 1: &#x27;void Desktop::CFocusState::fullWindowFocus(PHLWINDOW, Desktop::eFocusReason, SP&lt;CWLSurfaceResource&gt;, bool)&#x27;
   31 |         void                   fullWindowFocus(PHLWINDOW w, eFocusReason reason, SP&lt;CWLSurfaceResource&gt; surface = nullptr, bool forceFSCycle = false);
      |                                ^~~~~~~~~~~~~~~
/nix/store/cs7rbaz8g13q5zlaihz33c6l4m0y0l3a-hyprland-0.54.3-dev/include/hyprland/src/desktop/state/FocusState.hpp:31:32: note: candidate expects 4 arguments, 1 provided
/build/xtra-dispatchers/main.cpp: In function &#x27;SDispatchResult bringAllFrom(std::string)&#x27;:
/build/xtra-dispatchers/main.cpp:106:47: error: no matching function for call to &#x27;Desktop::CFocusState::fullWindowFocus(const Hyprutils::Memory::CSharedPointer&lt;Desktop::View::CWindow&gt;&amp;)&#x27;
  106 |         Desktop::focusState()-&gt;fullWindowFocus(PLASTWINDOW);
      |         ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~
/build/xtra-dispatchers/main.cpp:106:47: note: there is 1 candidate
/nix/store/cs7rbaz8g13q5zlaihz33c6l4m0y0l3a-hyprland-0.54.3-dev/include/hyprland/src/desktop/state/FocusState.hpp:31:32: note: candidate 1: &#x27;void Desktop::CFocusState::fullWindowFocus(PHLWINDOW, Desktop::eFocusReason, SP&lt;CWLSurfaceResource&gt;, bool)&#x27;
   31 |         void                   fullWindowFocus(PHLWINDOW w, eFocusReason reason, SP&lt;CWLSurfaceResource&gt; surface = nullptr, bool forceFSCycle = false);
      |                                ^~~~~~~~~~~~~~~
/nix/store/cs7rbaz8g13q5zlaihz33c6l4m0y0l3a-hyprland-0.54.3-dev/include/hyprland/src/desktop/state/FocusState.hpp:31:32: note: candidate expects 4 arguments, 1 provided
make[2]: *** [CMakeFiles/xtra-dispatchers.dir/build.make:93: CMakeFiles/xtra-dispatchers.dir/main.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/xtra-dispatchers.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- contour
- contour.terminfo

  :white_check_mark: 2 packages built:

- glaze
- termbench-pro

---

Error logs: `x86_64-darwin`

contour
<pre>Running phase: qtPreHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;qtPreHook&quot; }
Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/v5vv54kf8b9ml3ia4n9bj3kr0vb9pq0b-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
applying patch /nix/store/abjvxrqgbw8jknypvxldjvs8c0xma8hp-dont-fix-app-bundle.diff
patching file src/contour/CMakeLists.txt
Hunk #1 FAILED at 496.
1 out of 1 hunk FAILED -- saving rejects to file src/contour/CMakeLists.txt.rej</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- contour
- contour.terminfo

  :white_check_mark: 2 packages built:

- glaze
- termbench-pro

---

Error logs: `aarch64-darwin`

contour
<pre>Running phase: qtPreHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;qtPreHook&quot; }
Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/v5vv54kf8b9ml3ia4n9bj3kr0vb9pq0b-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
applying patch /nix/store/abjvxrqgbw8jknypvxldjvs8c0xma8hp-dont-fix-app-bundle.diff
patching file src/contour/CMakeLists.txt
Hunk #1 FAILED at 496.
1 out of 1 hunk FAILED -- saving rejects to file src/contour/CMakeLists.txt.rej</pre>
