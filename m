From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aquamarine: 0.11.0 -> 0.12.0
Date: Sat, 30 May 2026 10:56:36 +0000
Message-ID: <525910.c4582592104@nixpkgs.nixlore.dev>
In-Reply-To: <525910@nixpkgs.nixlore.dev>
References: <525910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525910#issuecomment-4582592104
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 525910`
Commit: `d75b1d024232c98f1092a13d6e2833146ff2b38a`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- hyprlandPlugins.hypr-dynamic-cursors
- hyprlandPlugins.hyprgrass
- hyprlandPlugins.hyprsplit
- hyprlandPlugins.imgborders

  :white_check_mark: 22 packages built:

- aquamarine
- grimblast
- hdrop
- hyprland
- hyprlandPlugins.borders-plus-plus
- hyprlandPlugins.csgo-vulkan-fix
- hyprlandPlugins.hy3
- hyprlandPlugins.hypr-darkwindow
- hyprlandPlugins.hyprbars
- hyprlandPlugins.hyprfocus
- hyprlandPlugins.hyprspace
- hyprlauncher
- hyprpanel
- hyprpaper
- hyprpwcenter
- hyprshade
- hyprshell
- hyprshot
- hyprshutdown
- hyprtoolkit
- nwg-panel
- xdg-desktop-portal-hyprland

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
In file included from /nix/store/463am7205p0dqmjf7v2rz0y9plw3vis4-hyprland-0.55.2-dev/include/hyprland/src/render/pass/Pass.hpp:4,
                 from /nix/store/463am7205p0dqmjf7v2rz0y9plw3vis4-hyprland-0.55.2-dev/include/hyprland/src/render/OpenGL.hpp:26,
                 from src/cursor.cpp:16:
/nix/store/463am7205p0dqmjf7v2rz0y9plw3vis4-hyprland-0.55.2-dev/include/hyprland/src/render/pass/PassElement.hpp:31:33: note:     &#x27;virtual ePassElementType IPassElement::type()&#x27;
   31 |     virtual ePassElementType    type()                = 0;
      |                                 ^~~~
make: *** [Makefile:26: out/cursor.o] Error 1</pre>

hyprlandPlugins.hyprsplit
<pre>      |                                 ^~~~~~~~~~~~~~
../src/main.cpp:506:32: warning: &#x27;bool HyprlandAPI::addConfigValue(void*, const std::string&amp;, const Hyprlang::CConfigValue&amp;)&#x27; is deprecated [-Wdeprecated-declarations]
  506 |     HyprlandAPI::addConfigValue(PHANDLE, &quot;plugin:hyprsplit:persistent_workspaces&quot;, Hyprlang::INT{0});
      |     ~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/463am7205p0dqmjf7v2rz0y9plw3vis4-hyprland-0.55.2-dev/include/hyprland/src/plugins/PluginAPI.hpp:140:33: note: declared here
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
/nix/store/463am7205p0dqmjf7v2rz0y9plw3vis4-hyprland-0.55.2-dev/include/hyprland/src/Compositor.hpp:19:8: note: forward declaration of &#x27;struct SWorkspaceRule&#x27;
   19 | struct SWorkspaceRule;
      |        ^~~~~~~~~~~~~~
ninja: build stopped: subcommand failed.</pre>

hyprlandPlugins.imgborders
<pre>                 from /nix/store/463am7205p0dqmjf7v2rz0y9plw3vis4-hyprland-0.55.2-dev/include/hyprland/src/plugins/PluginAPI.hpp:23:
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
/nix/store/463am7205p0dqmjf7v2rz0y9plw3vis4-hyprland-0.55.2-dev/include/hyprland/src/render/pass/PassElement.hpp:31:33: note:     &#x27;virtual ePassElementType IPassElement::type()&#x27;
   31 |     virtual ePassElementType    type()                = 0;
      |                                 ^~~~
make[2]: *** [CMakeFiles/imgborders.dir/build.make:93: CMakeFiles/imgborders.dir/ImgBorderPassElement.cpp.o] Error 1
make[2]: *** [CMakeFiles/imgborders.dir/build.make:79: CMakeFiles/imgborders.dir/ImgBorder.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/imgborders.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>
