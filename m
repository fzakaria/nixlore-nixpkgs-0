From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jetbrains.jdk: 21.0.9-1163.86 -> 25.0.2-b329.72
Date: Tue, 17 Mar 2026 00:57:01 +0000
Message-ID: <485812.r3957614506@nixpkgs.nixlore.dev>
In-Reply-To: <485812@nixpkgs.nixlore.dev>
References: <485812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485812#pullrequestreview-3957614506
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Still doesn't build.. 
I got an error relating to thrift in jcef from running `NIXPKGS_ALLOW_UNFREE=1 nix build github:Awakened-Redstone/nixpkgs/jetbrains-jdk-25#jetbrains.jdk --impure --system "x86_64-linux"`
```
FAILED: [code=1] remote/CMakeFiles/thrift_codegen.dir/gen-cpp/Server.cpp.o
/nix/store/kbw2j1vag664b3sj3rjwz9v53cqx87sb-gcc-wrapper-15.2.0/bin/g++   -O3 -DNDEBUG -std=gnu++17 -MD -MT remote/CMakeFiles/thrift_codegen.dir/gen-cpp/Server.cpp.o -MF remote/CMakeFiles/thrift_codegen.dir/gen-cpp/Server.cpp.o.d -o remote/CMakeFiles/thrift_codegen.dir/gen-cpp/Server.cpp.o -c /build/source/remote/gen-cpp/Server.cpp
g++: fatal error: Killed signal terminated program cc1plus
compilation terminated.
[294/351] Building CXX object remote/CMakeFiles/cef_server.dir/browser/MouseEventProcessing.cpp.o
[295/351] Building CXX object remote/CMakeFiles/cef_server.dir/ServerHandlerContext.cpp.o
In file included from /build/source/remote/RpcExecutor.h:6,
                 from /build/source/remote/ServerHandlerContext.cpp:4:
/build/source/remote/log/Log.h:108:9: warning: '__FILE_NAME__' redefined [-Wbuiltin-macro-redefined]
  108 | #define __FILE_NAME__  __FILE__
      |         ^~~~~~~~~~~~~
[296/351] Building CXX object remote/CMakeFiles/cef_server.dir/RpcExecutor.cpp.o
In file included from /build/source/remote/RpcExecutor.h:6,
                 from /build/source/remote/RpcExecutor.cpp:1:
/build/source/remote/log/Log.h:108:9: warning: '__FILE_NAME__' redefined [-Wbuiltin-macro-redefined]
  108 | #define __FILE_NAME__  __FILE__
      |         ^~~~~~~~~~~~~
[297/351] Building CXX object remote/CMakeFiles/thrift_codegen.dir/gen-cpp/ClientHandlers.cpp.o
[298/351] Building CXX object remote/CMakeFiles/cef_server.dir/browser/RemoteDevToolsMessageObserver.cpp.o
In file included from /build/source/remote/browser/../RpcExecutor.h:6,
                 from /build/source/remote/browser/../RemoteObjects.h:5,
                 from /build/source/remote/browser/RemoteDevToolsMessageObserver.h:5,
                 from /build/source/remote/browser/RemoteDevToolsMessageObserver.cpp:1:
/build/source/remote/browser/../log/Log.h:108:9: warning: '__FILE_NAME__' redefined [-Wbuiltin-macro-redefined]
  108 | #define __FILE_NAME__  __FILE__
      |         ^~~~~~~~~~~~~
[299/351] Building CXX object remote/CMakeFiles/cef_server.dir/ServerApplication.cpp.o
In file included from /build/source/remote/ServerApplication.cpp:11:
/build/source/remote/log/Log.h:108:9: warning: '__FILE_NAME__' redefined [-Wbuiltin-macro-redefined]
  108 | #define __FILE_NAME__  __FILE__
      |         ^~~~~~~~~~~~~
[300/351] Building CXX object remote/CMakeFiles/cef_server.dir/ServerHandler.cpp.o
In file included from /build/source/remote/ServerHandler.h:7,
                 from /build/source/remote/ServerHandler.cpp:1:
/build/source/remote/log/Log.h:108:9: warning: '__FILE_NAME__' redefined [-Wbuiltin-macro-redefined]
  108 | #define __FILE_NAME__  __FILE__
      |         ^~~~~~~~~~~~~
ninja: build stopped: subcommand failed.
```
