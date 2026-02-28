From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyprland: 0.53.3 -> 0.54.0
Date: Sat, 28 Feb 2026 07:04:50 +0000
Message-ID: <495106.c3976562453@nixpkgs.nixlore.dev>
In-Reply-To: <495106@nixpkgs.nixlore.dev>
References: <495106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495106#issuecomment-3976562453
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 495106`
Commit: [`d24c1c625a047d36fa43cd394de5dc50c53e6557`](https://github.com/NixOS/nixpkgs/commit/d24c1c625a047d36fa43cd394de5dc50c53e6557) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d24c1c625a047d36fa43cd394de5dc50c53e6557..pull/495106/head))
Merge: [`861b1dc486e61756a52cf73cc49dbe4cd11b2592`](https://github.com/NixOS/nixpkgs/commit/861b1dc486e61756a52cf73cc49dbe4cd11b2592)

Logs: https://github.com/qweered/nixpkgs-review-gha/actions/runs/22515380845

---
### `x86_64-linux`

  :x: 15 packages failed to build:

- hyprlandPlugins.borders-plus-plus
- hyprlandPlugins.csgo-vulkan-fix
- hyprlandPlugins.hy3
- hyprlandPlugins.hypr-darkwindow
- hyprlandPlugins.hypr-dynamic-cursors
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

  :white_check_mark: 13 packages built:

- grimblast
- hdrop
- hyprland
- hyprland.dev
- hyprland.man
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
/nix/store/m8ggwz0p0mjrc9q5lp78pa4gf8ppn3qc-hyprland-0.54.0-dev/include/hyprland/src/plugins/PluginAPI.hpp:163:63: note: declared here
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

hyprlandPlugins.hy3
<pre>In file included from /build/source/src/Hy3Node.cpp:14:
/build/source/src/Hy3Layout.hpp:15:10: fatal error: hyprland/src/layout/IHyprLayout.hpp: No such file or directory
   15 | #include &lt;hyprland/src/layout/IHyprLayout.hpp&gt;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make[2]: *** [CMakeFiles/hy3.dir/build.make:121: CMakeFiles/hy3.dir/src/Hy3Node.cpp.o] Error 1
/build/source/src/Hy3Layout.cpp:13:10: fatal error: hyprland/src/managers/LayoutManager.hpp: No such file or directory
   13 | #include &lt;hyprland/src/managers/LayoutManager.hpp&gt;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make[2]: *** [CMakeFiles/hy3.dir/build.make:107: CMakeFiles/hy3.dir/src/Hy3Layout.cpp.o] Error 1
In file included from /build/source/src/globals.hpp:9,
                 from /build/source/src/main.cpp:8:
/build/source/src/Hy3Layout.hpp:15:10: fatal error: hyprland/src/layout/IHyprLayout.hpp: No such file or directory
   15 | #include &lt;hyprland/src/layout/IHyprLayout.hpp&gt;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make[2]: *** [CMakeFiles/hy3.dir/build.make:79: CMakeFiles/hy3.dir/src/main.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/hy3.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

hyprlandPlugins.hypr-darkwindow
<pre>      |     ^~~~
      |     REG_RBX
src/Helpers.cpp:265:5: error: &#x27;EXT&#x27; was not declared in this scope
  265 |     EXT.program = createProgram(TEXVERTSRC, TEXFRAGSRCEXT, true, true);
      |     ^~~
src/Helpers.cpp: In destructor &#x27;ShaderHolder::~ShaderHolder()&#x27;:
src/Helpers.cpp:285:5: error: &#x27;CM&#x27; was not declared in this scope
  285 |     CM.destroy();
      |     ^~
src/Helpers.cpp:286:5: error: &#x27;RGBA&#x27; was not declared in this scope
  286 |     RGBA.destroy();
      |     ^~~~
src/Helpers.cpp:287:5: error: &#x27;RGBX&#x27; was not declared in this scope; did you mean &#x27;REG_RBX&#x27;?
  287 |     RGBX.destroy();
      |     ^~~~
      |     REG_RBX
src/Helpers.cpp:288:5: error: &#x27;EXT&#x27; was not declared in this scope
  288 |     EXT.destroy();
      |     ^~~
make: *** [Makefile:23: out/obj/Helpers.o] Error 1</pre>

hyprlandPlugins.hypr-dynamic-cursors
<pre>      |                                   ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   24 |         update();
      |         ~~~~~~~~~
   25 |     });
      |     ~~
In file included from src/globals.hpp:3,
                 from src/highres.cpp:1:
/nix/store/m8ggwz0p0mjrc9q5lp78pa4gf8ppn3qc-hyprland-0.54.0-dev/include/hyprland/src/plugins/PluginAPI.hpp:163:63: note: declared here
  163 |     APICALL [[deprecated]] [[nodiscard]] SP&lt;HOOK_CALLBACK_FN&gt; registerCallbackDynamic(HANDLE handle, const std::string&amp; event, HOOK_CALLBACK_FN fn);
      |                                                               ^~~~~~~~~~~~~~~~~~~~~~~
src/highres.cpp:23:99: error: could not convert &#x27;&lt;lambda closure object&gt;CHighresHandler::CHighresHandler()::&lt;lambda(void*, int&amp;, std::any)&gt;{((CHighresHandler*)this)}&#x27; from &#x27;CHighresHandler::CHighresHandler()::&lt;lambda(void*, int&amp;, std::any)&gt;&#x27; to &#x27;HOOK_CALLBACK_FN&#x27; {aka &#x27;Hypr_dummyClass&#x27;}
   23 |     static const auto PCALLBACK = HyprlandAPI::registerCallbackDynamic(PHANDLE, &quot;configReloaded&quot;, [&amp;](void* self, SCallbackInfo&amp;, std::any data) {
      |                                                                                                   ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
      |                                                                                                   |
      |                                                                                                   CHighresHandler::CHighresHandler()::&lt;lambda(void*, int&amp;, std::any)&gt;
   24 |         update();
      |         ~~~~~~~~~
   25 |     });
      |     ~
make: *** [Makefile:20: out/highres.o] Error 1</pre>

hyprlandPlugins.hyprbars
<pre>      |                                                           pluginInit(void*)::&lt;lambda(void*, int&amp;, std::any)&gt;
/build/hyprbars/main.cpp:154:103: error: &#x27;SCallbackInfo&#x27; has not been declared; did you mean &#x27;SCallstackFrameInfo&#x27;?
  154 |     static auto P4 = HyprlandAPI::registerCallbackDynamic(PHANDLE, &quot;preConfigReload&quot;, [&amp;](void* self, SCallbackInfo&amp; info, std::any data) { onPreConfigReload(); });
      |                                                                                                       ^~~~~~~~~~~~~
      |                                                                                                       SCallstackFrameInfo
/build/hyprbars/main.cpp:154:58: warning: &#x27;SP&lt;Hypr_dummyClass&gt; HyprlandAPI::registerCallbackDynamic(void*, const std::string&amp;, HOOK_CALLBACK_FN)&#x27; is deprecated [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
  154 |     static auto P4 = HyprlandAPI::registerCallbackDynamic(PHANDLE, &quot;preConfigReload&quot;, [&amp;](void* self, SCallbackInfo&amp; info, std::any data) { onPreConfigReload(); });
      |                      ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/m8ggwz0p0mjrc9q5lp78pa4gf8ppn3qc-hyprland-0.54.0-dev/include/hyprland/src/plugins/PluginAPI.hpp:163:63: note: declared here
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
In file included from /build/hyprexpo/ExpoGesture.cpp:3:
/build/hyprexpo/overview.hpp:9:10: fatal error: hyprland/src/managers/HookSystemManager.hpp: No such file or directory
    9 | #include &lt;hyprland/src/managers/HookSystemManager.hpp&gt;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make[2]: *** [CMakeFiles/hyprexpo.dir/build.make:79: CMakeFiles/hyprexpo.dir/ExpoGesture.cpp.o] Error 1
In file included from /build/hyprexpo/OverviewPassElement.cpp:3:
/build/hyprexpo/overview.hpp:9:10: fatal error: hyprland/src/managers/HookSystemManager.hpp: No such file or directory
    9 | #include &lt;hyprland/src/managers/HookSystemManager.hpp&gt;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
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
build flags: -j4 SHELL=/nix/store/2hjsch59amjs3nbgh7ahcfzm2bfwl8zi-bash-5.3p9/bin/bash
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
<pre>[5/14] Compiling C++ object src/gestures/libgestures.a.p/Gestures.cpp.o
[6/14] Linking static target src/gestures/libgestures.a
[7/14] Compiling C++ object src/libhyprgrass.so.p/main.cpp.o
FAILED: [code=1] src/libhyprgrass.so.p/main.cpp.o
g++ -Isrc/libhyprgrass.so.p -Isrc -I../src -I/nix/store/h697bbvf9pjklm0hqar9b0mhdj5jmh88-wf-touch-0-unstable-2021-03-19-dev/include -I/nix/store/n86w3samll36nmayl4w4b8c13n9saib0-glm-1.0.2/include -I/nix/store/s60msvirzaknyjgpsc8yyld1qg5i3hn5-pixman-0.46.4/include/pixman-1 -I/nix/store/kiw1h4pbwcfxcfr8ipkb8915avawq3q8-libinput-1.29.2-dev/include -I/nix/store/blr5zdnxfckm1690cdx6anmh3s17sx5p-wayland-1.24.0-dev/include -I/nix/store/ixxx8nb52qxl25lix063rb35lk94p7r8-libxkbcommon-1.11.0-dev/include -I/nix/store/6g92fqnx6cwza2243r78p7rqmay8ssik-libdrm-2.4.131-dev/include -I/nix/store/6g92fqnx6cwza2243r78p7rqmay8ssik-libdrm-2.4.131-dev/include/libdrm -I/nix/store/m8ggwz0p0mjrc9q5lp78pa4gf8ppn3qc-hyprland-0.54.0-dev/include -I/nix/store/m8ggwz0p0mjrc9q5lp78pa4gf8ppn3qc-hyprland-0.54.0-dev/include/hyprland/protocols -I/nix/store/m8ggwz0p0mjrc9q5lp78pa4gf8ppn3qc-hyprland-0.54.0-dev/include/hyprland -I/nix/store/mb5v1v6sfdvh3yrpkgr1dqyn9k66lskm-aquamarine-0.10.0-dev/include -I/nix/store/2pfjag759wflbzpvginva62kkn215c2j-cairo-1.18.4-dev/include/cairo -I/nix/store/374f5mfap8y7i6rzc3qnq249ym1nxfdq-freetype-2.13.3-dev/include/freetype2 -I/nix/store/374f5mfap8y7i6rzc3qnq249ym1nxfdq-freetype-2.13.3-dev/include -I/nix/store/lhzl3z3rgn2zif730ww2fyb1d8gfrnk1-libxcb-1.17.0-dev/include -I/nix/store/ddfsi25b7zssb6wy7mkaxg0j9khpjdbg-hyprcursor-0.1.13-dev/include -I/nix/store/q7klgq25ck0xwsalrppxwk7zlnla6nvp-hyprgraphics-0.5.0-dev/include -I/nix/store/hwy1841lyry7i7nkyhayvqq18hg7ajg7-hyprlang-0.6.8-dev/include -I/nix/store/78flmmd1gaa3b4s8kbz8is6lg4kbvvk9-hyprutils-0.11.0-dev/include -I/nix/store/3drkfkyzxfb9rcpnv1xy0nvdj78qngy8-libglvnd-1.7.0-dev/include -I/nix/store/1ssj40scx81hsxriwzmwrdwj9j9y19jp-libxcb-errors-1.0.1-dev/include -I/nix/store/cmkhcjaky7nc8cr1j7v84rwhfmy34g4h-libxcb-wm-0.4.2-dev/include -fdiagnostics-color=always -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -std=c++23 -fPIC -DWLR_USE_UNSTABLE -MD -MQ src/libhyprgrass.so.p/main.cpp.o -MF src/libhyprgrass.so.p/main.cpp.o.d -o src/libhyprgrass.so.p/main.cpp.o -c ../src/main.cpp
../src/main.cpp:5:10: fatal error: src/managers/HookSystemManager.hpp: No such file or directory
    5 | #include &quot;src/managers/HookSystemManager.hpp&quot;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
[8/14] Compiling C++ object src/libhyprgrass.so.p/GestureManager.cpp.o
FAILED: [code=1] src/libhyprgrass.so.p/GestureManager.cpp.o
g++ -Isrc/libhyprgrass.so.p -Isrc -I../src -I/nix/store/h697bbvf9pjklm0hqar9b0mhdj5jmh88-wf-touch-0-unstable-2021-03-19-dev/include -I/nix/store/n86w3samll36nmayl4w4b8c13n9saib0-glm-1.0.2/include -I/nix/store/s60msvirzaknyjgpsc8yyld1qg5i3hn5-pixman-0.46.4/include/pixman-1 -I/nix/store/kiw1h4pbwcfxcfr8ipkb8915avawq3q8-libinput-1.29.2-dev/include -I/nix/store/blr5zdnxfckm1690cdx6anmh3s17sx5p-wayland-1.24.0-dev/include -I/nix/store/ixxx8nb52qxl25lix063rb35lk94p7r8-libxkbcommon-1.11.0-dev/include -I/nix/store/6g92fqnx6cwza2243r78p7rqmay8ssik-libdrm-2.4.131-dev/include -I/nix/store/6g92fqnx6cwza2243r78p7rqmay8ssik-libdrm-2.4.131-dev/include/libdrm -I/nix/store/m8ggwz0p0mjrc9q5lp78pa4gf8ppn3qc-hyprland-0.54.0-dev/include -I/nix/store/m8ggwz0p0mjrc9q5lp78pa4gf8ppn3qc-hyprland-0.54.0-dev/include/hyprland/protocols -I/nix/store/m8ggwz0p0mjrc9q5lp78pa4gf8ppn3qc-hyprland-0.54.0-dev/include/hyprland -I/nix/store/mb5v1v6sfdvh3yrpkgr1dqyn9k66lskm-aquamarine-0.10.0-dev/include -I/nix/store/2pfjag759wflbzpvginva62kkn215c2j-cairo-1.18.4-dev/include/cairo -I/nix/store/374f5mfap8y7i6rzc3qnq249ym1nxfdq-freetype-2.13.3-dev/include/freetype2 -I/nix/store/374f5mfap8y7i6rzc3qnq249ym1nxfdq-freetype-2.13.3-dev/include -I/nix/store/lhzl3z3rgn2zif730ww2fyb1d8gfrnk1-libxcb-1.17.0-dev/include -I/nix/store/ddfsi25b7zssb6wy7mkaxg0j9khpjdbg-hyprcursor-0.1.13-dev/include -I/nix/store/q7klgq25ck0xwsalrppxwk7zlnla6nvp-hyprgraphics-0.5.0-dev/include -I/nix/store/hwy1841lyry7i7nkyhayvqq18hg7ajg7-hyprlang-0.6.8-dev/include -I/nix/store/78flmmd1gaa3b4s8kbz8is6lg4kbvvk9-hyprutils-0.11.0-dev/include -I/nix/store/3drkfkyzxfb9rcpnv1xy0nvdj78qngy8-libglvnd-1.7.0-dev/include -I/nix/store/1ssj40scx81hsxriwzmwrdwj9j9y19jp-libxcb-errors-1.0.1-dev/include -I/nix/store/cmkhcjaky7nc8cr1j7v84rwhfmy34g4h-libxcb-wm-0.4.2-dev/include -fdiagnostics-color=always -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -std=c++23 -fPIC -DWLR_USE_UNSTABLE -MD -MQ src/libhyprgrass.so.p/GestureManager.cpp.o -MF src/libhyprgrass.so.p/GestureManager.cpp.o.d -o src/libhyprgrass.so.p/GestureManager.cpp.o -c ../src/GestureManager.cpp
In file included from ../src/GestureManager.cpp:2:
../src/HyprLogger.hpp:2:10: fatal error: hyprland/src/debug/Log.hpp: No such file or directory
    2 | #include &lt;hyprland/src/debug/Log.hpp&gt;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
[9/14] Compiling C++ object src/gestures/test/test-gestures.p/MockGestureManager.cpp.o
[10/14] Compiling C++ object src/gestures/test/test-gestures.p/test.cpp.o
ninja: build stopped: subcommand failed.</pre>

hyprlandPlugins.hyprscrolling
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: -j4 SHELL=/nix/store/2hjsch59amjs3nbgh7ahcfzm2bfwl8zi-bash-5.3p9/bin/bash
[ 25%] Building CXX object CMakeFiles/hyprscrolling.dir/Scrolling.cpp.o
[ 50%] Building CXX object CMakeFiles/hyprscrolling.dir/main.cpp.o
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
<pre>    libexecdir   : /nix/store/28dx34q60kc4qww554sz6539p6bmrkga-hyprsplit-0.53.1/libexec
    localedir    : /nix/store/28dx34q60kc4qww554sz6539p6bmrkga-hyprsplit-0.53.1/share/locale
    mandir       : /nix/store/28dx34q60kc4qww554sz6539p6bmrkga-hyprsplit-0.53.1/share/man
    prefix       : /nix/store/28dx34q60kc4qww554sz6539p6bmrkga-hyprsplit-0.53.1
    sbindir      : /nix/store/28dx34q60kc4qww554sz6539p6bmrkga-hyprsplit-0.53.1/sbin
    wrap_mode    : nodownload

Found ninja-1.13.2 at /nix/store/4siii6hvzs9ymbq37k04vcpx6xnybz21-ninja-1.13.2/bin/ninja
mesonConfigurePhase: enabled\ parallel\ building
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: -j4
[1/2] Compiling C++ object libhyprsplit.so.p/src_main.cpp.o
FAILED: [code=1] libhyprsplit.so.p/src_main.cpp.o
g++ -Ilibhyprsplit.so.p -I. -I.. -I/nix/store/m8ggwz0p0mjrc9q5lp78pa4gf8ppn3qc-hyprland-0.54.0-dev/include -I/nix/store/m8ggwz0p0mjrc9q5lp78pa4gf8ppn3qc-hyprland-0.54.0-dev/include/hyprland/protocols -I/nix/store/m8ggwz0p0mjrc9q5lp78pa4gf8ppn3qc-hyprland-0.54.0-dev/include/hyprland -I/nix/store/mb5v1v6sfdvh3yrpkgr1dqyn9k66lskm-aquamarine-0.10.0-dev/include -I/nix/store/2pfjag759wflbzpvginva62kkn215c2j-cairo-1.18.4-dev/include/cairo -I/nix/store/374f5mfap8y7i6rzc3qnq249ym1nxfdq-freetype-2.13.3-dev/include/freetype2 -I/nix/store/374f5mfap8y7i6rzc3qnq249ym1nxfdq-freetype-2.13.3-dev/include -I/nix/store/lhzl3z3rgn2zif730ww2fyb1d8gfrnk1-libxcb-1.17.0-dev/include -I/nix/store/ddfsi25b7zssb6wy7mkaxg0j9khpjdbg-hyprcursor-0.1.13-dev/include -I/nix/store/q7klgq25ck0xwsalrppxwk7zlnla6nvp-hyprgraphics-0.5.0-dev/include -I/nix/store/hwy1841lyry7i7nkyhayvqq18hg7ajg7-hyprlang-0.6.8-dev/include -I/nix/store/78flmmd1gaa3b4s8kbz8is6lg4kbvvk9-hyprutils-0.11.0-dev/include -I/nix/store/3drkfkyzxfb9rcpnv1xy0nvdj78qngy8-libglvnd-1.7.0-dev/include -I/nix/store/6g92fqnx6cwza2243r78p7rqmay8ssik-libdrm-2.4.131-dev/include -I/nix/store/6g92fqnx6cwza2243r78p7rqmay8ssik-libdrm-2.4.131-dev/include/libdrm -I/nix/store/kiw1h4pbwcfxcfr8ipkb8915avawq3q8-libinput-1.29.2-dev/include -I/nix/store/ixxx8nb52qxl25lix063rb35lk94p7r8-libxkbcommon-1.11.0-dev/include -I/nix/store/blr5zdnxfckm1690cdx6anmh3s17sx5p-wayland-1.24.0-dev/include -I/nix/store/1ssj40scx81hsxriwzmwrdwj9j9y19jp-libxcb-errors-1.0.1-dev/include -I/nix/store/cmkhcjaky7nc8cr1j7v84rwhfmy34g4h-libxcb-wm-0.4.2-dev/include -I/nix/store/s60msvirzaknyjgpsc8yyld1qg5i3hn5-pixman-0.46.4/include/pixman-1 -fdiagnostics-color=always -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -std=c++23 -DWLR_USE_UNSTABLE -fPIC -MD -MQ libhyprsplit.so.p/src_main.cpp.o -MF libhyprsplit.so.p/src_main.cpp.o.d -o libhyprsplit.so.p/src_main.cpp.o -c ../src/main.cpp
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
build flags: -j4 SHELL=/nix/store/2hjsch59amjs3nbgh7ahcfzm2bfwl8zi-bash-5.3p9/bin/bash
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
/nix/store/m8ggwz0p0mjrc9q5lp78pa4gf8ppn3qc-hyprland-0.54.0-dev/include/hyprland/src/desktop/state/FocusState.hpp:31:32: note: candidate 1: &#x27;void Desktop::CFocusState::fullWindowFocus(PHLWINDOW, Desktop::eFocusReason, SP&lt;CWLSurfaceResource&gt;, bool)&#x27;
   31 |         void                   fullWindowFocus(PHLWINDOW w, eFocusReason reason, SP&lt;CWLSurfaceResource&gt; surface = nullptr, bool forceFSCycle = false);
      |                                ^~~~~~~~~~~~~~~
/nix/store/m8ggwz0p0mjrc9q5lp78pa4gf8ppn3qc-hyprland-0.54.0-dev/include/hyprland/src/desktop/state/FocusState.hpp:31:32: note: candidate expects 4 arguments, 1 provided
/build/xtra-dispatchers/main.cpp: In function &#x27;SDispatchResult bringAllFrom(std::string)&#x27;:
/build/xtra-dispatchers/main.cpp:106:47: error: no matching function for call to &#x27;Desktop::CFocusState::fullWindowFocus(const Hyprutils::Memory::CSharedPointer&lt;Desktop::View::CWindow&gt;&amp;)&#x27;
  106 |         Desktop::focusState()-&gt;fullWindowFocus(PLASTWINDOW);
      |         ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~
/build/xtra-dispatchers/main.cpp:106:47: note: there is 1 candidate
/nix/store/m8ggwz0p0mjrc9q5lp78pa4gf8ppn3qc-hyprland-0.54.0-dev/include/hyprland/src/desktop/state/FocusState.hpp:31:32: note: candidate 1: &#x27;void Desktop::CFocusState::fullWindowFocus(PHLWINDOW, Desktop::eFocusReason, SP&lt;CWLSurfaceResource&gt;, bool)&#x27;
   31 |         void                   fullWindowFocus(PHLWINDOW w, eFocusReason reason, SP&lt;CWLSurfaceResource&gt; surface = nullptr, bool forceFSCycle = false);
      |                                ^~~~~~~~~~~~~~~
/nix/store/m8ggwz0p0mjrc9q5lp78pa4gf8ppn3qc-hyprland-0.54.0-dev/include/hyprland/src/desktop/state/FocusState.hpp:31:32: note: candidate expects 4 arguments, 1 provided
make[2]: *** [CMakeFiles/xtra-dispatchers.dir/build.make:93: CMakeFiles/xtra-dispatchers.dir/main.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/xtra-dispatchers.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

---
### `aarch64-linux`

  :x: 15 packages failed to build:

- hyprlandPlugins.borders-plus-plus
- hyprlandPlugins.csgo-vulkan-fix
- hyprlandPlugins.hy3
- hyprlandPlugins.hypr-darkwindow
- hyprlandPlugins.hypr-dynamic-cursors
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

  :white_check_mark: 13 packages built:

- grimblast
- hdrop
- hyprland
- hyprland.dev
- hyprland.man
- hyprpanel
- hyprshade
- hyprshade.dist
- hyprshell
- hyprshot
- nwg-panel
- nwg-panel.dist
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
/nix/store/6wynp150qbx19r4b7bhzms1bcn5sn9xy-hyprland-0.54.0-dev/include/hyprland/src/plugins/PluginAPI.hpp:163:63: note: declared here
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

hyprlandPlugins.hy3
<pre>In file included from /build/source/src/globals.hpp:9,
                 from /build/source/src/main.cpp:8:
/build/source/src/Hy3Layout.hpp:15:10: fatal error: hyprland/src/layout/IHyprLayout.hpp: No such file or directory
   15 | #include &lt;hyprland/src/layout/IHyprLayout.hpp&gt;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make[2]: *** [CMakeFiles/hy3.dir/build.make:79: CMakeFiles/hy3.dir/src/main.cpp.o] Error 1
In file included from /build/source/src/Hy3Node.cpp:14:
/build/source/src/Hy3Layout.hpp:15:10: fatal error: hyprland/src/layout/IHyprLayout.hpp: No such file or directory
   15 | #include &lt;hyprland/src/layout/IHyprLayout.hpp&gt;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
/build/source/src/Hy3Layout.cpp:13:10: fatal error: hyprland/src/managers/LayoutManager.hpp: No such file or directory
   13 | #include &lt;hyprland/src/managers/LayoutManager.hpp&gt;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make[2]: *** [CMakeFiles/hy3.dir/build.make:121: CMakeFiles/hy3.dir/src/Hy3Node.cpp.o] Error 1
make[2]: *** [CMakeFiles/hy3.dir/build.make:107: CMakeFiles/hy3.dir/src/Hy3Layout.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/hy3.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

hyprlandPlugins.hypr-darkwindow
<pre>src/Helpers.cpp:250:5: error: &#x27;RGBX&#x27; was not declared in this scope
  250 |     RGBX.program = createProgram(TEXVERTSRC, TEXFRAGSRCRGBX, true, true);
      |     ^~~~
src/Helpers.cpp:265:5: error: &#x27;EXT&#x27; was not declared in this scope
  265 |     EXT.program = createProgram(TEXVERTSRC, TEXFRAGSRCEXT, true, true);
      |     ^~~
src/Helpers.cpp: In destructor &#x27;ShaderHolder::~ShaderHolder()&#x27;:
src/Helpers.cpp:285:5: error: &#x27;CM&#x27; was not declared in this scope
  285 |     CM.destroy();
      |     ^~
src/Helpers.cpp:286:5: error: &#x27;RGBA&#x27; was not declared in this scope
  286 |     RGBA.destroy();
      |     ^~~~
src/Helpers.cpp:287:5: error: &#x27;RGBX&#x27; was not declared in this scope
  287 |     RGBX.destroy();
      |     ^~~~
src/Helpers.cpp:288:5: error: &#x27;EXT&#x27; was not declared in this scope
  288 |     EXT.destroy();
      |     ^~~
make: *** [Makefile:23: out/obj/Helpers.o] Error 1</pre>

hyprlandPlugins.hypr-dynamic-cursors
<pre>      |                                   ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   24 |         update();
      |         ~~~~~~~~~
   25 |     });
      |     ~~
In file included from src/globals.hpp:3,
                 from src/highres.cpp:1:
/nix/store/6wynp150qbx19r4b7bhzms1bcn5sn9xy-hyprland-0.54.0-dev/include/hyprland/src/plugins/PluginAPI.hpp:163:63: note: declared here
  163 |     APICALL [[deprecated]] [[nodiscard]] SP&lt;HOOK_CALLBACK_FN&gt; registerCallbackDynamic(HANDLE handle, const std::string&amp; event, HOOK_CALLBACK_FN fn);
      |                                                               ^~~~~~~~~~~~~~~~~~~~~~~
src/highres.cpp:23:99: error: could not convert &#x27;&lt;lambda closure object&gt;CHighresHandler::CHighresHandler()::&lt;lambda(void*, int&amp;, std::any)&gt;{((CHighresHandler*)this)}&#x27; from &#x27;CHighresHandler::CHighresHandler()::&lt;lambda(void*, int&amp;, std::any)&gt;&#x27; to &#x27;HOOK_CALLBACK_FN&#x27; {aka &#x27;Hypr_dummyClass&#x27;}
   23 |     static const auto PCALLBACK = HyprlandAPI::registerCallbackDynamic(PHANDLE, &quot;configReloaded&quot;, [&amp;](void* self, SCallbackInfo&amp;, std::any data) {
      |                                                                                                   ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
      |                                                                                                   |
      |                                                                                                   CHighresHandler::CHighresHandler()::&lt;lambda(void*, int&amp;, std::any)&gt;
   24 |         update();
      |         ~~~~~~~~~
   25 |     });
      |     ~
make: *** [Makefile:20: out/highres.o] Error 1</pre>

hyprlandPlugins.hyprbars
<pre>      |                                                           pluginInit(void*)::&lt;lambda(void*, int&amp;, std::any)&gt;
/build/hyprbars/main.cpp:154:103: error: &#x27;SCallbackInfo&#x27; has not been declared; did you mean &#x27;SCallstackFrameInfo&#x27;?
  154 |     static auto P4 = HyprlandAPI::registerCallbackDynamic(PHANDLE, &quot;preConfigReload&quot;, [&amp;](void* self, SCallbackInfo&amp; info, std::any data) { onPreConfigReload(); });
      |                                                                                                       ^~~~~~~~~~~~~
      |                                                                                                       SCallstackFrameInfo
/build/hyprbars/main.cpp:154:58: warning: &#x27;SP&lt;Hypr_dummyClass&gt; HyprlandAPI::registerCallbackDynamic(void*, const std::string&amp;, HOOK_CALLBACK_FN)&#x27; is deprecated [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
  154 |     static auto P4 = HyprlandAPI::registerCallbackDynamic(PHANDLE, &quot;preConfigReload&quot;, [&amp;](void* self, SCallbackInfo&amp; info, std::any data) { onPreConfigReload(); });
      |                      ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/6wynp150qbx19r4b7bhzms1bcn5sn9xy-hyprland-0.54.0-dev/include/hyprland/src/plugins/PluginAPI.hpp:163:63: note: declared here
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
In file included from /build/hyprexpo/main.cpp:18:
/build/hyprexpo/overview.hpp:9:10: fatal error: hyprland/src/managers/HookSystemManager.hpp: No such file or directory
    9 | #include &lt;hyprland/src/managers/HookSystemManager.hpp&gt;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make[2]: *** [CMakeFiles/hyprexpo.dir/build.make:121: CMakeFiles/hyprexpo.dir/main.cpp.o] Error 1
In file included from /build/hyprexpo/OverviewPassElement.cpp:3:
/build/hyprexpo/overview.hpp:9:10: fatal error: hyprland/src/managers/HookSystemManager.hpp: No such file or directory
    9 | #include &lt;hyprland/src/managers/HookSystemManager.hpp&gt;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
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
build flags: -j4 SHELL=/nix/store/kysqfpylfpl8yrmgahj1sk6yrih918gl-bash-5.3p9/bin/bash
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
<pre>Found ninja-1.13.2 at /nix/store/vpxbw0zilrdajw7sg5izkwkqv9qbchzg-ninja-1.13.2/bin/ninja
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
g++ -Isrc/libhyprgrass.so.p -Isrc -I../src -I/nix/store/653x5pg3m29vqbczn8c5qgrlqjrr8bqn-wf-touch-0-unstable-2021-03-19-dev/include -I/nix/store/wyi866yhfw1nfg68xqgmwijna58lkgzn-glm-1.0.2/include -I/nix/store/2yjd3pzawnmnbc611wc0ycl3i3q9m54c-pixman-0.46.4/include/pixman-1 -I/nix/store/8qwa9vsqhc1g24j7c3x701jx3l6hlb9f-libinput-1.29.2-dev/include -I/nix/store/rcz559hfbqf1xrrllbhr361ngpxqb1wp-wayland-1.24.0-dev/include -I/nix/store/wdx93z1qyr0ykrpr2yjd7ihwzp0imz07-libxkbcommon-1.11.0-dev/include -I/nix/store/h2b7rhvs37c1rz002j64cd3a8604197c-libdrm-2.4.131-dev/include -I/nix/store/h2b7rhvs37c1rz002j64cd3a8604197c-libdrm-2.4.131-dev/include/libdrm -I/nix/store/6wynp150qbx19r4b7bhzms1bcn5sn9xy-hyprland-0.54.0-dev/include -I/nix/store/6wynp150qbx19r4b7bhzms1bcn5sn9xy-hyprland-0.54.0-dev/include/hyprland/protocols -I/nix/store/6wynp150qbx19r4b7bhzms1bcn5sn9xy-hyprland-0.54.0-dev/include/hyprland -I/nix/store/1ihdgsgim9r489drrmdzhghi338y27l2-aquamarine-0.10.0-dev/include -I/nix/store/6j35bcggnghvak2kq1ipd7anampa36sp-cairo-1.18.4-dev/include/cairo -I/nix/store/ad57d70c1wfmz3ymklc49hjh1q3ksgp1-freetype-2.13.3-dev/include/freetype2 -I/nix/store/ad57d70c1wfmz3ymklc49hjh1q3ksgp1-freetype-2.13.3-dev/include -I/nix/store/10rg3ihj7y4873zhadvq7yc09zmlfpxq-libxcb-1.17.0-dev/include -I/nix/store/cyz3ah5l30bj7vi3cvd3c4vbgxh5ni13-hyprcursor-0.1.13-dev/include -I/nix/store/d5xzji7lan9nj9myl91862k0zc278hjn-hyprgraphics-0.5.0-dev/include -I/nix/store/xw4rbcjx048k9l68gfbk3ib0m19nh4sx-hyprlang-0.6.8-dev/include -I/nix/store/adxlg9kb8jidh3z9qgbr7k9zz1hd7aqh-hyprutils-0.11.0-dev/include -I/nix/store/hpdbg5n5xyq76zc9hx6kixvmjgvzlkrw-libglvnd-1.7.0-dev/include -I/nix/store/g53pdnwn5cznxhka5r3qj8fh7j6j6a03-libxcb-errors-1.0.1-dev/include -I/nix/store/fpmfyw1m2rlf0l27694kbwrjmg81fzm5-libxcb-wm-0.4.2-dev/include -fdiagnostics-color=always -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -std=c++23 -fPIC -DWLR_USE_UNSTABLE -MD -MQ src/libhyprgrass.so.p/main.cpp.o -MF src/libhyprgrass.so.p/main.cpp.o.d -o src/libhyprgrass.so.p/main.cpp.o -c ../src/main.cpp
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
build flags: -j4 SHELL=/nix/store/kysqfpylfpl8yrmgahj1sk6yrih918gl-bash-5.3p9/bin/bash
[ 25%] Building CXX object CMakeFiles/hyprscrolling.dir/Scrolling.cpp.o
[ 50%] Building CXX object CMakeFiles/hyprscrolling.dir/CMakeFiles/4.1.2/CompilerIdCXX/CMakeCXXCompilerId.cpp.o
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
<pre>    libexecdir   : /nix/store/6y1sjw84gx14pdanalpzbmp8b9rmz11q-hyprsplit-0.53.1/libexec
    localedir    : /nix/store/6y1sjw84gx14pdanalpzbmp8b9rmz11q-hyprsplit-0.53.1/share/locale
    mandir       : /nix/store/6y1sjw84gx14pdanalpzbmp8b9rmz11q-hyprsplit-0.53.1/share/man
    prefix       : /nix/store/6y1sjw84gx14pdanalpzbmp8b9rmz11q-hyprsplit-0.53.1
    sbindir      : /nix/store/6y1sjw84gx14pdanalpzbmp8b9rmz11q-hyprsplit-0.53.1/sbin
    wrap_mode    : nodownload

Found ninja-1.13.2 at /nix/store/vpxbw0zilrdajw7sg5izkwkqv9qbchzg-ninja-1.13.2/bin/ninja
mesonConfigurePhase: enabled\ parallel\ building
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: -j4
[1/2] Compiling C++ object libhyprsplit.so.p/src_main.cpp.o
FAILED: [code=1] libhyprsplit.so.p/src_main.cpp.o
g++ -Ilibhyprsplit.so.p -I. -I.. -I/nix/store/6wynp150qbx19r4b7bhzms1bcn5sn9xy-hyprland-0.54.0-dev/include -I/nix/store/6wynp150qbx19r4b7bhzms1bcn5sn9xy-hyprland-0.54.0-dev/include/hyprland/protocols -I/nix/store/6wynp150qbx19r4b7bhzms1bcn5sn9xy-hyprland-0.54.0-dev/include/hyprland -I/nix/store/1ihdgsgim9r489drrmdzhghi338y27l2-aquamarine-0.10.0-dev/include -I/nix/store/6j35bcggnghvak2kq1ipd7anampa36sp-cairo-1.18.4-dev/include/cairo -I/nix/store/ad57d70c1wfmz3ymklc49hjh1q3ksgp1-freetype-2.13.3-dev/include/freetype2 -I/nix/store/ad57d70c1wfmz3ymklc49hjh1q3ksgp1-freetype-2.13.3-dev/include -I/nix/store/10rg3ihj7y4873zhadvq7yc09zmlfpxq-libxcb-1.17.0-dev/include -I/nix/store/cyz3ah5l30bj7vi3cvd3c4vbgxh5ni13-hyprcursor-0.1.13-dev/include -I/nix/store/d5xzji7lan9nj9myl91862k0zc278hjn-hyprgraphics-0.5.0-dev/include -I/nix/store/xw4rbcjx048k9l68gfbk3ib0m19nh4sx-hyprlang-0.6.8-dev/include -I/nix/store/adxlg9kb8jidh3z9qgbr7k9zz1hd7aqh-hyprutils-0.11.0-dev/include -I/nix/store/hpdbg5n5xyq76zc9hx6kixvmjgvzlkrw-libglvnd-1.7.0-dev/include -I/nix/store/h2b7rhvs37c1rz002j64cd3a8604197c-libdrm-2.4.131-dev/include -I/nix/store/h2b7rhvs37c1rz002j64cd3a8604197c-libdrm-2.4.131-dev/include/libdrm -I/nix/store/8qwa9vsqhc1g24j7c3x701jx3l6hlb9f-libinput-1.29.2-dev/include -I/nix/store/wdx93z1qyr0ykrpr2yjd7ihwzp0imz07-libxkbcommon-1.11.0-dev/include -I/nix/store/rcz559hfbqf1xrrllbhr361ngpxqb1wp-wayland-1.24.0-dev/include -I/nix/store/g53pdnwn5cznxhka5r3qj8fh7j6j6a03-libxcb-errors-1.0.1-dev/include -I/nix/store/fpmfyw1m2rlf0l27694kbwrjmg81fzm5-libxcb-wm-0.4.2-dev/include -I/nix/store/2yjd3pzawnmnbc611wc0ycl3i3q9m54c-pixman-0.46.4/include/pixman-1 -fdiagnostics-color=always -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -std=c++23 -DWLR_USE_UNSTABLE -fPIC -MD -MQ libhyprsplit.so.p/src_main.cpp.o -MF libhyprsplit.so.p/src_main.cpp.o.d -o libhyprsplit.so.p/src_main.cpp.o -c ../src/main.cpp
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
build flags: -j4 SHELL=/nix/store/kysqfpylfpl8yrmgahj1sk6yrih918gl-bash-5.3p9/bin/bash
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
/nix/store/6wynp150qbx19r4b7bhzms1bcn5sn9xy-hyprland-0.54.0-dev/include/hyprland/src/desktop/state/FocusState.hpp:31:32: note: candidate 1: &#x27;void Desktop::CFocusState::fullWindowFocus(PHLWINDOW, Desktop::eFocusReason, SP&lt;CWLSurfaceResource&gt;, bool)&#x27;
   31 |         void                   fullWindowFocus(PHLWINDOW w, eFocusReason reason, SP&lt;CWLSurfaceResource&gt; surface = nullptr, bool forceFSCycle = false);
      |                                ^~~~~~~~~~~~~~~
/nix/store/6wynp150qbx19r4b7bhzms1bcn5sn9xy-hyprland-0.54.0-dev/include/hyprland/src/desktop/state/FocusState.hpp:31:32: note: candidate expects 4 arguments, 1 provided
/build/xtra-dispatchers/main.cpp: In function &#x27;SDispatchResult bringAllFrom(std::string)&#x27;:
/build/xtra-dispatchers/main.cpp:106:47: error: no matching function for call to &#x27;Desktop::CFocusState::fullWindowFocus(const Hyprutils::Memory::CSharedPointer&lt;Desktop::View::CWindow&gt;&amp;)&#x27;
  106 |         Desktop::focusState()-&gt;fullWindowFocus(PLASTWINDOW);
      |         ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~
/build/xtra-dispatchers/main.cpp:106:47: note: there is 1 candidate
/nix/store/6wynp150qbx19r4b7bhzms1bcn5sn9xy-hyprland-0.54.0-dev/include/hyprland/src/desktop/state/FocusState.hpp:31:32: note: candidate 1: &#x27;void Desktop::CFocusState::fullWindowFocus(PHLWINDOW, Desktop::eFocusReason, SP&lt;CWLSurfaceResource&gt;, bool)&#x27;
   31 |         void                   fullWindowFocus(PHLWINDOW w, eFocusReason reason, SP&lt;CWLSurfaceResource&gt; surface = nullptr, bool forceFSCycle = false);
      |                                ^~~~~~~~~~~~~~~
/nix/store/6wynp150qbx19r4b7bhzms1bcn5sn9xy-hyprland-0.54.0-dev/include/hyprland/src/desktop/state/FocusState.hpp:31:32: note: candidate expects 4 arguments, 1 provided
make[2]: *** [CMakeFiles/xtra-dispatchers.dir/build.make:93: CMakeFiles/xtra-dispatchers.dir/main.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/xtra-dispatchers.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
