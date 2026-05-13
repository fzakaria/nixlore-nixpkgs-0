From: "karlbeecken" <karlbeecken@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6.qtwebengine: fix build on Darwin
Date: Wed, 13 May 2026 17:41:32 +0000
Message-ID: <515997.c4443751871@nixpkgs.nixlore.dev>
In-Reply-To: <515997@nixpkgs.nixlore.dev>
References: <515997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515997#issuecomment-4443751871
X-GitHub-Login: karlbeecken
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build does seem to fail on darwin-aarch64:

Log
```
[202/338] Building CXX object src/core/api/CMakeFiles/WebEngineCore.dir/qwebenginepage.cpp.o
In file included from /nix/store/sjalqwhvn7g0qi76hz5ffkmxrr0nfsbz-qtwebengine-6.11.0/.build/qtwebengine-everywhere-src-6.11.0/src/core/api/qwebenginepage.cpp:5:
In file included from /nix/store/sjalqwhvn7g0qi76hz5ffkmxrr0nfsbz-qtwebengine-6.11.0/.build/qtwebengine-everywhere-src-6.11.0/src/core/api/qwebenginepage.h:9:
In file included from /nix/store/sjalqwhvn7g0qi76hz5ffkmxrr0nfsbz-qtwebengine-6.11.0/.build/qtwebengine-everywhere-src-6.11.0/build/include/QtWebEngineCore/qwebengineclientcertificateselection.h:1:
In file included from /nix/store/sjalqwhvn7g0qi76hz5ffkmxrr0nfsbz-qtwebengine-6.11.0/.build/qtwebengine-everywhere-src-6.11.0/src/core/api/qwebengineclientcertificateselection.h:12:
In file included from /nix/store/20dqfwlhk76z6ajqm7gqxmbgjzyfb4nv-qtbase-6.11.0/lib/QtNetwork.framework/Headers/qsslcertificate.h:17:
In file included from /nix/store/20dqfwlhk76z6ajqm7gqxmbgjzyfb4nv-qtbase-6.11.0/lib/QtCore.framework/Headers/qdatetime.h:8:
In file included from /nix/store/20dqfwlhk76z6ajqm7gqxmbgjzyfb4nv-qtbase-6.11.0/lib/QtCore.framework/Headers/qcalendar.h:10:
In file included from /nix/store/20dqfwlhk76z6ajqm7gqxmbgjzyfb4nv-qtbase-6.11.0/lib/QtCore.framework/Headers/qlocale.h:8:
In file included from /nix/store/20dqfwlhk76z6ajqm7gqxmbgjzyfb4nv-qtbase-6.11.0/lib/QtCore.framework/Headers/qvariant.h:11:
/nix/store/20dqfwlhk76z6ajqm7gqxmbgjzyfb4nv-qtbase-6.11.0/lib/QtCore.framework/Headers/qmetatype.h:2477:76: warning: 'QWebEngineQuotaRequest' is deprecated: Requesting host quota is no longer supported. [-Wdeprecated-decla>
 2477 |             return [](const QMetaTypeInterface *, void *addr) { new (addr) S(); };
      |                                                                            ^
/nix/store/20dqfwlhk76z6ajqm7gqxmbgjzyfb4nv-qtbase-6.11.0/lib/QtCore.framework/Headers/qmetatype.h:2477:63: note: while substituting into a lambda expression here
 2477 |             return [](const QMetaTypeInterface *, void *addr) { new (addr) S(); };
      |                                                               ^
/nix/store/20dqfwlhk76z6ajqm7gqxmbgjzyfb4nv-qtbase-6.11.0/lib/QtCore.framework/Headers/qmetatype.h:2558:47: note: in instantiation of member function 'QtPrivate::QMetaTypeForType<QWebEngineQuotaRequest>::getDefaultCtr' req>
 2558 |         /*.defaultCtr=*/ QMetaTypeForType<T>::getDefaultCtr(),
      |                                               ^
/nix/store/20dqfwlhk76z6ajqm7gqxmbgjzyfb4nv-qtbase-6.11.0/lib/QtCore.framework/Headers/qmetatype.h:2653:44: note: in instantiation of static data member 'QtPrivate::QMetaTypeInterfaceWrapper<QWebEngineQuotaRequest>::metaTy>
 2653 |     return &QMetaTypeInterfaceWrapper<Ty>::metaType;
      |                                            ^
/nix/store/sjalqwhvn7g0qi76hz5ffkmxrr0nfsbz-qtwebengine-6.11.0/.build/qtwebengine-everywhere-src-6.11.0/src/core/api/qwebenginequotarequest.h:22:5: note: 'QWebEngineQuotaRequest' has been explicitly marked deprecated here
   22 |     QT_DEPRECATED_VERSION_X_6_5("Requesting host quota is no longer supported.")
      |     ^
/nix/store/20dqfwlhk76z6ajqm7gqxmbgjzyfb4nv-qtbase-6.11.0/lib/QtCore.framework/Headers/qtdeprecationmarkers.h:182:44: note: expanded from macro 'QT_DEPRECATED_VERSION_X_6_5'
  182 | # define QT_DEPRECATED_VERSION_X_6_5(text) QT_DEPRECATED_X(text)
      |                                            ^
/nix/store/20dqfwlhk76z6ajqm7gqxmbgjzyfb4nv-qtbase-6.11.0/lib/QtCore.framework/Headers/qtdeprecationmarkers.h:30:33: note: expanded from macro 'QT_DEPRECATED_X'
   30 | #  define QT_DEPRECATED_X(text) Q_DECL_DEPRECATED_X(text)
      |                                 ^
/nix/store/20dqfwlhk76z6ajqm7gqxmbgjzyfb4nv-qtbase-6.11.0/lib/QtCore.framework/Headers/qcompilerdetection.h:1017:36: note: expanded from macro 'Q_DECL_DEPRECATED_X'
 1017 | #  define Q_DECL_DEPRECATED_X(x) [[deprecated(x)]]
      |                                    ^
1 warning generated.
[203/338] Building CXX object src/core/api/CMakeFiles/WebEngineCore.dir/qwebengineprofilebuilder.cpp.o
[204/338] Building CXX object src/core/api/CMakeFiles/WebEngineCore.dir/qwebenginewebauthuxrequest.cpp.o
[205/338] Linking CXX shared library lib/QtWebEngineCore.framework/Versions/A/QtWebEngineCore
FAILED: [code=1] lib/QtWebEngineCore.framework/Versions/A/QtWebEngineCore
: && /nix/store/rwsbw420hcq148hifv7fga6r4g0k1dw8-clang-wrapper-21.1.8/bin/clang++ -DNDEBUG -O2 -arch arm64 -isysroot /nix/store/s2153qblp6ip6z8h41d8hf1i4nr2cfn1-apple-sdk-15.5/Platforms/MacOSX.platform/Developer/SDKs/MacOS>
Warning: supplying the --target arm64-apple-macos != arm64-apple-darwin argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to >
clang++: warning: no such sysroot directory: '../../../../../../../../s2153qblp6ip6z8h41d8hf1i4nr2cfn1-apple-sdk-15.5/Platforms/MacOSX.platform/Developer/SDKs/MacOSX15.5.sdk' [-Wmissing-sysroot]
ld: framework not found CoreFoundation
clang++: error: linker command failed with exit code 1 (use -v to see invocation)
ninja: build stopped: subcommand failed.
```
