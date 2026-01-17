From: "iynaix" <iynaix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprland: fix incorrect substituteInPlace pattern
Date: Sat, 17 Jan 2026 10:56:25 +0000
Message-ID: <480983.c3763048678@nixpkgs.nixlore.dev>
In-Reply-To: <480983@nixpkgs.nixlore.dev>
References: <480983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480983#issuecomment-3763048678
X-GitHub-Login: iynaix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 480983`
Commit: `ec0d4a304ef1e8dd2fb0d8e7c00089d1e815379b`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- hyprlandPlugins.hyprgrass
- hyprlandPlugins.hyprspace

  :white_check_mark: 26 packages built:

- grimblast
- hdrop
- hyprland
- hyprland.dev
- hyprland.man
- hyprlandPlugins.borders-plus-plus
- hyprlandPlugins.csgo-vulkan-fix
- hyprlandPlugins.hy3
- hyprlandPlugins.hypr-darkwindow
- hyprlandPlugins.hypr-dynamic-cursors
- hyprlandPlugins.hyprbars
- hyprlandPlugins.hyprexpo
- hyprlandPlugins.hyprfocus
- hyprlandPlugins.hyprscrolling
- hyprlandPlugins.hyprsplit
- hyprlandPlugins.hyprtrails
- hyprlandPlugins.hyprwinwrap
- hyprlandPlugins.xtra-dispatchers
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

hyprlandPlugins.hyprspace
<pre>  515 |     HyprlandAPI::addDispatcher(pHandle, &quot;overview:toggle&quot;, ::dispatchToggleOverview);
      |     ~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
In file included from /nix/store/a577v5rsn2q9dapvnvjdgw12pnihscl2-hyprland-0.53.1-dev/include/hyprland/src/plugins/PluginSystem.hpp:6,
                 from src/main.cpp:1:
/nix/store/a577v5rsn2q9dapvnvjdgw12pnihscl2-hyprland-0.53.1-dev/include/hyprland/src/plugins/PluginAPI.hpp:248:33: note: declared here
  248 |     APICALL [[deprecated]] bool addDispatcher(HANDLE handle, const std::string&amp; name, std::function&lt;void(std::string)&gt; handler);
      |                                 ^~~~~~~~~~~~~
src/main.cpp:516:31: warning: &#x27;bool HyprlandAPI::addDispatcher(void*, const std::string&amp;, std::function&lt;void(std::__cxx11::basic_string&lt;char&gt;)&gt;)&#x27; is deprecated [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
  516 |     HyprlandAPI::addDispatcher(pHandle, &quot;overview:open&quot;, ::dispatchOpenOverview);
      |     ~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/a577v5rsn2q9dapvnvjdgw12pnihscl2-hyprland-0.53.1-dev/include/hyprland/src/plugins/PluginAPI.hpp:248:33: note: declared here
  248 |     APICALL [[deprecated]] bool addDispatcher(HANDLE handle, const std::string&amp; name, std::function&lt;void(std::string)&gt; handler);
      |                                 ^~~~~~~~~~~~~
src/main.cpp:517:31: warning: &#x27;bool HyprlandAPI::addDispatcher(void*, const std::string&amp;, std::function&lt;void(std::__cxx11::basic_string&lt;char&gt;)&gt;)&#x27; is deprecated [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
  517 |     HyprlandAPI::addDispatcher(pHandle, &quot;overview:close&quot;, ::dispatchCloseOverview);
      |     ~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/a577v5rsn2q9dapvnvjdgw12pnihscl2-hyprland-0.53.1-dev/include/hyprland/src/plugins/PluginAPI.hpp:248:33: note: declared here
  248 |     APICALL [[deprecated]] bool addDispatcher(HANDLE handle, const std::string&amp; name, std::function&lt;void(std::string)&gt; handler);
      |                                 ^~~~~~~~~~~~~
make: *** [Makefile:7: all] Error 1</pre>
