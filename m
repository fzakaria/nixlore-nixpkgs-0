From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hyprland: 0.55.4 -> 0.56.0
Date: Mon, 20 Jul 2026 10:21:28 +0000
Message-ID: <543773.c5021186451@nixpkgs.nixlore.dev>
In-Reply-To: <543773@nixpkgs.nixlore.dev>
References: <543773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543773#issuecomment-5021186451
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 543773`
Commit: `58cf1f344fe406138bf0f61647d6a9f3f36c3f14`

---
### `x86_64-linux`

  :x: 12 packages failed to build:

- hyprlandPlugins.borders-plus-plus
- hyprlandPlugins.csgo-vulkan-fix
- hyprlandPlugins.hy3
- hyprlandPlugins.hypr-darkwindow
- hyprlandPlugins.hypr-dynamic-cursors
- hyprlandPlugins.hyprbars
- hyprlandPlugins.hyprfocus
- hyprlandPlugins.hyprgrass
- hyprlandPlugins.hyprspace
- hyprlandPlugins.hyprsplit
- hyprlandPlugins.imgborders
- hyprmagnifier

  :white_check_mark: 31 packages built:

- aquamarine
- grimblast
- hdrop
- hyprcursor
- hyprgraphics
- hypridle
- hyprland
- hyprland-protocols
- hyprland-qt-support
- hyprland-qtutils
- hyprlang
- hyprlauncher
- hyprlock
- hyprmoncfg
- hyprpanel
- hyprpaper
- hyprpicker
- hyprpolkitagent
- hyprpwcenter
- hyprshade
- hyprshell
- hyprshot
- hyprshutdown
- hyprsunset
- hyprsysteminfo
- hyprtoolkit
- hyprutils
- hyprwayland-scanner
- hyprwire
- nwg-panel
- xdg-desktop-portal-hyprland

---

Error logs: `x86_64-linux`

hyprlandPlugins.borders-plus-plus
<pre>   30 |         PHLANIMVAR&lt;Vector2D&gt; m_realSize;
      |                              ^~~~~~~~~~
/build/borders-plus-plus/borderDeco.cpp: In member function &#x27;virtual void CBordersPlusPlus::updateWindow(PHLWINDOW)&#x27;:
/build/borders-plus-plus/borderDeco.cpp:159:33: error: &#x27;PHLANIMVAR&lt;Hyprutils::Math::Vector2D&gt; Desktop::View::CGeometricMovableAnimated::m_realPosition&#x27; is protected within this context
  159 |     m_lastWindowPos  = pWindow-&gt;m_realPosition-&gt;value();
      |                                 ^~~~~~~~~~~~~~
/nix/store/7q5ij9mwnr8y50kql652vs1yyr31il39-hyprland-0.56.0-dev/include/hyprland/src/desktop/view/types/GeometricMovableAnimated.hpp:29:30: note: declared protected here
   29 |         PHLANIMVAR&lt;Vector2D&gt; m_realPosition;
      |                              ^~~~~~~~~~~~~~
/build/borders-plus-plus/borderDeco.cpp:160:33: error: &#x27;PHLANIMVAR&lt;Hyprutils::Math::Vector2D&gt; Desktop::View::CGeometricMovableAnimated::m_realSize&#x27; is protected within this context
  160 |     m_lastWindowSize = pWindow-&gt;m_realSize-&gt;value();
      |                                 ^~~~~~~~~~
/nix/store/7q5ij9mwnr8y50kql652vs1yyr31il39-hyprland-0.56.0-dev/include/hyprland/src/desktop/view/types/GeometricMovableAnimated.hpp:30:30: note: declared protected here
   30 |         PHLANIMVAR&lt;Vector2D&gt; m_realSize;
      |                              ^~~~~~~~~~
make[2]: *** [CMakeFiles/borders-plus-plus.dir/build.make:121: CMakeFiles/borders-plus-plus.dir/main.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[2]: *** [CMakeFiles/borders-plus-plus.dir/build.make:93: CMakeFiles/borders-plus-plus.dir/borderDeco.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/borders-plus-plus.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

hyprlandPlugins.csgo-vulkan-fix
<pre>  200 |                     return result;
      |                     ~~~~~~~~~~~~~~
  201 |                 }
      |                 ~
  202 |
      |
  203 |                 return result;
      |                 ~~~~~~~~~~~~~~
  204 |             },
      |             ~~
  205 |             Hyprlang::SHandlerOptions{});
      |             ~~~~~~~~~~~~~~~~~~~~~~~~~~~~
In file included from /build/csgo-vulkan-fix/globals.hpp:3,
                 from /build/csgo-vulkan-fix/main.cpp:16:
/nix/store/7q5ij9mwnr8y50kql652vs1yyr31il39-hyprland-0.56.0-dev/include/hyprland/src/plugins/PluginAPI.hpp:151:33: note: declared here
  151 |     APICALL [[deprecated]] bool addConfigKeyword(HANDLE handle, const std::string&amp; name, Hyprlang::PCONFIGHANDLERFUNC fn, Hyprlang::SHandlerOptions opts);
      |                                 ^~~~~~~~~~~~~~~~
make[2]: *** [CMakeFiles/csgo-vulkan-fix.dir/build.make:93: CMakeFiles/csgo-vulkan-fix.dir/main.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/csgo-vulkan-fix.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

hyprlandPlugins.hy3
<pre>      |                                                   ^~~~~~~~~
In file included from /build/source/src/globals.hpp:11,
                 from /build/source/src/dispatchers.cpp:15:
/build/source/src/Hy3Layout.hpp:183:9: error: &#x27;CMonitor&#x27; does not name a type
  183 |         CMonitor* monitor();
      |         ^~~~~~~~
/build/source/src/dispatchers.cpp: In function &#x27;SDispatchResult moveFocus(ShiftDirection, bool, std::optional&lt;bool&gt;)&#x27;:
/build/source/src/dispatchers.cpp:326:17: error: &#x27;class CWorkspace&#x27; has no member named &#x27;m_hasFullscreenWindow&#x27;
  326 |         if (ws-&gt;m_hasFullscreenWindow) {
      |                 ^~~~~~~~~~~~~~~~~~~~~
make[2]: *** [CMakeFiles/hy3.dir/build.make:121: CMakeFiles/hy3.dir/src/Hy3Node.cpp.o] Error 1
In file included from /build/source/src/globals.hpp:11,
                 from /build/source/src/main.cpp:9:
/build/source/src/Hy3Layout.hpp:183:9: error: &#x27;CMonitor&#x27; does not name a type
  183 |         CMonitor* monitor();
      |         ^~~~~~~~
make[2]: *** [CMakeFiles/hy3.dir/build.make:93: CMakeFiles/hy3.dir/src/dispatchers.cpp.o] Error 1
make[2]: *** [CMakeFiles/hy3.dir/build.make:79: CMakeFiles/hy3.dir/src/main.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/hy3.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

hyprlandPlugins.hypr-darkwindow
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/0p2f6nq0xx6v38kfc4rfdpylfsm8l0gm-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: SHELL=/nix/store/v8llyqw71lygr2llhmcc8ya5bdlzq45v-bash-5.3p9/bin/bash
g++ -I/nix/store/7q5ij9mwnr8y50kql652vs1yyr31il39-hyprland-0.56.0-dev/include -I/nix/store/7q5ij9mwnr8y50kql652vs1yyr31il39-hyprland-0.56.0-dev/include/hyprland/protocols -I/nix/store/7q5ij9mwnr8y50kql652vs1yyr31il39-hyprland-0.56.0-dev/include/hyprland -I/nix/store/7q5ij9mwnr8y50kql652vs1yyr31il39-hyprland-0.56.0-dev/include/hyprland/src -I/nix/store/xmqnsmwddvr8fh3092dghqxg0sniilr4-aquamarine-0.13.0-dev/include -I/nix/store/w62n1ddvi36nk5sl9am3n758cm542q3z-cairo-1.18.4-dev/include/cairo -I/nix/store/f7symbs7clrx8sjm1fkvmsnis6lq635n-freetype-2.14.3-dev/include/freetype2 -I/nix/store/f7symbs7clrx8sjm1fkvmsnis6lq635n-freetype-2.14.3-dev/include -I/nix/store/6cb7wx69cn0wislifq716mgm4dl9gq82-pixman-0.46.4/include/pixman-1 -I/nix/store/78mq8ngpxjz6r0cwlmj6hpcf59gl70db-libxcb-1.17.0-dev/include -I/nix/store/g9lkprd8ag07h06a2v47wgnp5sq8fbap-hyprcursor-0.1.13-dev/include -I/nix/store/xzbyc421cslabai958f0x2zqzllv5lj6-hyprgraphics-0.5.1-dev/include -I/nix/store/bvpjkkq3jj6rxpmk205kb9jffpmyz167-hyprlang-0.6.8-dev/include -I/nix/store/yznfvxpmxawjd1cjgkw53q8whq0qwpr8-hyprutils-0.14.0-dev/include -I/nix/store/6jgj49a3i2jrb9qfx7l6kq32hs6jbmsh-libglvnd-1.7.0-dev/include -I/nix/store/flfs8saab9nfiwhi03r7jzb5p3y0d18i-libdrm-2.4.134-dev/include -I/nix/store/flfs8saab9nfiwhi03r7jzb5p3y0d18i-libdrm-2.4.134-dev/include/libdrm -I/nix/store/arlmhkj06cj0sf1vmvj7zbkha1r5kj2k-libinput-1.31.3-dev/include -I/nix/store/8xfv740cirnhdi4ywby3rnwv4yn7p5dx-libxkbcommon-1.13.2-dev/include -I/nix/store/dnyi059nwg0fyv3iz2npr578p20mwl0d-wayland-1.25.0-dev/include -I/nix/store/akjf3zbiria8qadc5avqc4mxzg55sn6y-libxcb-errors-1.0.1-dev/include -I/nix/store/hmmizf7yyibra4kjqx04m0zc08fw53p2-libxcb-wm-0.4.2-dev/include -fPIC --no-gnu-unique -Isrc/ -g -std=c++2b -MT out/obj/CustomShader.o -MMD -MP -MF out/obj/CustomShader.d -c src/CustomShader.cpp -o out/obj/CustomShader.o
In file included from src/CustomShader.cpp:7:
src/State.h:25:10: fatal error: hyprland/src/managers/PointerManager.hpp: No such file or directory
   25 | #include &lt;hyprland/src/managers/PointerManager.hpp&gt;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make: *** [Makefile:24: out/obj/CustomShader.o] Error 1</pre>

hyprlandPlugins.hypr-dynamic-cursors
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/dw861z6yjdh009mla12ayy0lmplckml3-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: SHELL=/nix/store/v8llyqw71lygr2llhmcc8ya5bdlzq45v-bash-5.3p9/bin/bash
g++ -Wall -fPIC -std=c++26 -g -I/nix/store/7q5ij9mwnr8y50kql652vs1yyr31il39-hyprland-0.56.0-dev/include -I/nix/store/7q5ij9mwnr8y50kql652vs1yyr31il39-hyprland-0.56.0-dev/include/hyprland/protocols -I/nix/store/7q5ij9mwnr8y50kql652vs1yyr31il39-hyprland-0.56.0-dev/include/hyprland -I/nix/store/7q5ij9mwnr8y50kql652vs1yyr31il39-hyprland-0.56.0-dev/include/hyprland/src -I/nix/store/7q5ij9mwnr8y50kql652vs1yyr31il39-hyprland-0.56.0-dev/include/hyprland/src -I/nix/store/xmqnsmwddvr8fh3092dghqxg0sniilr4-aquamarine-0.13.0-dev/include -I/nix/store/w62n1ddvi36nk5sl9am3n758cm542q3z-cairo-1.18.4-dev/include/cairo -I/nix/store/f7symbs7clrx8sjm1fkvmsnis6lq635n-freetype-2.14.3-dev/include/freetype2 -I/nix/store/f7symbs7clrx8sjm1fkvmsnis6lq635n-freetype-2.14.3-dev/include -I/nix/store/6cb7wx69cn0wislifq716mgm4dl9gq82-pixman-0.46.4/include/pixman-1 -I/nix/store/78mq8ngpxjz6r0cwlmj6hpcf59gl70db-libxcb-1.17.0-dev/include -I/nix/store/g9lkprd8ag07h06a2v47wgnp5sq8fbap-hyprcursor-0.1.13-dev/include -I/nix/store/xzbyc421cslabai958f0x2zqzllv5lj6-hyprgraphics-0.5.1-dev/include -I/nix/store/bvpjkkq3jj6rxpmk205kb9jffpmyz167-hyprlang-0.6.8-dev/include -I/nix/store/yznfvxpmxawjd1cjgkw53q8whq0qwpr8-hyprutils-0.14.0-dev/include -I/nix/store/6jgj49a3i2jrb9qfx7l6kq32hs6jbmsh-libglvnd-1.7.0-dev/include -I/nix/store/flfs8saab9nfiwhi03r7jzb5p3y0d18i-libdrm-2.4.134-dev/include -I/nix/store/flfs8saab9nfiwhi03r7jzb5p3y0d18i-libdrm-2.4.134-dev/include/libdrm -I/nix/store/arlmhkj06cj0sf1vmvj7zbkha1r5kj2k-libinput-1.31.3-dev/include -I/nix/store/8xfv740cirnhdi4ywby3rnwv4yn7p5dx-libxkbcommon-1.13.2-dev/include -I/nix/store/dnyi059nwg0fyv3iz2npr578p20mwl0d-wayland-1.25.0-dev/include -I/nix/store/akjf3zbiria8qadc5avqc4mxzg55sn6y-libxcb-errors-1.0.1-dev/include -I/nix/store/hmmizf7yyibra4kjqx04m0zc08fw53p2-libxcb-wm-0.4.2-dev/include --no-gnu-unique   -c src/cursor.cpp -o out/cursor.o
src/cursor.cpp:5:10: fatal error: hyprland/src/managers/CursorManager.hpp: No such file or directory
    5 | #include &lt;hyprland/src/managers/CursorManager.hpp&gt;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make: *** [Makefile:26: out/cursor.o] Error 1</pre>

hyprlandPlugins.hyprbars
<pre>/build/hyprbars/main.cpp: In function &#x27;PLUGIN_DESCRIPTION_INFO pluginInit(void*)&#x27;:
/build/hyprbars/main.cpp:251:38: warning: &#x27;bool HyprlandAPI::addConfigKeyword(void*, const std::string&amp;, Hyprlang::PCONFIGHANDLERFUNC, Hyprlang::SHandlerOptions)&#x27; is deprecated [8;;https://gcc.gnu.org/onlinedocs/gcc-16.1.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
  251 |         HyprlandAPI::addConfigKeyword(PHANDLE, &quot;plugin:hyprbars:hyprbars-button&quot;, onNewButton, Hyprlang::SHandlerOptions{});
      |         ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
In file included from /build/hyprbars/globals.hpp:3,
                 from /build/hyprbars/barDeco.hpp:14,
                 from /build/hyprbars/main.cpp:20:
/nix/store/7q5ij9mwnr8y50kql652vs1yyr31il39-hyprland-0.56.0-dev/include/hyprland/src/plugins/PluginAPI.hpp:151:33: note: declared here
  151 |     APICALL [[deprecated]] bool addConfigKeyword(HANDLE handle, const std::string&amp; name, Hyprlang::PCONFIGHANDLERFUNC fn, Hyprlang::SHandlerOptions opts);
      |                                 ^~~~~~~~~~~~~~~~
/build/hyprbars/main.cpp:258:35: error: &#x27;class CCompositor&#x27; has no member named &#x27;m_windows&#x27;
  258 |     for (auto&amp; w : g_pCompositor-&gt;m_windows) {
      |                                   ^~~~~~~~~
/build/hyprbars/main.cpp: In function &#x27;void pluginExit()&#x27;:
/build/hyprbars/main.cpp:271:35: error: &#x27;class CCompositor&#x27; has no member named &#x27;m_monitors&#x27;
  271 |     for (auto&amp; m : g_pCompositor-&gt;m_monitors)
      |                                   ^~~~~~~~~~
make[2]: *** [CMakeFiles/hyprbars.dir/build.make:121: CMakeFiles/hyprbars.dir/main.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/hyprbars.dir/all] Error 2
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
build flags: -j32 SHELL=/nix/store/v8llyqw71lygr2llhmcc8ya5bdlzq45v-bash-5.3p9/bin/bash
[ 33%] Building CXX object CMakeFiles/hyprfocus.dir/CMakeFiles/4.1.2/CompilerIdCXX/CMakeCXXCompilerId.cpp.o
[ 66%] Building CXX object CMakeFiles/hyprfocus.dir/main.cpp.o
/build/hyprfocus/main.cpp:15:10: fatal error: hyprland/src/managers/animation/AnimationManager.hpp: No such file or directory
   15 | #include &lt;hyprland/src/managers/animation/AnimationManager.hpp&gt;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make[2]: *** [CMakeFiles/hyprfocus.dir/build.make:93: CMakeFiles/hyprfocus.dir/main.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/hyprfocus.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

hyprlandPlugins.hyprgrass
<pre>../src/TouchVisualizer.cpp: In constructor &#x27;Visualizer::Visualizer()&#x27;:
../src/TouchVisualizer.cpp:17:38: error: &#x27;PI&#x27; was not declared in this scope
   17 |     cairo_arc(cairo, R, R, R, 0, 2 * PI);
      |                                      ^~
../src/TouchVisualizer.cpp: In member function &#x27;void Visualizer::onTouchDown(ITouch::SDownEvent)&#x27;:
../src/TouchVisualizer.cpp:66:20: error: &#x27;class CCompositor&#x27; has no member named &#x27;scheduleFrameForMonitor&#x27;
   66 |     g_pCompositor-&gt;scheduleFrameForMonitor(mon);
      |                    ^~~~~~~~~~~~~~~~~~~~~~~
../src/TouchVisualizer.cpp: In member function &#x27;void Visualizer::onTouchUp(ITouch::SUpEvent)&#x27;:
../src/TouchVisualizer.cpp:72:20: error: &#x27;class CCompositor&#x27; has no member named &#x27;scheduleFrameForMonitor&#x27;
   72 |     g_pCompositor-&gt;scheduleFrameForMonitor(Desktop::focusState()-&gt;monitor());
      |                    ^~~~~~~~~~~~~~~~~~~~~~~
../src/TouchVisualizer.cpp: In member function &#x27;void Visualizer::onTouchMotion(ITouch::SMotionEvent)&#x27;:
../src/TouchVisualizer.cpp:78:20: error: &#x27;class CCompositor&#x27; has no member named &#x27;scheduleFrameForMonitor&#x27;
   78 |     g_pCompositor-&gt;scheduleFrameForMonitor(mon);
      |                    ^~~~~~~~~~~~~~~~~~~~~~~
[10/15] Compiling C++ object src/libhyprgrass.so.p/ShimTrackpadGestures.cpp.o
[11/15] Compiling C++ object src/gestures/test/test-gestures.p/test.cpp.o
[12/15] Compiling C++ object src/libhyprgrass.so.p/main.cpp.o
ninja: build stopped: subcommand failed.</pre>

hyprlandPlugins.hyprspace
<pre>src/Globals.hpp:15:10: fatal error: hyprland/src/managers/animation/AnimationManager.hpp: No such file or directory
   15 | #include &lt;hyprland/src/managers/animation/AnimationManager.hpp&gt;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
In file included from src/Overview.cpp:2:
src/Globals.hpp:15:10: fatal error: hyprland/src/managers/animation/AnimationManager.hpp: No such file or directory
   15 | #include &lt;hyprland/src/managers/animation/AnimationManager.hpp&gt;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
In file included from src/Render.cpp:2:
src/Globals.hpp:15:10: fatal error: hyprland/src/managers/animation/AnimationManager.hpp: No such file or directory
   15 | #include &lt;hyprland/src/managers/animation/AnimationManager.hpp&gt;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
In file included from src/main.cpp:12:
src/Globals.hpp:15:10: fatal error: hyprland/src/managers/animation/AnimationManager.hpp: No such file or directory
   15 | #include &lt;hyprland/src/managers/animation/AnimationManager.hpp&gt;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make: *** [Makefile:9: all] Error 1</pre>

hyprlandPlugins.hyprsplit
<pre>    libexecdir   : /nix/store/9xrbwyybs27mkvj45kf2749qfg81r6mf-hyprsplit-0.54.3-unstable-2026-06-11/libexec
    localedir    : /nix/store/9xrbwyybs27mkvj45kf2749qfg81r6mf-hyprsplit-0.54.3-unstable-2026-06-11/share/locale
    mandir       : /nix/store/9xrbwyybs27mkvj45kf2749qfg81r6mf-hyprsplit-0.54.3-unstable-2026-06-11/share/man
    prefix       : /nix/store/9xrbwyybs27mkvj45kf2749qfg81r6mf-hyprsplit-0.54.3-unstable-2026-06-11
    sbindir      : /nix/store/9xrbwyybs27mkvj45kf2749qfg81r6mf-hyprsplit-0.54.3-unstable-2026-06-11/sbin
    wrap_mode    : nodownload

Found ninja-1.13.2 at /nix/store/5czbkipghl1phpvn5fc2f22vk7qgp467-ninja-1.13.2/bin/ninja
mesonConfigurePhase: enabled\ parallel\ building
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: -j32
[1/2] Compiling C++ object libhyprsplit.so.p/src_main.cpp.o
FAILED: [code=1] libhyprsplit.so.p/src_main.cpp.o
g++ -Ilibhyprsplit.so.p -I. -I.. -I/nix/store/7q5ij9mwnr8y50kql652vs1yyr31il39-hyprland-0.56.0-dev/include -I/nix/store/7q5ij9mwnr8y50kql652vs1yyr31il39-hyprland-0.56.0-dev/include/hyprland/protocols -I/nix/store/7q5ij9mwnr8y50kql652vs1yyr31il39-hyprland-0.56.0-dev/include/hyprland -I/nix/store/7q5ij9mwnr8y50kql652vs1yyr31il39-hyprland-0.56.0-dev/include/hyprland/src -I/nix/store/xmqnsmwddvr8fh3092dghqxg0sniilr4-aquamarine-0.13.0-dev/include -I/nix/store/w62n1ddvi36nk5sl9am3n758cm542q3z-cairo-1.18.4-dev/include/cairo -I/nix/store/f7symbs7clrx8sjm1fkvmsnis6lq635n-freetype-2.14.3-dev/include/freetype2 -I/nix/store/f7symbs7clrx8sjm1fkvmsnis6lq635n-freetype-2.14.3-dev/include -I/nix/store/78mq8ngpxjz6r0cwlmj6hpcf59gl70db-libxcb-1.17.0-dev/include -I/nix/store/g9lkprd8ag07h06a2v47wgnp5sq8fbap-hyprcursor-0.1.13-dev/include -I/nix/store/xzbyc421cslabai958f0x2zqzllv5lj6-hyprgraphics-0.5.1-dev/include -I/nix/store/bvpjkkq3jj6rxpmk205kb9jffpmyz167-hyprlang-0.6.8-dev/include -I/nix/store/yznfvxpmxawjd1cjgkw53q8whq0qwpr8-hyprutils-0.14.0-dev/include -I/nix/store/6jgj49a3i2jrb9qfx7l6kq32hs6jbmsh-libglvnd-1.7.0-dev/include -I/nix/store/flfs8saab9nfiwhi03r7jzb5p3y0d18i-libdrm-2.4.134-dev/include -I/nix/store/flfs8saab9nfiwhi03r7jzb5p3y0d18i-libdrm-2.4.134-dev/include/libdrm -I/nix/store/arlmhkj06cj0sf1vmvj7zbkha1r5kj2k-libinput-1.31.3-dev/include -I/nix/store/8xfv740cirnhdi4ywby3rnwv4yn7p5dx-libxkbcommon-1.13.2-dev/include -I/nix/store/dnyi059nwg0fyv3iz2npr578p20mwl0d-wayland-1.25.0-dev/include -I/nix/store/akjf3zbiria8qadc5avqc4mxzg55sn6y-libxcb-errors-1.0.1-dev/include -I/nix/store/hmmizf7yyibra4kjqx04m0zc08fw53p2-libxcb-wm-0.4.2-dev/include -I/nix/store/6cb7wx69cn0wislifq716mgm4dl9gq82-pixman-0.46.4/include/pixman-1 -fdiagnostics-color=always -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -std=c++23 -DWLR_USE_UNSTABLE -fPIC -MD -MQ libhyprsplit.so.p/src_main.cpp.o -MF libhyprsplit.so.p/src_main.cpp.o.d -o libhyprsplit.so.p/src_main.cpp.o -c ../src/main.cpp
../src/main.cpp:20:10: fatal error: hyprland/src/helpers/Monitor.hpp: No such file or directory
   20 | #include &lt;hyprland/src/helpers/Monitor.hpp&gt;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
ninja: build stopped: subcommand failed.</pre>

hyprlandPlugins.imgborders
<pre>      |                                            ^~~~~~~~~
/build/source/ImgBorder.cpp:204:44: error: narrowing conversion of &#x27;10497&#x27; from &#x27;int&#x27; to &#x27;uint8_t&#x27; {aka &#x27;unsigned char&#x27;} [8;;https://gcc.gnu.org/onlinedocs/gcc-16.1.0/gcc/C_002b_002b-Dialect-Options.html#index-Wnarrowing-Wnarrowing8;;]
  204 |                                   .wrapX = GL_REPEAT,
      |                                            ^~~~~~~~~
/build/source/ImgBorder.cpp:215:44: error: narrowing conversion of &#x27;10497&#x27; from &#x27;int&#x27; to &#x27;uint8_t&#x27; {aka &#x27;unsigned char&#x27;} [8;;https://gcc.gnu.org/onlinedocs/gcc-16.1.0/gcc/C_002b_002b-Dialect-Options.html#index-Wnarrowing-Wnarrowing8;;]
  215 |                                   .wrapX = GL_REPEAT,
      |                                            ^~~~~~~~~
/build/source/main.cpp: In function &#x27;PLUGIN_DESCRIPTION_INFO pluginInit(void*)&#x27;:
/build/source/main.cpp:133:33: error: &#x27;class CCompositor&#x27; has no member named &#x27;m_windows&#x27;
  133 |   for (auto &amp;w : g_pCompositor-&gt;m_windows) {
      |                                 ^~~~~~~~~
/build/source/main.cpp: In function &#x27;void pluginExit()&#x27;:
/build/source/main.cpp:147:33: error: &#x27;class CCompositor&#x27; has no member named &#x27;m_monitors&#x27;
  147 |   for (auto &amp;m : g_pCompositor-&gt;m_monitors)
      |                                 ^~~~~~~~~~
make[2]: *** [CMakeFiles/imgborders.dir/build.make:135: CMakeFiles/imgborders.dir/main.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[2]: *** [CMakeFiles/imgborders.dir/build.make:79: CMakeFiles/imgborders.dir/ImgBorder.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/imgborders.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

hyprmagnifier
<pre>[ 60%] Building CXX object CMakeFiles/hyprmagnifier.dir/src/main.cpp.o
[ 72%] Building CXX object CMakeFiles/hyprmagnifier.dir/src/helpers/Monitor.cpp.o
[ 92%] Building CXX object CMakeFiles/hyprmagnifier.dir/protocols/xdg-shell.cpp.o
[ 52%] Building CXX object CMakeFiles/hyprmagnifier.dir/src/debug/Log.cpp.o
[ 64%] Building CXX object CMakeFiles/hyprmagnifier.dir/protocols/wayland.cpp.o
[ 68%] Building CXX object CMakeFiles/hyprmagnifier.dir/protocols/wlr-layer-shell-unstable-v1.cpp.o
[ 60%] Building CXX object CMakeFiles/hyprmagnifier.dir/src/helpers/PoolBuffer.cpp.o
[ 72%] Building CXX object CMakeFiles/hyprmagnifier.dir/protocols/wlr-screencopy-unstable-v1.cpp.o
[ 96%] Building CXX object CMakeFiles/hyprmagnifier.dir/protocols/linux-dmabuf-v1.cpp.o
[ 96%] Building CXX object CMakeFiles/hyprmagnifier.dir/protocols/viewporter.cpp.o
[ 88%] Building CXX object CMakeFiles/hyprmagnifier.dir/protocols/cursor-shape-v1.cpp.o
[ 96%] Building CXX object CMakeFiles/hyprmagnifier.dir/protocols/fractional-scale-v1.cpp.o
[ 96%] Building CXX object CMakeFiles/hyprmagnifier.dir/protocols/tablet-v2.cpp.o
[100%] Linking CXX executable hyprmagnifier
/nix/store/ddk8rvjihg4vhh1k6x9rc65y1zb1kx34-binutils-2.46/bin/ld.bfd: /nix/store/slm95dqk21pzh87qwx4wsbdvxwc6pafh-hyprutils-0.14.0/lib/libhyprutils.so: undefined reference to `std::__cow_string::__cow_string(char const*)@GLIBCXX_3.4.35&#x27;
/nix/store/ddk8rvjihg4vhh1k6x9rc65y1zb1kx34-binutils-2.46/bin/ld.bfd: /nix/store/slm95dqk21pzh87qwx4wsbdvxwc6pafh-hyprutils-0.14.0/lib/libhyprutils.so: undefined reference to `std::__cow_string::~__cow_string()@GLIBCXX_3.4.35&#x27;
collect2: error: ld returned 1 exit status
make[2]: *** [CMakeFiles/hyprmagnifier.dir/build.make:399: hyprmagnifier] Error 1
make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/hyprmagnifier.dir/all] Error 2
make: *** [Makefile:156: all] Error 2</pre>
