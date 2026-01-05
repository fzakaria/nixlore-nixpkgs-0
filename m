From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/6]_openrgb:_0.9_=E2=86=92_1.0rc2?=
Date: Mon, 05 Jan 2026 16:31:41 +0000
Message-ID: <477198.c3711188031@nixpkgs.nixlore.dev>
In-Reply-To: <477198@nixpkgs.nixlore.dev>
References: <477198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477198#issuecomment-3711188031
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 477198`
Commit: [`6840512be6bb8b9486f291a4f5dd62bbe1234b96`](https://github.com/NixOS/nixpkgs/commit/6840512be6bb8b9486f291a4f5dd62bbe1234b96) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6840512be6bb8b9486f291a4f5dd62bbe1234b96..pull/477198/head))
Merge: [`b90e005ac85d94bca1f04f90079a43192bff79e2`](https://github.com/NixOS/nixpkgs/commit/b90e005ac85d94bca1f04f90079a43192bff79e2)

Logs: https://github.com/MattSturgeon/nixpkgs-review-gha/actions/runs/20721474191

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 3 packages failed to build:

- openrgb-plugin-effects
- openrgb-plugin-hardwaresync
- openrgb-with-all-plugins

  :white_check_mark: 2 packages built:

- nixpkgs-manual
- openrgb

---

Error logs: `x86_64-linux`

openrgb-plugin-effects
<pre>      |                                             ^~~~~~~~
Dependencies/QCodeEditor/src/internal/QCodeEditor.cpp:751:35: warning: &#x27;constexpr typename std::add_const&lt;_Tp&gt;::type&amp; qAsConst(T&amp;) [with T = QList&lt;QCodeEditor::Parenthesis&gt;; typename std::add_const&lt;_Tp&gt;::type = const QList&lt;QCodeEditor::Parenthesis&gt;]&#x27; is deprecated: Use std::as_const() instead. [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
  751 |             for (auto p : qAsConst(m_parentheses))
      |                           ~~~~~~~~^~~~~~~~~~~~~~~
/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/include/QtCore/qttypetraits.h:40:45: note: declared here
   40 | constexpr typename std::add_const&lt;T&gt;::type &amp;qAsConst(T &amp;t) noexcept { return t; }
      |                                             ^~~~~~~~
Dependencies/QCodeEditor/src/internal/QCodeEditor.cpp:791:31: warning: &#x27;constexpr typename std::add_const&lt;_Tp&gt;::type&amp; qAsConst(T&amp;) [with T = QList&lt;QCodeEditor::Parenthesis&gt;; typename std::add_const&lt;_Tp&gt;::type = const QList&lt;QCodeEditor::Parenthesis&gt;]&#x27; is deprecated: Use std::as_const() instead. [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
  791 |         for (auto p : qAsConst(m_parentheses))
      |                       ~~~~~~~~^~~~~~~~~~~~~~~
/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/include/QtCore/qttypetraits.h:40:45: note: declared here
   40 | constexpr typename std::add_const&lt;T&gt;::type &amp;qAsConst(T &amp;t) noexcept { return t; }
      |                                             ^~~~~~~~
Dependencies/QCodeEditor/src/internal/QCodeEditor.cpp: In member function &#x27;virtual bool QCodeEditor::event(QEvent*)&#x27;:
Dependencies/QCodeEditor/src/internal/QCodeEditor.cpp:971:38: warning: &#x27;constexpr typename std::add_const&lt;_Tp&gt;::type&amp; qAsConst(T&amp;) [with T = QList&lt;QCodeEditor::SquiggleInformation&gt;; typename std::add_const&lt;_Tp&gt;::type = const QList&lt;QCodeEditor::SquiggleInformation&gt;]&#x27; is deprecated: Use std::as_const() instead. [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
  971 |         for (auto const &amp;e : qAsConst(m_squiggler))
      |                              ~~~~~~~~^~~~~~~~~~~~~
/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/include/QtCore/qttypetraits.h:40:45: note: declared here
   40 | constexpr typename std::add_const&lt;T&gt;::type &amp;qAsConst(T &amp;t) noexcept { return t; }
      |                                             ^~~~~~~~</pre>

openrgb-plugin-hardwaresync
<pre>Detected locale &quot;C&quot; with character encoding &quot;ANSI_X3.4-1968&quot;, which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to &quot;C.UTF-8&quot; instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
g++ -c -pipe -std=c++17 -O2 -Wall -Wextra -D_REENTRANT -fPIC -DORGBHARDWARESYNCPLUGIN_LIBRARY -DVERSION_STRING=\&quot;&quot;0.9\&quot;&quot; -DBUILDDATE_STRING=\&quot;&quot;Tue, 01 Jan 1980 00:00:00 +0000\&quot;&quot; -DGIT_COMMIT_ID=\&quot;&quot;\&quot;&quot; -DGIT_COMMIT_DATE=\&quot;&quot;\&quot;&quot; -DGIT_BRANCH=\&quot;&quot;\&quot;&quot; -DLATEST_BUILD_URL=\&quot;&quot;https://gitlab.com/OpenRGBDevelopers/OpenRGBHardwareSyncPlugin/-/jobs/artifacts/master/download?job=Linux 64 - Bullseye\&quot;&quot; -DQT_NO_DEBUG -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_CORE_LIB -I. -IOpenRGB -IOpenRGB/i2c_smbus -IOpenRGB/RGBController -IOpenRGB/net_port -IOpenRGB/dependencies/json -IOpenRGB/hidapi_wrapper -IOpenRGB/dependencies/hidapi -Idependencies/libsensors-cpp -I/nix/store/j359ndglk11v5j47ra66lc1vxlk2dbjw-glib-2.86.3-dev/include/glib-2.0 -I/nix/store/f7rcazhd826xlcz43il4vafv28888cgj-glib-2.86.3/lib/glib-2.0/include -I/nix/store/g6dzjg6p09lhwzg3264s75xczgzfy56r-libgtop-2.41.3-dev/include/libgtop-2.0 -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/include/QtWidgets -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/include/QtGui -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/include/QtCore -I. -I. -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/mkspecs/linux-g++ -o HardwareMeasure.o HardwareMeasure.cpp
g++ -c -pipe -std=c++17 -O2 -Wall -Wextra -D_REENTRANT -fPIC -DORGBHARDWARESYNCPLUGIN_LIBRARY -DVERSION_STRING=\&quot;&quot;0.9\&quot;&quot; -DBUILDDATE_STRING=\&quot;&quot;Tue, 01 Jan 1980 00:00:00 +0000\&quot;&quot; -DGIT_COMMIT_ID=\&quot;&quot;\&quot;&quot; -DGIT_COMMIT_DATE=\&quot;&quot;\&quot;&quot; -DGIT_BRANCH=\&quot;&quot;\&quot;&quot; -DLATEST_BUILD_URL=\&quot;&quot;https://gitlab.com/OpenRGBDevelopers/OpenRGBHardwareSyncPlugin/-/jobs/artifacts/master/download?job=Linux 64 - Bullseye\&quot;&quot; -DQT_NO_DEBUG -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_CORE_LIB -I. -IOpenRGB -IOpenRGB/i2c_smbus -IOpenRGB/RGBController -IOpenRGB/net_port -IOpenRGB/dependencies/json -IOpenRGB/hidapi_wrapper -IOpenRGB/dependencies/hidapi -Idependencies/libsensors-cpp -I/nix/store/j359ndglk11v5j47ra66lc1vxlk2dbjw-glib-2.86.3-dev/include/glib-2.0 -I/nix/store/f7rcazhd826xlcz43il4vafv28888cgj-glib-2.86.3/lib/glib-2.0/include -I/nix/store/g6dzjg6p09lhwzg3264s75xczgzfy56r-libgtop-2.41.3-dev/include/libgtop-2.0 -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/include/QtWidgets -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/include/QtGui -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/include/QtCore -I. -I. -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/mkspecs/linux-g++ -o ColorStop.o ColorStop.cpp
In file included from ControllerZoneManager.h:4,
                 from ControllerZoneListItemWidget.cpp:1:
ControllerZone.h:5:10: fatal error: json.hpp: No such file or directory
    5 | #include &quot;json.hpp&quot;
      |          ^~~~~~~~~~
compilation terminated.
make: *** [Makefile:612: ControllerZoneListItemWidget.o] Error 1
make: *** Waiting for unfinished jobs....
In file included from MeasureColor.cpp:1:
MeasureColor.h:8:10: fatal error: json.hpp: No such file or directory
    8 | #include &quot;json.hpp&quot;
      |          ^~~~~~~~~~
compilation terminated.
make: *** [Makefile:673: MeasureColor.o] Error 1</pre>

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 3 packages failed to build:

- openrgb-plugin-effects
- openrgb-plugin-hardwaresync
- openrgb-with-all-plugins

  :white_check_mark: 2 packages built:

- nixpkgs-manual
- openrgb

---

Error logs: `aarch64-linux`

openrgb-plugin-effects
<pre>      |                                             ^~~~~~~~
Dependencies/QCodeEditor/src/internal/QCodeEditor.cpp:751:35: warning: &#x27;constexpr typename std::add_const&lt;_Tp&gt;::type&amp; qAsConst(T&amp;) [with T = QList&lt;QCodeEditor::Parenthesis&gt;; typename std::add_const&lt;_Tp&gt;::type = const QList&lt;QCodeEditor::Parenthesis&gt;]&#x27; is deprecated: Use std::as_const() instead. [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
  751 |             for (auto p : qAsConst(m_parentheses))
      |                           ~~~~~~~~^~~~~~~~~~~~~~~
/nix/store/appaf4lk9w4dhb7xpac4w12h8p3idhq5-qtbase-6.10.1/include/QtCore/qttypetraits.h:40:45: note: declared here
   40 | constexpr typename std::add_const&lt;T&gt;::type &amp;qAsConst(T &amp;t) noexcept { return t; }
      |                                             ^~~~~~~~
Dependencies/QCodeEditor/src/internal/QCodeEditor.cpp:791:31: warning: &#x27;constexpr typename std::add_const&lt;_Tp&gt;::type&amp; qAsConst(T&amp;) [with T = QList&lt;QCodeEditor::Parenthesis&gt;; typename std::add_const&lt;_Tp&gt;::type = const QList&lt;QCodeEditor::Parenthesis&gt;]&#x27; is deprecated: Use std::as_const() instead. [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
  791 |         for (auto p : qAsConst(m_parentheses))
      |                       ~~~~~~~~^~~~~~~~~~~~~~~
/nix/store/appaf4lk9w4dhb7xpac4w12h8p3idhq5-qtbase-6.10.1/include/QtCore/qttypetraits.h:40:45: note: declared here
   40 | constexpr typename std::add_const&lt;T&gt;::type &amp;qAsConst(T &amp;t) noexcept { return t; }
      |                                             ^~~~~~~~
Dependencies/QCodeEditor/src/internal/QCodeEditor.cpp: In member function &#x27;virtual bool QCodeEditor::event(QEvent*)&#x27;:
Dependencies/QCodeEditor/src/internal/QCodeEditor.cpp:971:38: warning: &#x27;constexpr typename std::add_const&lt;_Tp&gt;::type&amp; qAsConst(T&amp;) [with T = QList&lt;QCodeEditor::SquiggleInformation&gt;; typename std::add_const&lt;_Tp&gt;::type = const QList&lt;QCodeEditor::SquiggleInformation&gt;]&#x27; is deprecated: Use std::as_const() instead. [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
  971 |         for (auto const &amp;e : qAsConst(m_squiggler))
      |                              ~~~~~~~~^~~~~~~~~~~~~
/nix/store/appaf4lk9w4dhb7xpac4w12h8p3idhq5-qtbase-6.10.1/include/QtCore/qttypetraits.h:40:45: note: declared here
   40 | constexpr typename std::add_const&lt;T&gt;::type &amp;qAsConst(T &amp;t) noexcept { return t; }
      |                                             ^~~~~~~~</pre>

openrgb-plugin-hardwaresync
<pre>g++ -c -pipe -std=c++17 -O2 -Wall -Wextra -D_REENTRANT -fPIC -DORGBHARDWARESYNCPLUGIN_LIBRARY -DVERSION_STRING=\&quot;&quot;0.9\&quot;&quot; -DBUILDDATE_STRING=\&quot;&quot;Tue, 01 Jan 1980 00:00:00 +0000\&quot;&quot; -DGIT_COMMIT_ID=\&quot;&quot;\&quot;&quot; -DGIT_COMMIT_DATE=\&quot;&quot;\&quot;&quot; -DGIT_BRANCH=\&quot;&quot;\&quot;&quot; -DLATEST_BUILD_URL=\&quot;&quot;https://gitlab.com/OpenRGBDevelopers/OpenRGBHardwareSyncPlugin/-/jobs/artifacts/master/download?job=Linux 64 - Bullseye\&quot;&quot; -DQT_NO_DEBUG -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_CORE_LIB -I. -IOpenRGB -IOpenRGB/i2c_smbus -IOpenRGB/RGBController -IOpenRGB/net_port -IOpenRGB/dependencies/json -IOpenRGB/hidapi_wrapper -IOpenRGB/dependencies/hidapi -Idependencies/libsensors-cpp -I/nix/store/892gnz6xm7r2868sh1zggpy7k2q1kljd-glib-2.86.3-dev/include/glib-2.0 -I/nix/store/f0f63fkp503z04cwca8zxr1jx415d49p-glib-2.86.3/lib/glib-2.0/include -I/nix/store/adi61dlpd0pach0prxgjrvz380gk1xkd-libgtop-2.41.3-dev/include/libgtop-2.0 -I/nix/store/appaf4lk9w4dhb7xpac4w12h8p3idhq5-qtbase-6.10.1/include/QtWidgets -I/nix/store/appaf4lk9w4dhb7xpac4w12h8p3idhq5-qtbase-6.10.1/include/QtGui -I/nix/store/appaf4lk9w4dhb7xpac4w12h8p3idhq5-qtbase-6.10.1/include/QtCore -I. -I. -I/nix/store/appaf4lk9w4dhb7xpac4w12h8p3idhq5-qtbase-6.10.1/mkspecs/linux-g++ -o HardwareMeasure.o HardwareMeasure.cpp
Detected locale &quot;C&quot; with character encoding &quot;ANSI_X3.4-1968&quot;, which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to &quot;C.UTF-8&quot; instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
g++ -c -pipe -std=c++17 -O2 -Wall -Wextra -D_REENTRANT -fPIC -DORGBHARDWARESYNCPLUGIN_LIBRARY -DVERSION_STRING=\&quot;&quot;0.9\&quot;&quot; -DBUILDDATE_STRING=\&quot;&quot;Tue, 01 Jan 1980 00:00:00 +0000\&quot;&quot; -DGIT_COMMIT_ID=\&quot;&quot;\&quot;&quot; -DGIT_COMMIT_DATE=\&quot;&quot;\&quot;&quot; -DGIT_BRANCH=\&quot;&quot;\&quot;&quot; -DLATEST_BUILD_URL=\&quot;&quot;https://gitlab.com/OpenRGBDevelopers/OpenRGBHardwareSyncPlugin/-/jobs/artifacts/master/download?job=Linux 64 - Bullseye\&quot;&quot; -DQT_NO_DEBUG -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_CORE_LIB -I. -IOpenRGB -IOpenRGB/i2c_smbus -IOpenRGB/RGBController -IOpenRGB/net_port -IOpenRGB/dependencies/json -IOpenRGB/hidapi_wrapper -IOpenRGB/dependencies/hidapi -Idependencies/libsensors-cpp -I/nix/store/892gnz6xm7r2868sh1zggpy7k2q1kljd-glib-2.86.3-dev/include/glib-2.0 -I/nix/store/f0f63fkp503z04cwca8zxr1jx415d49p-glib-2.86.3/lib/glib-2.0/include -I/nix/store/adi61dlpd0pach0prxgjrvz380gk1xkd-libgtop-2.41.3-dev/include/libgtop-2.0 -I/nix/store/appaf4lk9w4dhb7xpac4w12h8p3idhq5-qtbase-6.10.1/include/QtWidgets -I/nix/store/appaf4lk9w4dhb7xpac4w12h8p3idhq5-qtbase-6.10.1/include/QtGui -I/nix/store/appaf4lk9w4dhb7xpac4w12h8p3idhq5-qtbase-6.10.1/include/QtCore -I. -I. -I/nix/store/appaf4lk9w4dhb7xpac4w12h8p3idhq5-qtbase-6.10.1/mkspecs/linux-g++ -o ColorStop.o ColorStop.cpp
In file included from ControllerZoneManager.h:4,
                 from ControllerZoneListItemWidget.cpp:1:
ControllerZone.h:5:10: fatal error: json.hpp: No such file or directory
    5 | #include &quot;json.hpp&quot;
      |          ^~~~~~~~~~
compilation terminated.
make: *** [Makefile:612: ControllerZoneListItemWidget.o] Error 1
make: *** Waiting for unfinished jobs....
In file included from MeasureColor.cpp:1:
MeasureColor.h:8:10: fatal error: json.hpp: No such file or directory
    8 | #include &quot;json.hpp&quot;
      |          ^~~~~~~~~~
compilation terminated.
make: *** [Makefile:673: MeasureColor.o] Error 1</pre>

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- nixpkgs-manual

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- nixpkgs-manual
