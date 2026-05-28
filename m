From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dmenu: set strictDeps, structuredAttrs
Date: Thu, 28 May 2026 17:27:47 +0000
Message-ID: <520763.c4566616736@nixpkgs.nixlore.dev>
In-Reply-To: <520763@nixpkgs.nixlore.dev>
References: <520763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520763#issuecomment-4566616736
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 520763`
Commit: `889209d69ccbd22f24c4dc9f70502af549c7bded`

---
### `x86_64-linux`

  :x: 5 packages failed to build:

- hyprlandPlugins.hypr-dynamic-cursors
- hyprlandPlugins.hyprgrass
- hyprlandPlugins.hyprspace
- hyprlandPlugins.hyprsplit
- hyprlandPlugins.imgborders

  :white_check_mark: 43 packages built:

- backintime (backintime-qt)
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
- hyprlandPlugins.hy3
- hyprlandPlugins.hypr-darkwindow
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

hyprlandPlugins.hypr-dynamic-cursors
<pre>      |       ^~~~~~~~~~~~~~~
In file included from /nix/store/7ldsqpb3qhazribry5211c54bmmym8nb-hyprutils-0.13.1-dev/include/hyprutils/memory/WeakPtr.hpp:4:
/nix/store/7ldsqpb3qhazribry5211c54bmmym8nb-hyprutils-0.13.1-dev/include/hyprutils/memory/UniquePtr.hpp: In instantiation of &#x27;Hyprutils::Memory::CUniquePointer&lt;T&gt; Hyprutils::Memory::makeUnique(Args&amp;&amp; ...) [with U = CCursorPassElement; Args = {CCursorPassElement::SRenderData&amp;}]&#x27;:
src/cursor.cpp:148:69:   required from here
  148 |     g_pHyprRenderer-&gt;m_renderPass.add(makeUnique&lt;CCursorPassElement&gt;(data));
      |                                       ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~
/nix/store/7ldsqpb3qhazribry5211c54bmmym8nb-hyprutils-0.13.1-dev/include/hyprutils/memory/UniquePtr.hpp:137:38: error: invalid new-expression of abstract class type &#x27;CCursorPassElement&#x27;
  137 |             return CUniquePointer&lt;U&gt;(new U(std::forward&lt;Args&gt;(args)...));
      |                                      ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
In file included from src/cursor.cpp:31:
src/render/CursorPassElement.hpp:10:7: note:   because the following virtual functions are pure within &#x27;CCursorPassElement&#x27;:
   10 | class CCursorPassElement : public IPassElement {
      |       ^~~~~~~~~~~~~~~~~~
In file included from /nix/store/blhp27l0h1b9yqd2glsbm5nivg6x9y74-hyprland-0.55.2-dev/include/hyprland/src/render/pass/Pass.hpp:4,
                 from /nix/store/blhp27l0h1b9yqd2glsbm5nivg6x9y74-hyprland-0.55.2-dev/include/hyprland/src/render/OpenGL.hpp:26,
                 from src/cursor.cpp:16:
/nix/store/blhp27l0h1b9yqd2glsbm5nivg6x9y74-hyprland-0.55.2-dev/include/hyprland/src/render/pass/PassElement.hpp:31:33: note:     &#x27;virtual ePassElementType IPassElement::type()&#x27;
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
/nix/store/blhp27l0h1b9yqd2glsbm5nivg6x9y74-hyprland-0.55.2-dev/include/hyprland/src/plugins/PluginAPI.hpp:140:33: note: declared here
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
/nix/store/blhp27l0h1b9yqd2glsbm5nivg6x9y74-hyprland-0.55.2-dev/include/hyprland/src/Compositor.hpp:19:8: note: forward declaration of &#x27;struct SWorkspaceRule&#x27;
   19 | struct SWorkspaceRule;
      |        ^~~~~~~~~~~~~~
ninja: build stopped: subcommand failed.</pre>

hyprlandPlugins.imgborders
<pre>                 from /nix/store/blhp27l0h1b9yqd2glsbm5nivg6x9y74-hyprland-0.55.2-dev/include/hyprland/src/plugins/PluginAPI.hpp:23:
/nix/store/7ldsqpb3qhazribry5211c54bmmym8nb-hyprutils-0.13.1-dev/include/hyprutils/memory/UniquePtr.hpp: In instantiation of &#x27;Hyprutils::Memory::CUniquePointer&lt;T&gt; Hyprutils::Memory::makeUnique(Args&amp;&amp; ...) [with U = CImgBorderPassElement; Args = {CImgBorderPassElement::SData&amp;}]&#x27;:
/build/source/ImgBorder.cpp:56:70:   required from here
   56 |   g_pHyprRenderer-&gt;m_renderPass.add(makeUnique&lt;CImgBorderPassElement&gt;(data));
      |                                     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~
/nix/store/7ldsqpb3qhazribry5211c54bmmym8nb-hyprutils-0.13.1-dev/include/hyprutils/memory/UniquePtr.hpp:137:38: error: invalid new-expression of abstract class type &#x27;CImgBorderPassElement&#x27;
  137 |             return CUniquePointer&lt;U&gt;(new U(std::forward&lt;Args&gt;(args)...));
      |                                      ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
In file included from /build/source/ImgBorder.cpp:2:
/build/source/ImgBorderPassElement.hpp:11:7: note:   because the following virtual functions are pure within &#x27;CImgBorderPassElement&#x27;:
   11 | class CImgBorderPassElement : public IPassElement {
      |       ^~~~~~~~~~~~~~~~~~~~~
In file included from /build/source/ImgBorderPassElement.hpp:4:
/nix/store/blhp27l0h1b9yqd2glsbm5nivg6x9y74-hyprland-0.55.2-dev/include/hyprland/src/render/pass/PassElement.hpp:31:33: note:     &#x27;virtual ePassElementType IPassElement::type()&#x27;
   31 |     virtual ePassElementType    type()                = 0;
      |                                 ^~~~
make[2]: *** [CMakeFiles/imgborders.dir/build.make:135: CMakeFiles/imgborders.dir/main.cpp.o] Error 1
make[2]: *** [CMakeFiles/imgborders.dir/build.make:79: CMakeFiles/imgborders.dir/ImgBorder.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/imgborders.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>
