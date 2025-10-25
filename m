From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxfs: 6.16.0 -> 6.17.0
Date: Sat, 25 Oct 2025 06:16:46 +0000
Message-ID: <454212.c3445975702@nixpkgs.nixlore.dev>
In-Reply-To: <454212@nixpkgs.nixlore.dev>
References: <454212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454212#issuecomment-3445975702
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 454212`

Logs: https://github.com/JohnRTitor/nixpkgs-review-gha/actions/runs/18799031182

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- CuboCore.coreshot
- cantata

  :white_check_mark: 7 packages built:

- ayatana-indicator-datetime
- hyprpanel
- lomiri.lomiri-music-app
- pantheon.elementary-greeter
- pantheon.switchboard-with-plugs
- pantheon.wingpanel-applications-menu
- pantheon.wingpanel-with-indicators

---

Error logs: `x86_64-linux`

CuboCore.coreshot
<pre>    Qt::GuiPrivate

  but the target was not found.  Possible reasons include:

    * There is a typo in the target name.
    * A find_package call is missing for an IMPORTED target.
    * An ALIAS target is missing.

-- Generating done (0.2s)
CMake Warning:
  Manually-specified variables were not used by the project:

    BUILD_TESTING
    CMAKE_EXPORT_NO_PACKAGE_REGISTRY
    CMAKE_POLICY_DEFAULT_CMP0025

CMake Generate step failed.  Build files cannot be regenerated correctly.</pre>

cantata
<pre>[ 45%] Building CXX object CMakeFiles/cantata.dir/gui/currentcover.cpp.o
/build/source/gui/main.cpp: In function &#x27;int main(int, char**)&#x27;:
/build/source/gui/main.cpp:408:26: error: ignoring return value of &#x27;virtual bool QFile::open(QIODeviceBase::OpenMode)&#x27;, declared with attribute &#x27;nodiscard&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wno-unused-result-Werror=unused-result8;;]
  408 |                 file.open(QIODevice::WriteOnly);
      |                 ~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~
In file included from /nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/include/QtCore/qdir.h:11,
                 from /nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/include/QtCore/QDir:1,
                 from /build/source/support/utils.h:28,
                 from /build/source/build/config.h:5,
                 from /build/source/gui/application.h:27,
                 from /build/source/gui/main.cpp:24:
/nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/include/QtCore/qfile.h:291:32: note: declared here
  291 |     QFILE_MAYBE_NODISCARD bool open(OpenMode flags) override;
      |                                ^~~~
[ 45%] Building CXX object CMakeFiles/cantata.dir/gui/mpdbrowsepage.cpp.o
cc1plus: all warnings being treated as errors
make[2]: *** [CMakeFiles/cantata.dir/build.make:501: CMakeFiles/cantata.dir/gui/main.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:286: CMakeFiles/cantata.dir/all] Error 2
make: *** [Makefile:156: all] Error 2</pre>
