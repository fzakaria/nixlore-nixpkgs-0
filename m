From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strawberry: 1.2.18 -> 1.2.21
Date: Tue, 30 Jun 2026 07:05:13 +0000
Message-ID: <513573.c4840764045@nixpkgs.nixlore.dev>
In-Reply-To: <513573@nixpkgs.nixlore.dev>
References: <513573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513573#issuecomment-4840764045
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have this failure now:
```
[32/55] Building CXX object tests/CMakeFiles/waveformloader_test.dir/src/waveformloader_test.cpp.o
FAILED: [code=1] tests/CMakeFiles/waveformloader_test.dir/src/waveformloader_test.cpp.o 
/nix/store/xcnqqnhw9hb4j5rjgds2yjryi8qki5f3-gcc-wrapper-15.2.0/bin/g++ -DBOOST_BIND_NO_PLACEHOLDERS -DGTEST_USE_OWN_TR1_TUPLE=1 -DNDEBUG -DQT_ASCII_CAST_WARNINGS -DQT_CONCURRENT_LIB -DQT_CORE_LIB -DQT_GUI_LIB -DQT_NETWORK_LIB -DQT_NO_CAST_FROM_ASCII -DQT_NO_CAST_FROM_BYTEARRAY -DQT_NO_CAST_TO_ASCII -DQT_NO_DEBUG -DQT_NO_DEBUG_OUTPUT -DQT_NO_FOREACH -DQT_NO_KEYWORDS -DQT_NO_NARROWING_CONVERSIONS_IN_CONNECT -DQT_NO_SIGNALS_SLOTS_KEYWORDS -DQT_NO_URL_CAST_FROM_STRING -DQT_SQL_LIB -DQT_STRICT_ITERATORS -DQT_TESTCASE_BUILDDIR=\"/build/source/build/tests\" -DQT_TESTCASE_SOURCEDIR=\"/build/source/tests\" -DQT_TESTLIB_LIB -DQT_USE_QSTRINGBUILDER -DQT_WIDGETS_LIB -I/build/source/build/src -I/build/source/src -isystem /nix/store/a4cs5wyw21yhw4c81827b85cdy42vlw7-glib-2.88.1-dev/include/glib-2.0 -isystem /nix/store/7dl2py4dnp4ffj92r1lq0i54ik1v8kzn-glib-2.88.1/lib/glib-2.0/include -isystem /nix/store/dxar7idqlrdrwmv1ax3abd2x5l70qzhk-gstreamer-1.26.11-dev/include/gstreamer-1.0 -isystem /nix/store/b1zm7dq5gf2593fmk575wgr0nvr2ngld-qtbase-6.11.1/include/QtCore -isystem /nix/store/b1zm7dq5gf2593fmk575wgr0nvr2ngld-qtbase-6.11.1/mkspecs/linux-g++ -isystem /nix/store/b1zm7dq5gf2593fmk575wgr0nvr2ngld-qtbase-6.11.1/include/QtConcurrent -isystem /nix/store/b1zm7dq5gf2593fmk575wgr0nvr2ngld-qtbase-6.11.1/include/QtNetwork -isystem /nix/store/b1zm7dq5gf2593fmk575wgr0nvr2ngld-qtbase-6.11.1/include/QtSql -isystem /nix/store/b1zm7dq5gf2593fmk575wgr0nvr2ngld-qtbase-6.11.1/include/QtTest -isystem /nix/store/b1zm7dq5gf2593fmk575wgr0nvr2ngld-qtbase-6.11.1/include/QtWidgets -isystem /nix/store/b1zm7dq5gf2593fmk575wgr0nvr2ngld-qtbase-6.11.1/include/QtGui -O3 -DNDEBUG -std=gnu++17 -Wall -Wextra -Wpedantic -Wunused -Wshadow -Wundef -Wuninitialized -Wredundant-decls -Wcast-align -Winit-self -Wmissing-include-dirs -Wmissing-declarations -Wstrict-overflow=2 -Wunused-parameter -Wformat=2 -Wdisabled-optimization -Woverloaded-virtual -Wold-style-cast -fPIC -MD -MT tests/CMakeFiles/waveformloader_test.dir/src/waveformloader_test.cpp.o -MF tests/CMakeFiles/waveformloader_test.dir/src/waveformloader_test.cpp.o.d -o tests/CMakeFiles/waveformloader_test.dir/src/waveformloader_test.cpp.o -c /build/source/tests/src/waveformloader_test.cpp
In file included from /build/source/src/waveform/waveformloader.h:31,
                 from /build/source/tests/src/waveformloader_test.cpp:42:
/build/source/src/waveform/waveformpipeline.h:28:10: fatal error: gst/app/gstappsink.h: No such file or directory
   28 | #include <gst/app/gstappsink.h>
      |          ^~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
[33/55] Building CXX object tests/CMakeFiles/tagreader_test.dir/src/tagreader_test.cpp.o
[34/55] Building CXX object tests/CMakeFiles/playlist_test.dir/src/playlist_test.cpp.o
```
