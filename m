From: "Rucadi" <Rucadi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imgui: 1.91.4 -> 1.92.3
Date: Sat, 20 Sep 2025 10:51:54 +0000
Message-ID: <444588.c3314893221@nixpkgs.nixlore.dev>
In-Reply-To: <444588@nixpkgs.nixlore.dev>
References: <444588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444588#issuecomment-3314893221
X-GitHub-Login: Rucadi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 444588`
Commit: `6f44f6ce0b9edcd85dffbb9c1c12ea747c537f7a`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- imnodes
- imnodes.dev
- implot
- imtui

  :white_check_mark: 10 packages built:

- _2ship2harkinian
- box2d
- cemu
- comaps
- dartsim
- imgui
- imgui.lib
- python312Packages.dartsim
- python313Packages.dartsim
- sony-headphones-client

---

Error logs: `x86_64-linux`

imnodes
<pre>

-- Build files have been written to: /build/source/build
cmake: enabled parallel building
cmake: enabled parallel installing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: -j16 SHELL=/nix/store/q7sqwn7i6w2b67adw0bmix29pxg85x3w-bash-5.3p3/bin/bash
[ 50%] Building CXX object CMakeFiles/imnodes.dir/imnodes.cpp.o
/build/source/imnodes.cpp: In function &#x27;void ImNodes::{anonymous}::ImDrawListGrowChannels(ImDrawList*, int)&#x27;:
/build/source/imnodes.cpp:353:22: error: &#x27;struct ImDrawCmd&#x27; has no member named &#x27;TextureId&#x27;
  353 |             draw_cmd.TextureId = draw_list-&gt;_TextureIdStack.back();
      |                      ^~~~~~~~~
/build/source/imnodes.cpp:353:45: error: &#x27;struct ImDrawList&#x27; has no member named &#x27;_TextureIdStack&#x27;; did you mean &#x27;_TextureStack&#x27;?
  353 |             draw_cmd.TextureId = draw_list-&gt;_TextureIdStack.back();
      |                                             ^~~~~~~~~~~~~~~
      |                                             _TextureStack
make[2]: *** [CMakeFiles/imnodes.dir/build.make:79: CMakeFiles/imnodes.dir/imnodes.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/imnodes.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

implot
<pre>  872 |         ImPlot::PlotImage(&quot;my image&quot;,ImGui::GetIO().Fonts-&gt;TexID, bmin, bmax, uv0, uv1, tint);
      |                                      ~~~~~~~~~~~~~~~~~~~~~~^~~~~
      |                                                            |
      |                                                            ImTextureRef
In file included from /build/source/implot_demo.cpp:30:
/build/source/implot.h:912:61: note:   initializing argument 2 of &#x27;void ImPlot::PlotImage(const char*, ImTextureID, const ImPlotPoint&amp;, const ImPlotPoint&amp;, const ImVec2&amp;, const ImVec2&amp;, const ImVec4&amp;, ImPlotImageFlags)&#x27;
  912 | IMPLOT_API void PlotImage(const char* label_id, ImTextureID user_texture_id, const ImPlotPoint&amp; bounds_min, const ImPlotPoint&amp; bounds_max, const ImVec2&amp; uv0=ImVec2(0,0), const ImVec2&amp; uv1=ImVec2(1,1), const ImVec4&amp; tint_col=ImVec4(1,1,1,1), ImPlotImageFlags flags=0);
      |                                                 ~~~~~~~~~~~~^~~~~~~~~~~~~~~
/build/source/implot.cpp: In function &#x27;void ImPlot::AddTextVertical(ImDrawList*, ImVec2, ImU32, const char*, const char*)&#x27;:
/build/source/implot.cpp:345:44: error: &#x27;struct ImFont&#x27; has no member named &#x27;FontSize&#x27;
  345 |     const float scale = g.FontSize / font-&gt;FontSize;
      |                                            ^~~~~~~~
/build/source/implot.cpp:362:43: error: &#x27;struct ImFont&#x27; has no member named &#x27;FindGlyph&#x27;
  362 |         const ImFontGlyph * glyph = font-&gt;FindGlyph((ImWchar)c);
      |                                           ^~~~~~~~~
make[2]: *** [CMakeFiles/implot.dir/build.make:107: CMakeFiles/implot.dir/implot_demo.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[2]: *** [CMakeFiles/implot.dir/build.make:79: CMakeFiles/implot.dir/implot.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/implot.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

imtui
<pre>  266 |     if (ImGui::GetIO().KeysDown[ImGui::GetIO().KeyMap[ImGuiKey_X]]) ImGui::GetIO().KeyCtrl = true;
      |                                                ^~~~~~
/build/source/src/imtui-impl-ncurses.cpp:267:24: error: &#x27;struct ImGuiIO&#x27; has no member named &#x27;KeysDown&#x27;
  267 |     if (ImGui::GetIO().KeysDown[ImGui::GetIO().KeyMap[ImGuiKey_Y]]) ImGui::GetIO().KeyCtrl = true;
      |                        ^~~~~~~~
/build/source/src/imtui-impl-ncurses.cpp:267:48: error: &#x27;struct ImGuiIO&#x27; has no member named &#x27;KeyMap&#x27;
  267 |     if (ImGui::GetIO().KeysDown[ImGui::GetIO().KeyMap[ImGuiKey_Y]]) ImGui::GetIO().KeyCtrl = true;
      |                                                ^~~~~~
/build/source/src/imtui-impl-ncurses.cpp:268:24: error: &#x27;struct ImGuiIO&#x27; has no member named &#x27;KeysDown&#x27;
  268 |     if (ImGui::GetIO().KeysDown[ImGui::GetIO().KeyMap[ImGuiKey_Z]]) ImGui::GetIO().KeyCtrl = true;
      |                        ^~~~~~~~
/build/source/src/imtui-impl-ncurses.cpp:268:48: error: &#x27;struct ImGuiIO&#x27; has no member named &#x27;KeyMap&#x27;
  268 |     if (ImGui::GetIO().KeysDown[ImGui::GetIO().KeyMap[ImGuiKey_Z]]) ImGui::GetIO().KeyCtrl = true;
      |                                                ^~~~~~
[3/10] Building CXX object third-party/CMakeFiles/imgui-for-imtui.dir/imgui/imgui/imgui_tables.cpp.o
[4/10] Building CXX object third-party/CMakeFiles/imgui-for-imtui.dir/imgui/imgui/imgui_demo.cpp.o
[5/10] Building CXX object third-party/CMakeFiles/imgui-for-imtui.dir/imgui/imgui/imgui_draw.cpp.o
[6/10] Building CXX object third-party/CMakeFiles/imgui-for-imtui.dir/imgui/imgui/imgui_widgets.cpp.o
[7/10] Building CXX object third-party/CMakeFiles/imgui-for-imtui.dir/imgui/imgui/imgui.cpp.o
ninja: build stopped: subcommand failed.</pre>
