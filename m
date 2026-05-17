From: "Qusic" <Qusic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dmenu: set strictDeps, structuredAttrs
Date: Sun, 17 May 2026 08:11:30 +0000
Message-ID: <520763.r4305039528@nixpkgs.nixlore.dev>
In-Reply-To: <520763@nixpkgs.nixlore.dev>
References: <520763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520763#pullrequestreview-4305039528
X-GitHub-Login: Qusic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

failures seem unrelated. approving

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 520763`
Commit: `98da8ea60cec064c0a714ead6e3bd6f5e3f9036f`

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

  :white_check_mark: 41 packages built:

- backintime
- connman_dmenu
- dmensamenu
- dmenu
- dmenu-bluetooth
- emojipick
- git-credential-manager
- grimblast
- hdrop
- hyprland
- hyprlandPlugins.borders-plus-plus
- hyprlandPlugins.csgo-vulkan-fix
- hyprlandPlugins.hyprbars
- hyprlandPlugins.hyprfocus
- hyprpanel
- hyprshade
- hyprshell
- hyprshot
- j4-dmenu-desktop
- keepmenu
- nwg-panel
- pass
- pass-wayland
- passExtensions.pass-audit
- passExtensions.pass-import
- passff-host
- python313Packages.bundlewrap-pass
- python313Packages.dmenu-python
- python313Packages.keyring-pass
- python314Packages.bundlewrap-pass
- python314Packages.dmenu-python
- python314Packages.keyring-pass
- qtpass
- rofi-pass
- rofi-pass-wayland
- tessen
- tmuxPlugins.pass
- uwsm
- wofi-pass
- xdg-desktop-portal-hyprland
- ytfzf

---

Error logs: `x86_64-linux`

hyprlandPlugins.hy3
<pre>      |                                                                         Config::CCssGapData
In file included from /nix/store/v3dl37am9rmjlsc3rha5pi7jwvfpk2va-hyprland-0.55.1-dev/include/hyprland/src/desktop/view/Window.hpp:8,
                 from /nix/store/v3dl37am9rmjlsc3rha5pi7jwvfpk2va-hyprland-0.55.1-dev/include/hyprland/src/Compositor.hpp:11,
                 from /nix/var/nix/builds/nix-49462-2772641791/source/src/Hy3Node.cpp:6:
/nix/store/v3dl37am9rmjlsc3rha5pi7jwvfpk2va-hyprland-0.55.1-dev/include/hyprland/src/config/shared/complex/ComplexDataTypes.hpp:80:11: note: &#x27;Config::CCssGapData&#x27; declared here
   80 |     class CCssGapData : public IComplexConfigValue {
      |           ^~~~~~~~~~~
/nix/var/nix/builds/nix-49462-2772641791/source/src/Hy3Node.cpp:327:84: error: template argument 2 is invalid
  327 |         static const auto p_gaps_in = ConfigValue&lt;Hyprlang::CUSTOMTYPE, CCssGapData&gt;(&quot;general:gaps_in&quot;);
      |                                                                                    ^
/nix/var/nix/builds/nix-49462-2772641791/source/src/Hy3Node.cpp:351:31: error: &#x27;g_pConfigManager&#x27; was not declared in this scope; did you mean &#x27;g_pInputManager&#x27;?
  351 |         auto workspace_rule = g_pConfigManager-&gt;getWorkspaceRuleFor(this-&gt;layout()-&gt;workspace());
      |                               ^~~~~~~~~~~~~~~~
      |                               g_pInputManager
make[2]: *** [CMakeFiles/hy3.dir/build.make:93: CMakeFiles/hy3.dir/src/dispatchers.cpp.o] Error 1
make[2]: *** [CMakeFiles/hy3.dir/build.make:135: CMakeFiles/hy3.dir/src/TabGroup.cpp.o] Error 1
make[2]: *** [CMakeFiles/hy3.dir/build.make:121: CMakeFiles/hy3.dir/src/Hy3Node.cpp.o] Error 1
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
In file included from /nix/store/v3dl37am9rmjlsc3rha5pi7jwvfpk2va-hyprland-0.55.1-dev/include/hyprland/src/render/Renderer.hpp:10,
                 from src/State.h:31:
/nix/store/v3dl37am9rmjlsc3rha5pi7jwvfpk2va-hyprland-0.55.1-dev/include/hyprland/src/render/OpenGL.hpp:358:32: note: &#x27;Render::GL::g_pHyprOpenGL&#x27; declared here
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
In file included from /nix/store/v3dl37am9rmjlsc3rha5pi7jwvfpk2va-hyprland-0.55.1-dev/include/hyprland/src/render/pass/Pass.hpp:4,
                 from /nix/store/v3dl37am9rmjlsc3rha5pi7jwvfpk2va-hyprland-0.55.1-dev/include/hyprland/src/render/OpenGL.hpp:26,
                 from src/cursor.cpp:16:
/nix/store/v3dl37am9rmjlsc3rha5pi7jwvfpk2va-hyprland-0.55.1-dev/include/hyprland/src/render/pass/PassElement.hpp:31:33: note:     &#x27;virtual ePassElementType IPassElement::type()&#x27;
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
/nix/store/v3dl37am9rmjlsc3rha5pi7jwvfpk2va-hyprland-0.55.1-dev/include/hyprland/src/plugins/PluginAPI.hpp:140:33: note: declared here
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
/nix/store/v3dl37am9rmjlsc3rha5pi7jwvfpk2va-hyprland-0.55.1-dev/include/hyprland/src/Compositor.hpp:19:8: note: forward declaration of &#x27;struct SWorkspaceRule&#x27;
   19 | struct SWorkspaceRule;
      |        ^~~~~~~~~~~~~~
ninja: build stopped: subcommand failed.</pre>

hyprlandPlugins.imgborders
<pre>/nix/store/0k7clapa02whrg0kagh2yl61vywcfqdz-hyprutils-0.13.1-dev/include/hyprutils/memory/UniquePtr.hpp: In instantiation of &#x27;Hyprutils::Memory::CUniquePointer&lt;T&gt; Hyprutils::Memory::makeUnique(Args&amp;&amp; ...) [with U = CImgBorderPassElement; Args = {CImgBorderPassElement::SData&amp;}]&#x27;:
/nix/var/nix/builds/nix-49462-2772641798/source/ImgBorder.cpp:56:70:   required from here
   56 |   g_pHyprRenderer-&gt;m_renderPass.add(makeUnique&lt;CImgBorderPassElement&gt;(data));
      |                                     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~
/nix/store/0k7clapa02whrg0kagh2yl61vywcfqdz-hyprutils-0.13.1-dev/include/hyprutils/memory/UniquePtr.hpp:137:38: error: invalid new-expression of abstract class type &#x27;CImgBorderPassElement&#x27;
  137 |             return CUniquePointer&lt;U&gt;(new U(std::forward&lt;Args&gt;(args)...));
      |                                      ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
In file included from /nix/var/nix/builds/nix-49462-2772641798/source/ImgBorder.cpp:2:
/nix/var/nix/builds/nix-49462-2772641798/source/ImgBorderPassElement.hpp:11:7: note:   because the following virtual functions are pure within &#x27;CImgBorderPassElement&#x27;:
   11 | class CImgBorderPassElement : public IPassElement {
      |       ^~~~~~~~~~~~~~~~~~~~~
In file included from /nix/var/nix/builds/nix-49462-2772641798/source/ImgBorderPassElement.hpp:4:
/nix/store/v3dl37am9rmjlsc3rha5pi7jwvfpk2va-hyprland-0.55.1-dev/include/hyprland/src/render/pass/PassElement.hpp:31:33: note:     &#x27;virtual ePassElementType IPassElement::type()&#x27;
   31 |     virtual ePassElementType    type()                = 0;
      |                                 ^~~~
make[2]: *** [CMakeFiles/imgborders.dir/build.make:93: CMakeFiles/imgborders.dir/ImgBorderPassElement.cpp.o] Error 1
make[2]: *** [CMakeFiles/imgborders.dir/build.make:135: CMakeFiles/imgborders.dir/main.cpp.o] Error 1
make[2]: *** [CMakeFiles/imgborders.dir/build.make:79: CMakeFiles/imgborders.dir/ImgBorder.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/imgborders.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

Reviewed-by: Qusic <Qusic@users.noreply.github.com>
