From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprland: 0.54.2 -> 0.54.3
Date: Sun, 29 Mar 2026 09:02:19 +0000
Message-ID: <504639.c4149743154@nixpkgs.nixlore.dev>
In-Reply-To: <504639@nixpkgs.nixlore.dev>
References: <504639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504639#issuecomment-4149743154
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 504639`
Commit: `38eccbbf297c50f304d58cbbe921833d3d3967d8`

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

  :white_check_mark: 16 packages built:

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
- nwg-panel
- nwg-panel.dist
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
/nix/store/6hx0r29422pwq97ywfwb4ndr4xzapgal-hyprland-0.54.3-dev/include/hyprland/src/plugins/PluginAPI.hpp:163:63: note: declared here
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
/nix/store/6hx0r29422pwq97ywfwb4ndr4xzapgal-hyprland-0.54.3-dev/include/hyprland/src/plugins/PluginAPI.hpp:163:63: note: declared here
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
<pre>In file included from /build/hyprexpo/overview.cpp:1:
/build/hyprexpo/overview.hpp:9:10: fatal error: hyprland/src/managers/HookSystemManager.hpp: No such file or directory
    9 | #include &lt;hyprland/src/managers/HookSystemManager.hpp&gt;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make[2]: *** [CMakeFiles/hyprexpo.dir/build.make:135: CMakeFiles/hyprexpo.dir/overview.cpp.o] Error 1
In file included from /build/hyprexpo/OverviewPassElement.cpp:3:
/build/hyprexpo/overview.hpp:9:10: fatal error: hyprland/src/managers/HookSystemManager.hpp: No such file or directory
    9 | #include &lt;hyprland/src/managers/HookSystemManager.hpp&gt;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
In file included from /build/hyprexpo/main.cpp:18:
/build/hyprexpo/overview.hpp:9:10: fatal error: hyprland/src/managers/HookSystemManager.hpp: No such file or directory
    9 | #include &lt;hyprland/src/managers/HookSystemManager.hpp&gt;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make[2]: *** [CMakeFiles/hyprexpo.dir/build.make:121: CMakeFiles/hyprexpo.dir/main.cpp.o] Error 1
make[2]: *** [CMakeFiles/hyprexpo.dir/build.make:93: CMakeFiles/hyprexpo.dir/OverviewPassElement.cpp.o] Error 1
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
build flags: -j32 SHELL=/nix/store/v8sa6r6q037ihghxfbwzjj4p59v2x0pv-bash-5.3p9/bin/bash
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
<pre>../src/TouchVisualizer.cpp:70:59: error: &#x27;class CCompositor&#x27; has no member named &#x27;m_lastMonitor&#x27;
   70 |     g_pCompositor-&gt;scheduleFrameForMonitor(g_pCompositor-&gt;m_lastMonitor.lock());
      |                                                           ^~~~~~~~~~~~~
../src/TouchVisualizer.cpp: In member function &#x27;void Visualizer::onTouchMotion(ITouch::SMotionEvent)&#x27;:
../src/TouchVisualizer.cpp:74:57: error: &#x27;class CCompositor&#x27; has no member named &#x27;m_lastMonitor&#x27;
   74 |     auto mon                           = g_pCompositor-&gt;m_lastMonitor.lock();
      |                                                         ^~~~~~~~~~~~~
../src/TouchVisualizer.cpp:75:100: error: no match for &#x27;operator=&#x27; (operand types are &#x27;std::unordered_map&lt;int, FingerPos&gt;::mapped_type&#x27; {aka &#x27;FingerPos&#x27;} and &#x27;&lt;brace-enclosed initializer list&gt;&#x27;)
   75 |     this-&gt;finger_positions[ev.touchID] = {ev.pos * mon-&gt;m_pixelSize + mon-&gt;m_position, std::nullopt};
      |                                                                                                    ^
../src/TouchVisualizer.cpp:75:100: note: there are 2 candidates
In file included from ../src/TouchVisualizer.cpp:1:
../src/TouchVisualizer.hpp:5:8: note: candidate 1: &#x27;constexpr FingerPos&amp; FingerPos::operator=(const FingerPos&amp;)&#x27;
    5 | struct FingerPos {
      |        ^~~~~~~~~
../src/TouchVisualizer.hpp:5:8: note: no known conversion for argument 1 from &#x27;&lt;brace-enclosed initializer list&gt;&#x27; to &#x27;const FingerPos&amp;&#x27;
../src/TouchVisualizer.hpp:5:8: note: candidate 2: &#x27;constexpr FingerPos&amp; FingerPos::operator=(FingerPos&amp;&amp;)&#x27;
../src/TouchVisualizer.hpp:5:8: note: no known conversion for argument 1 from &#x27;&lt;brace-enclosed initializer list&gt;&#x27; to &#x27;FingerPos&amp;&amp;&#x27;
[11/14] Compiling C++ object src/gestures/test/test-gestures.p/test.cpp.o
ninja: build stopped: subcommand failed.</pre>

hyprlandPlugins.hyprscrolling
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: -j32 SHELL=/nix/store/v8sa6r6q037ihghxfbwzjj4p59v2x0pv-bash-5.3p9/bin/bash
[ 25%] Building CXX object CMakeFiles/hyprscrolling.dir/Scrolling.cpp.o
[ 75%] Building CXX object CMakeFiles/hyprscrolling.dir/main.cpp.o
[ 75%] Building CXX object CMakeFiles/hyprscrolling.dir/CMakeFiles/4.1.2/CompilerIdCXX/CMakeCXXCompilerId.cpp.o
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
<pre>    libexecdir   : /nix/store/y58s513mfnpk9j81ig59f7rr9z3nn216-hyprsplit-0.53.1/libexec
    localedir    : /nix/store/y58s513mfnpk9j81ig59f7rr9z3nn216-hyprsplit-0.53.1/share/locale
    mandir       : /nix/store/y58s513mfnpk9j81ig59f7rr9z3nn216-hyprsplit-0.53.1/share/man
    prefix       : /nix/store/y58s513mfnpk9j81ig59f7rr9z3nn216-hyprsplit-0.53.1
    sbindir      : /nix/store/y58s513mfnpk9j81ig59f7rr9z3nn216-hyprsplit-0.53.1/sbin
    wrap_mode    : nodownload

Found ninja-1.13.2 at /nix/store/dfcn9xjmbsf8hlj2l2vfrl67d84ylczf-ninja-1.13.2/bin/ninja
mesonConfigurePhase: enabled\ parallel\ building
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: -j32
[1/2] Compiling C++ object libhyprsplit.so.p/src_main.cpp.o
FAILED: [code=1] libhyprsplit.so.p/src_main.cpp.o
g++ -Ilibhyprsplit.so.p -I. -I.. -I/nix/store/6hx0r29422pwq97ywfwb4ndr4xzapgal-hyprland-0.54.3-dev/include -I/nix/store/6hx0r29422pwq97ywfwb4ndr4xzapgal-hyprland-0.54.3-dev/include/hyprland/protocols -I/nix/store/6hx0r29422pwq97ywfwb4ndr4xzapgal-hyprland-0.54.3-dev/include/hyprland -I/nix/store/q2cnfcsdx0ncq0zsrnbahjq51n4jinr6-aquamarine-0.10.0-dev/include -I/nix/store/xzag246knkmldq4x4g1gkd2nz0baa6mi-cairo-1.18.4-dev/include/cairo -I/nix/store/272w1q8sg6qmglcw6xfnb4qixzzryyqb-freetype-2.13.3-dev/include/freetype2 -I/nix/store/272w1q8sg6qmglcw6xfnb4qixzzryyqb-freetype-2.13.3-dev/include -I/nix/store/8kay87gsbppxqxakv9h5p94r7zsis1sp-libxcb-1.17.0-dev/include -I/nix/store/sg2ca88v56xnjnx3kyhpvbvn86i63881-hyprcursor-0.1.13-dev/include -I/nix/store/l48683byi7j1imhbbqlddl26l81zmrpm-hyprgraphics-0.5.0-dev/include -I/nix/store/c6wv6f5sq7mhf29pmndn6c9xpl0i93gb-hyprlang-0.6.8-dev/include -I/nix/store/7g32s4kahfdlwp3iiw9grv3w2v3ql81h-hyprutils-0.11.0-dev/include -I/nix/store/wznk7qyvi5v6qwd4a673v3f6zx6ngn9i-libglvnd-1.7.0-dev/include -I/nix/store/nm8vpqbxi7qx1dgq5nb4arj0hqhbxvby-libdrm-2.4.131-dev/include -I/nix/store/nm8vpqbxi7qx1dgq5nb4arj0hqhbxvby-libdrm-2.4.131-dev/include/libdrm -I/nix/store/zj092hkwgq72k5vhqnq1wfgw3jhgi3vi-libinput-1.29.2-dev/include -I/nix/store/zx63hp3fkaznmi35hcpc2kkbhp2pq5hz-libxkbcommon-1.13.1-dev/include -I/nix/store/qzg6fshx9s4ivmm38jmnijkmhzz87h2j-wayland-1.24.0-dev/include -I/nix/store/n29rdpw26zp5pggkl9vjns12qmki6gik-libxcb-errors-1.0.1-dev/include -I/nix/store/qhr2rq3z42ikdwhvca50abffm1sm0a20-libxcb-wm-0.4.2-dev/include -I/nix/store/869g80af12y5n3dhbckh19w8p3w64s5z-pixman-0.46.4/include/pixman-1 -fdiagnostics-color=always -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -std=c++23 -DWLR_USE_UNSTABLE -fPIC -MD -MQ libhyprsplit.so.p/src_main.cpp.o -MF libhyprsplit.so.p/src_main.cpp.o.d -o libhyprsplit.so.p/src_main.cpp.o -c ../src/main.cpp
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
build flags: -j32 SHELL=/nix/store/v8sa6r6q037ihghxfbwzjj4p59v2x0pv-bash-5.3p9/bin/bash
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
/nix/store/6hx0r29422pwq97ywfwb4ndr4xzapgal-hyprland-0.54.3-dev/include/hyprland/src/desktop/state/FocusState.hpp:31:32: note: candidate 1: &#x27;void Desktop::CFocusState::fullWindowFocus(PHLWINDOW, Desktop::eFocusReason, SP&lt;CWLSurfaceResource&gt;, bool)&#x27;
   31 |         void                   fullWindowFocus(PHLWINDOW w, eFocusReason reason, SP&lt;CWLSurfaceResource&gt; surface = nullptr, bool forceFSCycle = false);
      |                                ^~~~~~~~~~~~~~~
/nix/store/6hx0r29422pwq97ywfwb4ndr4xzapgal-hyprland-0.54.3-dev/include/hyprland/src/desktop/state/FocusState.hpp:31:32: note: candidate expects 4 arguments, 1 provided
/build/xtra-dispatchers/main.cpp: In function &#x27;SDispatchResult bringAllFrom(std::string)&#x27;:
/build/xtra-dispatchers/main.cpp:106:47: error: no matching function for call to &#x27;Desktop::CFocusState::fullWindowFocus(const Hyprutils::Memory::CSharedPointer&lt;Desktop::View::CWindow&gt;&amp;)&#x27;
  106 |         Desktop::focusState()-&gt;fullWindowFocus(PLASTWINDOW);
      |         ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~
/build/xtra-dispatchers/main.cpp:106:47: note: there is 1 candidate
/nix/store/6hx0r29422pwq97ywfwb4ndr4xzapgal-hyprland-0.54.3-dev/include/hyprland/src/desktop/state/FocusState.hpp:31:32: note: candidate 1: &#x27;void Desktop::CFocusState::fullWindowFocus(PHLWINDOW, Desktop::eFocusReason, SP&lt;CWLSurfaceResource&gt;, bool)&#x27;
   31 |         void                   fullWindowFocus(PHLWINDOW w, eFocusReason reason, SP&lt;CWLSurfaceResource&gt; surface = nullptr, bool forceFSCycle = false);
      |                                ^~~~~~~~~~~~~~~
/nix/store/6hx0r29422pwq97ywfwb4ndr4xzapgal-hyprland-0.54.3-dev/include/hyprland/src/desktop/state/FocusState.hpp:31:32: note: candidate expects 4 arguments, 1 provided
make[2]: *** [CMakeFiles/xtra-dispatchers.dir/build.make:93: CMakeFiles/xtra-dispatchers.dir/main.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/xtra-dispatchers.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>
