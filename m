From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprland: 0.57.1 -> 0.57.2
Date: Mon, 09 Nov 2026 12:54:44 +0000
Message-ID: <585430.c6740563892@nixpkgs.nixlore.dev>
In-Reply-To: <585430@nixpkgs.nixlore.dev>
References: <585430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585430#issuecomment-6740563892
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 585430`
Commit: `30e38c0fc660e5164be7cfcd6b36442ca3758d7b`

---
### `x86_64-linux`

  ❌ 6 packages failed to build:

- hyprlandPlugins.hypr-dynamic-cursors
- hyprlandPlugins.hyprtasking
- hyprlandPlugins.imgborders
- hyprlandPlugins.hyprspace
- hyprlandPlugins.hyprsplit
- hyprlandPlugins.hyprgrass

  ✅ 15 packages built:

- hyprland
- grimblast
- hyprmoncfg
- hyprshade
- hyprlandPlugins.borders-plus-plus
- hyprshell
- hyprlandPlugins.csgo-vulkan-fix
- hyprlandPlugins.hypr-darkwindow
- hyprlandPlugins.hyprbars
- hyprlandPlugins.hy3
- hdrop
- hyprlandPlugins.hyprfocus
- hyprshot
- nwg-panel
- caelestia-shell

---

Error logs: `x86_64-linux`

hyprlandPlugins.hypr-dynamic-cursors
<pre>      |                                       ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~
/nix/store/1lwpi188v97dxrx4sk40kr465b1pdz7p-hyprutils-0.14.3-dev/include/hyprutils/memory/UniquePtr.hpp:166:34: error: invalid new-expression of abstract class type &#x27;CCursorPassElement&#x27;
  166 |         return CUniquePointer&lt;U&gt;(new U(std::forward&lt;Args&gt;(args)...));
      |                                  ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
In file included from src/cursor.cpp:31:
src/render/CursorPassElement.hpp:7:7: note: because the following virtual functions are pure within &#x27;CCursorPassElement&#x27;:
    7 | class CCursorPassElement : public IPassElement {
      |       ^~~~~~~~~~~~~~~~~~
In file included from /nix/store/mx3ivkzr856q9z8gc57mniz9gpjzl6xy-hyprland-0.57.2-dev/include/hyprland/src/render/pass/Pass.hpp:4,
                 from /nix/store/mx3ivkzr856q9z8gc57mniz9gpjzl6xy-hyprland-0.57.2-dev/include/hyprland/src/render/OpenGL.hpp:27,
                 from src/cursor.cpp:7:
  • &#x27;virtual bool IPassElement::needsLiveBlur(Render::CRenderContext&amp;)&#x27;
    /nix/store/mx3ivkzr856q9z8gc57mniz9gpjzl6xy-hyprland-0.57.2-dev/include/hyprland/src/render/pass/PassElement.hpp:34:33:
       34 |     virtual bool                needsLiveBlur(Render::CRenderContext&amp; ctx)       = 0;
          |                                 ^~~~~~~~~~~~~
  • &#x27;virtual bool IPassElement::needsPrecomputeBlur(Render::CRenderContext&amp;)&#x27;
    /nix/store/mx3ivkzr856q9z8gc57mniz9gpjzl6xy-hyprland-0.57.2-dev/include/hyprland/src/render/pass/PassElement.hpp:35:33:
       35 |     virtual bool                needsPrecomputeBlur(Render::CRenderContext&amp; ctx) = 0;
          |                                 ^~~~~~~~~~~~~~~~~~~
make: *** [Makefile:26: out/cursor.o] Error 1</pre>

hyprlandPlugins.hyprtasking
<pre>      |                                         ^~~~
../src/overview.cpp: In member function &#x27;void HTView::move(std::string, bool)&#x27;:
../src/overview.cpp:203:11: error: &#x27;WORKSPACEID&#x27; does not name a type
  203 |     const WORKSPACEID source_ws_id =
      |           ^~~~~~~~~~~
../src/overview.cpp:210:36: error: &#x27;class HTLayoutBase&#x27; has no member named &#x27;overview_layout&#x27;; did you mean &#x27;build_overview_layout&#x27;?
  210 |     const auto ws_layout = layout-&gt;overview_layout[source_ws_id];
      |                                    ^~~~~~~~~~~~~~~
      |                                    build_overview_layout
../src/overview.cpp:210:52: error: &#x27;source_ws_id&#x27; was not declared in this scope
  210 |     const auto ws_layout = layout-&gt;overview_layout[source_ws_id];
      |                                                    ^~~~~~~~~~~~
../src/overview.cpp:211:11: error: &#x27;WORKSPACEID&#x27; does not name a type
  211 |     const WORKSPACEID id = layout-&gt;get_ws_id_in_direction(ws_layout.x, ws_layout.y, arg);
      |           ^~~~~~~~~~~
../src/overview.cpp:213:13: error: &#x27;id&#x27; was not declared in this scope; did you mean &#x27;hide&#x27;?
  213 |     move_id(id, move_window);
      |             ^~
      |             hide
ninja: build stopped: subcommand failed.</pre>

hyprlandPlugins.imgborders
<pre>  • &#x27;virtual bool IPassElement::needsLiveBlur(Render::CRenderContext&amp;)&#x27;
    /nix/store/mx3ivkzr856q9z8gc57mniz9gpjzl6xy-hyprland-0.57.2-dev/include/hyprland/src/render/pass/PassElement.hpp:34:33:
       34 |     virtual bool                needsLiveBlur(Render::CRenderContext&amp; ctx)       = 0;
          |                                 ^~~~~~~~~~~~~
  • &#x27;virtual bool IPassElement::needsPrecomputeBlur(Render::CRenderContext&amp;)&#x27;
    /nix/store/mx3ivkzr856q9z8gc57mniz9gpjzl6xy-hyprland-0.57.2-dev/include/hyprland/src/render/pass/PassElement.hpp:35:33:
       35 |     virtual bool                needsPrecomputeBlur(Render::CRenderContext&amp; ctx) = 0;
          |                                 ^~~~~~~~~~~~~~~~~~~
/build/source/ImgBorderPassElement.cpp: In member function &#x27;virtual std::vector&lt;Hyprutils::Memory::CUniquePointer&lt;IPassElement&gt; &gt; CImgBorderPassElement::draw()&#x27;:
/build/source/ImgBorderPassElement.cpp:16:40: error: &#x27;class Render::IHyprRenderer&#x27; has no member named &#x27;m_renderData&#x27;
   16 |   data.deco-&gt;drawPass(g_pHyprRenderer-&gt;m_renderData.pMonitor.lock(), data.a);
      |                                        ^~~~~~~~~~~~
/build/source/ImgBorderPassElement.cpp: In member function &#x27;virtual std::optional&lt;Hyprutils::Math::CBox&gt; CImgBorderPassElement::boundingBox()&#x27;:
/build/source/ImgBorderPassElement.cpp:36:25: error: &#x27;class Render::IHyprRenderer&#x27; has no member named &#x27;m_renderData&#x27;
   36 |       -g_pHyprRenderer-&gt;m_renderData.pMonitor-&gt;m_position);
      |                         ^~~~~~~~~~~~
make[2]: *** [CMakeFiles/imgborders.dir/build.make:79: CMakeFiles/imgborders.dir/ImgBorder.cpp.o] Error 1
make[2]: *** [CMakeFiles/imgborders.dir/build.make:93: CMakeFiles/imgborders.dir/ImgBorderPassElement.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/imgborders.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

hyprlandPlugins.hyprspace
<pre>In file included from src/Layout.cpp:2:
src/Globals.hpp:15:10: fatal error: hyprland/src/managers/animation/AnimationManager.hpp: No such file or directory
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
src/main.cpp:8:10: fatal error: hyprland/src/desktop/view/Window.hpp: No such file or directory
    8 | #include &lt;hyprland/src/desktop/view/Window.hpp&gt;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make: *** [Makefile:9: all] Error 1</pre>

hyprlandPlugins.hyprsplit
<pre>  User defined options
    auto_features: enabled
    bindir       : /nix/store/z96czqwkvg9d3zh8jj1i2ynx8c6b91an-hyprsplit-0.54.3-unstable-2026-06-11/bin
    buildtype    : plain
    includedir   : /nix/store/z96czqwkvg9d3zh8jj1i2ynx8c6b91an-hyprsplit-0.54.3-unstable-2026-06-11/include
    infodir      : /nix/store/z96czqwkvg9d3zh8jj1i2ynx8c6b91an-hyprsplit-0.54.3-unstable-2026-06-11/share/info
    libdir       : /nix/store/z96czqwkvg9d3zh8jj1i2ynx8c6b91an-hyprsplit-0.54.3-unstable-2026-06-11/lib
    libexecdir   : /nix/store/z96czqwkvg9d3zh8jj1i2ynx8c6b91an-hyprsplit-0.54.3-unstable-2026-06-11/libexec
    localedir    : /nix/store/z96czqwkvg9d3zh8jj1i2ynx8c6b91an-hyprsplit-0.54.3-unstable-2026-06-11/share/locale
    mandir       : /nix/store/z96czqwkvg9d3zh8jj1i2ynx8c6b91an-hyprsplit-0.54.3-unstable-2026-06-11/share/man
    prefix       : /nix/store/z96czqwkvg9d3zh8jj1i2ynx8c6b91an-hyprsplit-0.54.3-unstable-2026-06-11
    sbindir      : /nix/store/z96czqwkvg9d3zh8jj1i2ynx8c6b91an-hyprsplit-0.54.3-unstable-2026-06-11/sbin
    wrap_mode    : nodownload

Found ninja-1.13.2 at /nix/store/qkf85h13rwxf7yyjgqnlz4fipphwv0jy-ninja-1.13.2/bin/ninja
mesonConfigurePhase: enabled\ parallel\ building
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: -j32
ninja: error: &#x27;build/meson-private/sanity_check_for_cpp.cpp&#x27;, needed by &#x27;libhyprsplit.so.p/meson-generated_.._build_meson-private_sanity_check_for_cpp.cpp.o&#x27;, missing and no known rule to make it</pre>

hyprlandPlugins.hyprgrass
<pre>            |              ^~~~~~~~~~~~~
      • candidate expects 4 arguments, 3 provided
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
[12/15] Compiling C++ object src/gestures/test/test-gestures.p/test.cpp.o
../src/gestures/test/test.cpp: In function &#x27;void ProcessEvent(CMockGestureManager&amp;, const wf::touch::gesture_event_t&amp;)&#x27;:
../src/gestures/test/test.cpp:93:12: warning: enumeration value &#x27;EVENT_TYPE_TIMEOUT&#x27; not handled in switch [-Wswitch]
   93 |     switch (ev.type) {
      |            ^
ninja: build stopped: subcommand failed.</pre>
