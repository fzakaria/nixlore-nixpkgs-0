From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprland: 0.55.0 -> 0.55.1
Date: Thu, 14 May 2026 10:02:03 +0000
Message-ID: <520059.c4449676281@nixpkgs.nixlore.dev>
In-Reply-To: <520059@nixpkgs.nixlore.dev>
References: <520059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520059#issuecomment-4449676281
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 520059`
Commit: `8a62462a67c9c30b311da868e0c66935a8a1ed09`

---
### `x86_64-linux`

  :x: 7 packages failed to build:

- hyprlandPlugins.hy3
- hyprlandPlugins.hypr-darkwindow
- hyprlandPlugins.hypr-dynamic-cursors
- hyprlandPlugins.hyprgrass
- hyprlandPlugins.hyprspace
- hyprlandPlugins.hyprsplit
- hyprlandPlugins.imgborders

  :white_check_mark: 17 packages built:

- grimblast
- hdrop
- hyprland
- hyprland.dev
- hyprland.man
- hyprlandPlugins.borders-plus-plus
- hyprlandPlugins.csgo-vulkan-fix
- hyprlandPlugins.hyprbars
- hyprlandPlugins.hyprfocus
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

hyprlandPlugins.hy3
<pre>      |                                                                            ^
      |                                                                            |
      |                                                                            &lt;brace-enclosed initializer list&gt;
/build/source/src/TabGroup.cpp: In lambda function:
/build/source/src/TabGroup.cpp:848:17: error: could not convert &#x27;{&lt;expression error&gt;, &lt;expression error&gt;}&#x27; from &#x27;&lt;brace-enclosed initializer list&gt;&#x27; to &#x27;Hyprutils::Math::Vector2D&#x27;
  848 |                 };
      |                 ^
      |                 |
      |                 &lt;brace-enclosed initializer list&gt;
/build/source/src/TabGroup.cpp:849:104: error: could not convert &#x27;{&lt;expression error&gt;, scaledBox.Hyprutils::Math::CBox::&lt;anonymous&gt;.Hyprutils::Math::CBox::&lt;unnamed union&gt;::h}&#x27; from &#x27;&lt;brace-enclosed initializer list&gt;&#x27; to &#x27;Hyprutils::Math::Vector2D&#x27;
  849 |                 Vector2D entry_size = {((entry.width-&gt;value() * box.w) - *padding) * scale, scaledBox.h};
      |                                                                                                        ^
      |                                                                                                        |
      |                                                                                                        &lt;brace-enclosed initializer list&gt;
make[2]: *** [CMakeFiles/hy3.dir/build.make:93: CMakeFiles/hy3.dir/src/dispatchers.cpp.o] Error 1
make[2]: *** [CMakeFiles/hy3.dir/build.make:121: CMakeFiles/hy3.dir/src/Hy3Node.cpp.o] Error 1
make[2]: *** [CMakeFiles/hy3.dir/build.make:135: CMakeFiles/hy3.dir/src/TabGroup.cpp.o] Error 1
make[2]: *** [CMakeFiles/hy3.dir/build.make:107: CMakeFiles/hy3.dir/src/Hy3Layout.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/hy3.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

hyprlandPlugins.hypr-darkwindow
<pre>      |                      ^~~~~~~~
src/CustomShader.cpp: In member function &#x27;void CompiledShaders::TestCompilation(const Uniforms&amp;)&#x27;:
src/CustomShader.cpp:179:22: error: &#x27;class Render::IHyprRenderer&#x27; has no member named &#x27;makeEGLCurrent&#x27;
  179 |     g_pHyprRenderer-&gt;makeEGLCurrent();
      |                      ^~~~~~~~~~~~~~
src/CustomShader.cpp: In lambda function:
src/CustomShader.cpp:180:63: error: &#x27;class Render::IHyprRenderer&#x27; has no member named &#x27;unsetEGL&#x27;
  180 |     Hyprutils::Utils::CScopeGuard _egl([&amp;] { g_pHyprRenderer-&gt;unsetEGL(); });
      |                                                               ^~~~~~~~
src/CustomShader.cpp: In member function &#x27;void CompiledShaders::TestCompilation(const Uniforms&amp;)&#x27;:
src/CustomShader.cpp:182:36: error: &#x27;g_pHyprOpenGL&#x27; was not declared in this scope; did you mean &#x27;Render::GL::g_pHyprOpenGL&#x27;?
  182 |     if (!testShader-&gt;createProgram(g_pHyprOpenGL-&gt;m_shaders-&gt;TEXVERTSRC, testFrag, true, true)) {
      |                                    ^~~~~~~~~~~~~
      |                                    Render::GL::g_pHyprOpenGL
In file included from /nix/store/z783q2kl2ifzxxjwlrk4705sqrqp73cb-hyprland-0.55.1-dev/include/hyprland/src/render/Renderer.hpp:10,
                 from src/State.h:31:
/nix/store/z783q2kl2ifzxxjwlrk4705sqrqp73cb-hyprland-0.55.1-dev/include/hyprland/src/render/OpenGL.hpp:358:32: note: &#x27;Render::GL::g_pHyprOpenGL&#x27; declared here
  358 |     inline UP&lt;CHyprOpenGLImpl&gt; g_pHyprOpenGL;
      |                                ^~~~~~~~~~~~~
make: *** [Makefile:25: out/obj/CustomShader.o] Error 1</pre>

hyprlandPlugins.hypr-dynamic-cursors
<pre>      |       ^~~~~~~~~~~~~~~
In file included from /nix/store/0k7clapa02whrg0kagh2yl61vywcfqdz-hyprutils-0.13.1-dev/include/hyprutils/memory/WeakPtr.hpp:4:
/nix/store/0k7clapa02whrg0kagh2yl61vywcfqdz-hyprutils-0.13.1-dev/include/hyprutils/memory/UniquePtr.hpp: In instantiation of &#x27;Hyprutils::Memory::CUniquePointer&lt;T&gt; Hyprutils::Memory::makeUnique(Args&amp;&amp; ...) [with U = CCursorPassElement; Args = {CCursorPassElement::SRenderData&amp;}]&#x27;:
src/cursor.cpp:148:69:   required from here
  148 |     g_pHyprRenderer-&gt;m_renderPass.add(makeUnique&lt;CCursorPassElement&gt;(data));
      |                                       ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~
/nix/store/0k7clapa02whrg0kagh2yl61vywcfqdz-hyprutils-0.13.1-dev/include/hyprutils/memory/UniquePtr.hpp:137:38: error: invalid new-expression of abstract class type &#x27;CCursorPassElement&#x27;
  137 |             return CUniquePointer&lt;U&gt;(new U(std::forward&lt;Args&gt;(args)...));
      |                                      ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
In file included from src/cursor.cpp:31:
src/render/CursorPassElement.hpp:10:7: note:   because the following virtual functions are pure within &#x27;CCursorPassElement&#x27;:
   10 | class CCursorPassElement : public IPassElement {
      |       ^~~~~~~~~~~~~~~~~~
In file included from /nix/store/z783q2kl2ifzxxjwlrk4705sqrqp73cb-hyprland-0.55.1-dev/include/hyprland/src/render/pass/Pass.hpp:4,
                 from /nix/store/z783q2kl2ifzxxjwlrk4705sqrqp73cb-hyprland-0.55.1-dev/include/hyprland/src/render/OpenGL.hpp:26,
                 from src/cursor.cpp:16:
/nix/store/z783q2kl2ifzxxjwlrk4705sqrqp73cb-hyprland-0.55.1-dev/include/hyprland/src/render/pass/PassElement.hpp:31:33: note:     &#x27;virtual ePassElementType IPassElement::type()&#x27;
   31 |     virtual ePassElementType    type()                = 0;
      |                                 ^~~~
make: *** [Makefile:26: out/cursor.o] Error 1</pre>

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
<pre>      |                                 ^~~~~~~~~~~~~~
../src/main.cpp:506:32: warning: &#x27;bool HyprlandAPI::addConfigValue(void*, const std::string&amp;, const Hyprlang::CConfigValue&amp;)&#x27; is deprecated [-Wdeprecated-declarations]
  506 |     HyprlandAPI::addConfigValue(PHANDLE, &quot;plugin:hyprsplit:persistent_workspaces&quot;, Hyprlang::INT{0});
      |     ~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/z783q2kl2ifzxxjwlrk4705sqrqp73cb-hyprland-0.55.1-dev/include/hyprland/src/plugins/PluginAPI.hpp:140:33: note: declared here
  140 |     APICALL [[deprecated]] bool addConfigValue(HANDLE handle, const std::string&amp; name, const Hyprlang::CConfigValue&amp; value);
      |                                 ^~~~~~~~~~~~~~
../src/main.cpp: In function &#x27;void pluginExit()&#x27;:
../src/main.cpp:539:23: error: &#x27;g_pConfigManager&#x27; was not declared in this scope; did you mean &#x27;g_pInputManager&#x27;?
  539 |         std::erase_if(g_pConfigManager-&gt;m_workspaceRules, [](SWorkspaceRule const&amp; rule) { return rule.layoutopts.contains(&quot;hyprsplit&quot;); });
      |                       ^~~~~~~~~~~~~~~~
      |                       g_pInputManager
../src/main.cpp: In lambda function:
../src/main.cpp:539:99: error: invalid use of incomplete type &#x27;const struct SWorkspaceRule&#x27;
  539 |         std::erase_if(g_pConfigManager-&gt;m_workspaceRules, [](SWorkspaceRule const&amp; rule) { return rule.layoutopts.contains(&quot;hyprsplit&quot;); });
      |                                                                                                   ^~~~
/nix/store/z783q2kl2ifzxxjwlrk4705sqrqp73cb-hyprland-0.55.1-dev/include/hyprland/src/Compositor.hpp:19:8: note: forward declaration of &#x27;struct SWorkspaceRule&#x27;
   19 | struct SWorkspaceRule;
      |        ^~~~~~~~~~~~~~
ninja: build stopped: subcommand failed.</pre>

hyprlandPlugins.imgborders
<pre>                 from /nix/store/z783q2kl2ifzxxjwlrk4705sqrqp73cb-hyprland-0.55.1-dev/include/hyprland/src/helpers/Color.hpp:5,
                 from /nix/store/z783q2kl2ifzxxjwlrk4705sqrqp73cb-hyprland-0.55.1-dev/include/hyprland/src/plugins/PluginAPI.hpp:23:
/nix/store/0k7clapa02whrg0kagh2yl61vywcfqdz-hyprutils-0.13.1-dev/include/hyprutils/memory/UniquePtr.hpp: In instantiation of &#x27;Hyprutils::Memory::CUniquePointer&lt;T&gt; Hyprutils::Memory::makeUnique(Args&amp;&amp; ...) [with U = CImgBorderPassElement; Args = {CImgBorderPassElement::SData&amp;}]&#x27;:
/build/source/ImgBorder.cpp:56:70:   required from here
   56 |   g_pHyprRenderer-&gt;m_renderPass.add(makeUnique&lt;CImgBorderPassElement&gt;(data));
      |                                     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~
/nix/store/0k7clapa02whrg0kagh2yl61vywcfqdz-hyprutils-0.13.1-dev/include/hyprutils/memory/UniquePtr.hpp:137:38: error: invalid new-expression of abstract class type &#x27;CImgBorderPassElement&#x27;
  137 |             return CUniquePointer&lt;U&gt;(new U(std::forward&lt;Args&gt;(args)...));
      |                                      ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
In file included from /build/source/ImgBorder.cpp:2:
/build/source/ImgBorderPassElement.hpp:11:7: note:   because the following virtual functions are pure within &#x27;CImgBorderPassElement&#x27;:
   11 | class CImgBorderPassElement : public IPassElement {
      |       ^~~~~~~~~~~~~~~~~~~~~
In file included from /build/source/ImgBorderPassElement.hpp:4:
/nix/store/z783q2kl2ifzxxjwlrk4705sqrqp73cb-hyprland-0.55.1-dev/include/hyprland/src/render/pass/PassElement.hpp:31:33: note:     &#x27;virtual ePassElementType IPassElement::type()&#x27;
   31 |     virtual ePassElementType    type()                = 0;
      |                                 ^~~~
make[2]: *** [CMakeFiles/imgborders.dir/build.make:79: CMakeFiles/imgborders.dir/ImgBorder.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/imgborders.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>
