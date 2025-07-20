From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprland: 0.50.0 -> 0.50.1
Date: Sun, 20 Jul 2025 10:45:01 +0000
Message-ID: <426871.c3094435021@nixpkgs.nixlore.dev>
In-Reply-To: <426871@nixpkgs.nixlore.dev>
References: <426871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426871#issuecomment-3094435021
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 426871`
Commit: `a2c9fcc76141825cc96b177fc3e7b8d1dd230dfd`

---
### `x86_64-linux`

  :x: 7 packages failed to build:

- hyprlandPlugins.borders-plus-plus
- hyprlandPlugins.hypr-dynamic-cursors
- hyprlandPlugins.hyprbars
- hyprlandPlugins.hyprexpo
- hyprlandPlugins.hyprspace
- hyprlandPlugins.hyprsplit
- hyprlandPlugins.hyprtrails

  :white_check_mark: 18 packages built:

- grimblast
- hdrop
- hyprland
- hyprland.dev
- hyprland.man
- hyprlandPlugins.csgo-vulkan-fix
- hyprlandPlugins.hy3
- hyprlandPlugins.hyprgrass
- hyprlandPlugins.hyprscrolling
- hyprlandPlugins.hyprwinwrap
- hyprlandPlugins.xtra-dispatchers
- hyprpanel
- hyprshade
- hyprshade.dist
- hyprshot
- nwg-panel
- nwg-panel.dist
- xdg-desktop-portal-hyprland

---

Error logs: `x86_64-linux`

hyprlandPlugins.borders-plus-plus
<pre>[ 20%] Building CXX object CMakeFiles/borders-plus-plus.dir/borderDeco.cpp.o
[ 40%] Building CXX object CMakeFiles/borders-plus-plus.dir/main.cpp.o
[ 60%] Building CXX object CMakeFiles/borders-plus-plus.dir/BorderppPassElement.cpp.o
[ 80%] Building CXX object CMakeFiles/borders-plus-plus.dir/CMakeFiles/3.31.7/CompilerIdCXX/CMakeCXXCompilerId.cpp.o
/build/borders-plus-plus/borderDeco.cpp: In member function 'virtual void CBordersPlusPlus::draw(PHLMONITOR, const float&)':
/build/borders-plus-plus/borderDeco.cpp:76:71: error: cannot convert 'Hyprutils::Memory::CSharedPointer<CBorderPPPassElement>' to 'UP<IPassElement>&&' {aka 'Hyprutils::Memory::CUniquePointer<IPassElement>&&'}
   76 |     g_pHyprRenderer->m_renderPass.add(makeShared<CBorderPPPassElement>(data));
      |                                       ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~
      |                                                                       |
      |                                                                       Hyprutils::Memory::CSharedPointer<CBorderPPPassElement>
In file included from /nix/store/h1y68zf9m85drw96z1nj3r0mlqvy4syb-hyprland-0.50.1-dev/include/hyprland/src/render/OpenGL.hpp:24,
                 from /nix/store/h1y68zf9m85drw96z1nj3r0mlqvy4syb-hyprland-0.50.1-dev/include/hyprland/src/render/Renderer.hpp:7,
                 from /build/borders-plus-plus/borderDeco.cpp:5:
/nix/store/h1y68zf9m85drw96z1nj3r0mlqvy4syb-hyprland-0.50.1-dev/include/hyprland/src/render/pass/Pass.hpp:14:36: note: initializing argument 1 of 'void CRenderPass::add(UP<IPassElement>&&)'
   14 |     void    add(UP<IPassElement>&& elem);
      |                 ~~~~~~~~~~~~~~~~~~~^~~~
make[2]: *** [CMakeFiles/borders-plus-plus.dir/build.make:93: CMakeFiles/borders-plus-plus.dir/borderDeco.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/borders-plus-plus.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

hyprlandPlugins.hypr-dynamic-cursors
<pre>      |                         ^~~~~~~~~
./src/render/renderer.cpp:117:35: error: 'struct SShader' has no member named 'posAttrib'
  117 |     glVertexAttribPointer(shader->posAttrib, 2, GL_FLOAT, GL_FALSE, 0, fullVerts);
      |                                   ^~~~~~~~~
./src/render/renderer.cpp:118:35: error: 'struct SShader' has no member named 'texAttrib'
  118 |     glVertexAttribPointer(shader->texAttrib, 2, GL_FLOAT, GL_FALSE, 0, fullVerts);
      |                                   ^~~~~~~~~
./src/render/renderer.cpp:120:39: error: 'struct SShader' has no member named 'posAttrib'
  120 |     glEnableVertexAttribArray(shader->posAttrib);
      |                                       ^~~~~~~~~
./src/render/renderer.cpp:121:39: error: 'struct SShader' has no member named 'texAttrib'
  121 |     glEnableVertexAttribArray(shader->texAttrib);
      |                                       ^~~~~~~~~
./src/render/renderer.cpp:140:40: error: 'struct SShader' has no member named 'posAttrib'
  140 |     glDisableVertexAttribArray(shader->posAttrib);
      |                                        ^~~~~~~~~
./src/render/renderer.cpp:141:40: error: 'struct SShader' has no member named 'texAttrib'
  141 |     glDisableVertexAttribArray(shader->texAttrib);
      |                                        ^~~~~~~~~
make: *** [Makefile:12: out/dynamic-cursors.so] Error 1</pre>

hyprlandPlugins.hyprbars
<pre>   14 |     void    add(UP<IPassElement>&& elem);
      |                 ~~~~~~~~~~~~~~~~~~~^~~~
/build/hyprbars/barDeco.cpp: In member function 'void CHyprBar::renderPass(PHLMONITOR, const float&)':
/build/hyprbars/barDeco.cpp:551:24: warning: narrowing conversion of '*(long int*)(*(long int* const*)PHEIGHT)' from 'long int' to 'int' [8;;https://gcc.gnu.org/onlinedocs/gcc-15.1.0/gcc/C_002b_002b-Dialect-Options.html#index-Wnarrowing-Wnarrowing8;;]
  551 |     m_seExtents = {{0, **PHEIGHT}, {}};
      |                        ^~~~~~~~~
/build/hyprbars/barDeco.cpp:614:51: warning: narrowing conversion of '(int)(double)BARBUF.Hyprutils::Math::Vector2D::x' from 'int' to 'double' [8;;https://gcc.gnu.org/onlinedocs/gcc-15.1.0/gcc/C_002b_002b-Dialect-Options.html#index-Wnarrowing-Wnarrowing8;;]
  614 |     CBox textBox = {titleBarBox.x, titleBarBox.y, (int)BARBUF.x, (int)BARBUF.y};
      |                                                   ^~~~~~~~~~~~~
/build/hyprbars/barDeco.cpp:614:66: warning: narrowing conversion of '(int)(double)BARBUF.Hyprutils::Math::Vector2D::y' from 'int' to 'double' [8;;https://gcc.gnu.org/onlinedocs/gcc-15.1.0/gcc/C_002b_002b-Dialect-Options.html#index-Wnarrowing-Wnarrowing8;;]
  614 |     CBox textBox = {titleBarBox.x, titleBarBox.y, (int)BARBUF.x, (int)BARBUF.y};
      |                                                                  ^~~~~~~~~~~~~
/build/hyprbars/barDeco.cpp: In member function 'void CHyprBar::damageOnButtonHover()':
/build/hyprbars/barDeco.cpp:724:70: warning: narrowing conversion of '*(long int*)(*(long int* const*)PHEIGHT)' from 'long int' to 'int' [8;;https://gcc.gnu.org/onlinedocs/gcc-15.1.0/gcc/C_002b_002b-Dialect-Options.html#index-Wnarrowing-Wnarrowing8;;]
  724 |         const auto BARBUF     = Vector2D{(int)assignedBoxGlobal().w, **PHEIGHT};
      |                                                                      ^~~~~~~~~
make[2]: *** [CMakeFiles/hyprbars.dir/build.make:93: CMakeFiles/hyprbars.dir/barDeco.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/hyprbars.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

hyprlandPlugins.hyprexpo
<pre>      |                                                                       Hyprutils::Memory::CSharedPointer<COverviewPassElement>
In file included from /nix/store/h1y68zf9m85drw96z1nj3r0mlqvy4syb-hyprland-0.50.1-dev/include/hyprland/src/render/OpenGL.hpp:24,
                 from /nix/store/h1y68zf9m85drw96z1nj3r0mlqvy4syb-hyprland-0.50.1-dev/include/hyprland/src/render/Renderer.hpp:7,
                 from /build/hyprexpo/overview.cpp:4:
/nix/store/h1y68zf9m85drw96z1nj3r0mlqvy4syb-hyprland-0.50.1-dev/include/hyprland/src/render/pass/Pass.hpp:14:36: note: initializing argument 1 of 'void CRenderPass::add(UP<IPassElement>&&)'
   14 |     void    add(UP<IPassElement>&& elem);
      |                 ~~~~~~~~~~~~~~~~~~~^~~~
/build/hyprexpo/main.cpp: In function 'PLUGIN_DESCRIPTION_INFO pluginInit(void*)':
/build/hyprexpo/main.cpp:215:31: warning: 'bool HyprlandAPI::addDispatcher(void*, const std::string&, std::function<void(std::__cxx11::basic_string<char>)>)' is deprecated [8;;https://gcc.gnu.org/onlinedocs/gcc-15.1.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
  215 |     HyprlandAPI::addDispatcher(PHANDLE, "hyprexpo:expo", onExpoDispatcher);
      |     ~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
In file included from /build/hyprexpo/globals.hpp:3,
                 from /build/hyprexpo/main.cpp:11:
/nix/store/h1y68zf9m85drw96z1nj3r0mlqvy4syb-hyprland-0.50.1-dev/include/hyprland/src/plugins/PluginAPI.hpp:249:33: note: declared here
  249 |     APICALL [[deprecated]] bool addDispatcher(HANDLE handle, const std::string& name, std::function<void(std::string)> handler);
      |                                 ^~~~~~~~~~~~~
make[2]: *** [CMakeFiles/hyprexpo.dir/build.make:121: CMakeFiles/hyprexpo.dir/overview.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/hyprexpo.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

hyprlandPlugins.hyprspace
<pre>  509 |     HyprlandAPI::addDispatcher(pHandle, "overview:toggle", ::dispatchToggleOverview);
      |     ~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
In file included from /nix/store/h1y68zf9m85drw96z1nj3r0mlqvy4syb-hyprland-0.50.1-dev/include/hyprland/src/plugins/PluginSystem.hpp:5,
                 from src/main.cpp:1:
/nix/store/h1y68zf9m85drw96z1nj3r0mlqvy4syb-hyprland-0.50.1-dev/include/hyprland/src/plugins/PluginAPI.hpp:249:33: note: declared here
  249 |     APICALL [[deprecated]] bool addDispatcher(HANDLE handle, const std::string& name, std::function<void(std::string)> handler);
      |                                 ^~~~~~~~~~~~~
src/main.cpp:510:31: warning: 'bool HyprlandAPI::addDispatcher(void*, const std::string&, std::function<void(std::__cxx11::basic_string<char>)>)' is deprecated [8;;https://gcc.gnu.org/onlinedocs/gcc-15.1.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
  510 |     HyprlandAPI::addDispatcher(pHandle, "overview:open", ::dispatchOpenOverview);
      |     ~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/h1y68zf9m85drw96z1nj3r0mlqvy4syb-hyprland-0.50.1-dev/include/hyprland/src/plugins/PluginAPI.hpp:249:33: note: declared here
  249 |     APICALL [[deprecated]] bool addDispatcher(HANDLE handle, const std::string& name, std::function<void(std::string)> handler);
      |                                 ^~~~~~~~~~~~~
src/main.cpp:511:31: warning: 'bool HyprlandAPI::addDispatcher(void*, const std::string&, std::function<void(std::__cxx11::basic_string<char>)>)' is deprecated [8;;https://gcc.gnu.org/onlinedocs/gcc-15.1.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
  511 |     HyprlandAPI::addDispatcher(pHandle, "overview:close", ::dispatchCloseOverview);
      |     ~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/h1y68zf9m85drw96z1nj3r0mlqvy4syb-hyprland-0.50.1-dev/include/hyprland/src/plugins/PluginAPI.hpp:249:33: note: declared here
  249 |     APICALL [[deprecated]] bool addDispatcher(HANDLE handle, const std::string& name, std::function<void(std::string)> handler);
      |                                 ^~~~~~~~~~~~~
make: *** [Makefile:7: all] Error 1</pre>

hyprlandPlugins.hyprsplit
<pre>    prefix       : /nix/store/iknlf6hl8gffwy8r7585xx2j4lzf3d6l-hyprsplit-0.49.0
    sbindir      : /nix/store/iknlf6hl8gffwy8r7585xx2j4lzf3d6l-hyprsplit-0.49.0/sbin
    wrap_mode    : nodownload

Found ninja-1.12.1 at /nix/store/ac8gl7n529sp9684hwxpsbmjbgpjkvf4-ninja-1.12.1/bin/ninja
mesonConfigurePhase: enabled\ parallel\ building
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: -j32
[1/2] Compiling C++ object libhyprsplit.so.p/src_main.cpp.o
FAILED: libhyprsplit.so.p/src_main.cpp.o
g++ -Ilibhyprsplit.so.p -I. -I.. -I/nix/store/h1y68zf9m85drw96z1nj3r0mlqvy4syb-hyprland-0.50.1-dev/include -I/nix/store/h1y68zf9m85drw96z1nj3r0mlqvy4syb-hyprland-0.50.1-dev/include/hyprland/protocols -I/nix/store/h1y68zf9m85drw96z1nj3r0mlqvy4syb-hyprland-0.50.1-dev/include/hyprland -I/nix/store/6h3khw669m4vw175lvgvvrwcb0df45rq-pixman-0.46.2/include/pixman-1 -I/nix/store/54vm0ic6q968535p80mcyylfsfil77n6-libdrm-2.4.124-dev/include -I/nix/store/54vm0ic6q968535p80mcyylfsfil77n6-libdrm-2.4.124-dev/include/libdrm -fdiagnostics-color=always -D_GLIBCXX_ASSERTIONS=1 -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -std=c++23 -DWLR_USE_UNSTABLE -fPIC -MD -MQ libhyprsplit.so.p/src_main.cpp.o -MF libhyprsplit.so.p/src_main.cpp.o.d -o libhyprsplit.so.p/src_main.cpp.o -c ../src/main.cpp
../src/main.cpp: In function 'SDispatchResult swapActiveWorkspaces(std::string)':
../src/main.cpp:209:22: error: 'class CWorkspace' has no member named 'moveToMonitor'
  209 |         PWORKSPACEA->moveToMonitor(PMON2->m_id);
      |                      ^~~~~~~~~~~~~
../src/main.cpp:234:22: error: 'class CWorkspace' has no member named 'moveToMonitor'
  234 |         PWORKSPACEB->moveToMonitor(PMON1->m_id);
      |                      ^~~~~~~~~~~~~
ninja: build stopped: subcommand failed.</pre>

hyprlandPlugins.hyprtrails
<pre>  282 |     glDisableVertexAttribArray(g_pGlobalState->trailShader.posAttrib);
      |                                                            ^~~~~~~~~
/build/hyprtrails/trail.cpp: In member function 'virtual void CTrail::damageEntire()':
/build/hyprtrails/trail.cpp:339:16: warning: narrowing conversion of '(int)(((CTrail*)this)->CTrail::m_lastWindowPos.Hyprutils::Math::Vector2D::x - ((CTrail*)this)->CTrail::m_seExtents.Hyprutils::Math::SBoxExtents::topLeft.Hyprutils::Math::Vector2D::x)' from 'int' to 'double' [8;;https://gcc.gnu.org/onlinedocs/gcc-15.1.0/gcc/C_002b_002b-Dialect-Options.html#index-Wnarrowing-Wnarrowing8;;]
  339 |     CBox dm = {(int)(m_lastWindowPos.x - m_seExtents.topLeft.x), (int)(m_lastWindowPos.y - m_seExtents.topLeft.y),
      |                ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/hyprtrails/trail.cpp:339:66: warning: narrowing conversion of '(int)(((CTrail*)this)->CTrail::m_lastWindowPos.Hyprutils::Math::Vector2D::y - ((CTrail*)this)->CTrail::m_seExtents.Hyprutils::Math::SBoxExtents::topLeft.Hyprutils::Math::Vector2D::y)' from 'int' to 'double' [8;;https://gcc.gnu.org/onlinedocs/gcc-15.1.0/gcc/C_002b_002b-Dialect-Options.html#index-Wnarrowing-Wnarrowing8;;]
  339 |     CBox dm = {(int)(m_lastWindowPos.x - m_seExtents.topLeft.x), (int)(m_lastWindowPos.y - m_seExtents.topLeft.y),
      |                                                                  ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/hyprtrails/trail.cpp:340:16: warning: narrowing conversion of '(int)(((CTrail*)this)->CTrail::m_lastWindowSize.Hyprutils::Math::Vector2D::x + ((CTrail*)this)->CTrail::m_seExtents.Hyprutils::Math::SBoxExtents::topLeft.Hyprutils::Math::Vector2D::x + ((CTrail*)this)->CTrail::m_seExtents.Hyprutils::Math::SBoxExtents::bottomRight.Hyprutils::Math::Vector2D::x)' from 'int' to 'double' [8;;https://gcc.gnu.org/onlinedocs/gcc-15.1.0/gcc/C_002b_002b-Dialect-Options.html#index-Wnarrowing-Wnarrowing8;;]
  340 |                (int)(m_lastWindowSize.x + m_seExtents.topLeft.x + m_seExtents.bottomRight.x), (int)m_seExtents.topLeft.y};
      |                ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/hyprtrails/trail.cpp:340:95: warning: narrowing conversion of '(int)((CTrail*)this)->CTrail::m_seExtents.Hyprutils::Math::SBoxExtents::topLeft.Hyprutils::Math::Vector2D::y' from 'int' to 'double' [8;;https://gcc.gnu.org/onlinedocs/gcc-15.1.0/gcc/C_002b_002b-Dialect-Options.html#index-Wnarrowing-Wnarrowing8;;]
  340 |                (int)(m_lastWindowSize.x + m_seExtents.topLeft.x + m_seExtents.bottomRight.x), (int)m_seExtents.topLeft.y};
      |                                                                                               ^~~~~~~~~~~~~~~~~~~~~~~~~~
make[2]: *** [CMakeFiles/hyprtrails.dir/build.make:107: CMakeFiles/hyprtrails.dir/main.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[2]: *** [CMakeFiles/hyprtrails.dir/build.make:121: CMakeFiles/hyprtrails.dir/trail.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/hyprtrails.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>
