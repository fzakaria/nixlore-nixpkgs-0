From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [Backport release-25.11] firebird_3: 3.0.13 -> 3.0.14; firebird_4: 4.0.6 -> 4.0.7; firebird_5: init at 5.0.4
Date: Sat, 16 May 2026 16:36:35 +0000
Message-ID: <513638.r4303942100@nixpkgs.nixlore.dev>
In-Reply-To: <513638@nixpkgs.nixlore.dev>
References: <513638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513638#pullrequestreview-4303942100
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Does it need to be moved to something else than `icu73`?

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 513638`
Commit: `0d854f83daa65df75e8242a6d41bb9817b49e268`

---
### `x86_64-linux`

  :x: 7 packages failed to build:

- fileshelter
- firebird (firebird_5)
- firebird_3
- firebird_4
- flamerobin
- lms
- wt (wt4)

---

Error logs: `x86_64-linux`

firebird
<pre>rm -f security.tmp
/build/source/gen/Release/firebird/bin/gpre_current -m -z -n /build/source/src/gpre/std/gpre_meta.epp /build/source/temp/Release/gpre/std/gpre_meta.cpp
echo create database \&#x27;security.tmp\&#x27;\; | /build/source/gen/Release/firebird/bin/isql
gpre version LI-V5.0.4.1812 Firebird 5.0
Use CONNECT or CREATE DATABASE to specify a database
Use CONNECT or CREATE DATABASE to specify a database
g++ -I/build/source/src/include/gen -I/build/source/src/include   -I/build/source/extern/boost -I/build/source/extern/libcds -DCDS_BUILD_STATIC_LIB -I/build/source/extern/re2 -ggdb -DFB_SEND_FLAGS=MSG_NOSIGNAL -DLINUX -DAMD64 -pipe -MMD -fPIC -fmessage-length=0 -O3 -fno-omit-frame-pointer -fno-rtti -std=c++17 -Wno-invalid-offsetof -Wno-class-memaccess    -c /build/source/temp/Release/gpre/std/gpre_meta.cpp -o /build/source/temp/Release/gpre/std/gpre_meta.o
Statement failed, SQLSTATE = XX000
Could not find acceptable ICU library
make[3]: *** [Makefile:527: security.fdb] Error 1
make[3]: *** Waiting for unfinished jobs....
Statement failed, SQLSTATE = XX000
Could not find acceptable ICU library
make[3]: *** [Makefile:516: metadata.fdb] Error 1
make[3]: Leaving directory &#x27;/build/source/gen&#x27;
make[2]: *** [Makefile:345: master_process] Error 2
make[2]: Leaving directory &#x27;/build/source/gen&#x27;
make[1]: *** [Makefile:98: firebird] Error 2
make[1]: Leaving directory &#x27;/build/source/gen&#x27;
make: *** [Makefile:6: firebird] Error 2</pre>

firebird_3
<pre>can&#x27;t format message 17:3 -- message file /build/source/gen/Release/firebird/firebird.msg not found
gpre version LI-V3.0.14.33856 Firebird 3.0
g++ -I/build/source/src/include/gen -I/build/source/src/include  -ggdb -DFB_SEND_FLAGS=MSG_NOSIGNAL -DLINUX -DAMD64 -pipe -MMD -fPIC -fmessage-length=0 -fno-delete-null-pointer-checks -O3 -fno-omit-frame-pointer  -fno-rtti -DU_SHOW_CPLUSPLUS_API=0 -DU_SHOW_CPLUSPLUS_HEADER_API=0 -std=gnu++03  -c /build/source/temp/Release/gpre/std/gpre_meta.cpp -o /build/source/temp/Release/gpre/std/gpre_meta.o
can&#x27;t format message 17:0 -- message file /build/source/gen/Release/firebird/firebird.msg not found
Could not find acceptable ICU library
can&#x27;t format message 17:0 -- message file /build/source/gen/Release/firebird/firebird.msg not found
Could not find acceptable ICU library
can&#x27;t format message 17:0 -- message file /build/source/gen/Release/firebird/firebird.msg not found
Could not find acceptable ICU library
can&#x27;t format message 17:120 -- message file /build/source/gen/Release/firebird/firebird.msg not found
make[3]: *** [Makefile:387: msg.timestamp] Error 1
make[3]: *** Waiting for unfinished jobs....
make[3]: *** [Makefile:378: security.fdb] Error 1
make[3]: *** [Makefile:367: metadata.fdb] Error 1
make[3]: Leaving directory &#x27;/build/source/gen&#x27;
make[2]: *** [Makefile:197: master_process] Error 2
make[2]: Leaving directory &#x27;/build/source/gen&#x27;
make[1]: *** [Makefile:66: firebird] Error 2
make[1]: Leaving directory &#x27;/build/source/gen&#x27;
make: *** [Makefile:6: firebird] Error 2</pre>

firebird_4
<pre>can&#x27;t format message 17:0 -- message file /build/source/gen/Release/firebird/firebird.msg not foundCould not find acceptable ICU library

Could not find acceptable ICU library
can&#x27;t format message 17:120 -- message file /build/source/gen/Release/firebird/firebird.msg not found
make[3]: *** [Makefile:445: metadata.fdb] Error 1
make[3]: *** Waiting for unfinished jobs....
make[3]: *** [Makefile:474: msg.timestamp] Error 1
can&#x27;t format message 17:0 -- message file /build/source/gen/Release/firebird/firebird.msg not found
Could not find acceptable ICU library
make[3]: *** [Makefile:465: security.fdb] Error 1
can&#x27;t format message 12:256 -- message file /build/source/gen/Release/firebird/firebird.msg not foundCould not find acceptable ICU library
can&#x27;t format message 12:256 -- message file /build/source/gen/Release/firebird/firebird.msg not foundcan&#x27;t format message 12:33 -- message file /build/source/gen/Release/firebird/firebird.msg not found
can&#x27;t format message 12:169 -- message file /build/source/gen/Release/firebird/firebird.msg not foundcan&#x27;t format message 12:83 -- message file /build/source/gen/Release/firebird/firebird.msg not found
make[3]: *** [Makefile:455: help.fdb] Error 1
make[3]: Leaving directory &#x27;/build/source/gen&#x27;
make[2]: *** [Makefile:296: master_process] Error 2
make[2]: Leaving directory &#x27;/build/source/gen&#x27;
make[1]: *** [Makefile:91: firebird] Error 2
make[1]: Leaving directory &#x27;/build/source/gen&#x27;
make: *** [Makefile:6: firebird] Error 2</pre>
