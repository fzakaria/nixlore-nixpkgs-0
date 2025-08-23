From: "andrew-isakov" <andrew-isakov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: openvpn3-25
Date: Sat, 23 Aug 2025 10:06:46 +0000
Message-ID: <436147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/436147
X-GitHub-Login: andrew-isakov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

nix flake update --impure && TMPDIR=/var/tmp nixos-rebuild switch --flake '/etc/nixos' --impure --verbose

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output
```console
[86/158] Compiling C++ object src/netcfg/openvpn3-service-netcfg.p/meson-generated_.._.._dco_dco-keyconfig.pb.cc.o
[87/158] Compiling C++ object src/client/openvpn3-service-client.p/openvpn3-service-client.cpp.o
FAILED: [code=1] src/client/openvpn3-service-client.p/openvpn3-service-client.cpp.o 
g++ -Isrc/client/openvpn3-service-client.p -Isrc/client -I../src/client -I../openvpn3-core -I/nix/store/f0qdhbxi6jcxs8xwgacx923rdmidcy48-asio-1.24.0/include -Isrc -I../src -I. -I.. -Isrc/dco -I/nix/store/ryza18cpjdzsfla5d18x9928v32409kr
-jsoncpp-1.9.6-dev/include -I/nix/store/i26wvh68f45iqp56w4ip8afwm695wwvm-lz4-1.10.0-dev/include -I/nix/store/828xn05fc3dq5h5k4bzcmyj10ipplw53-systemd-257.7-dev/include -I/nix/store/pfz9466qyfbihq74yjrnsv7mxc9gihz5-tinyxml2-11.0.0/includ
e -I/nix/store/h7fmycbaifjrs2ipkpcbk00m4hzc0mdi-gdbuspp-3/include -I/nix/store/k29ns0ck4991vassvlzjixfjv228i4yv-glib-2.84.3-dev/include/glib-2.0 -I/nix/store/9151j4k3hwgj35bdz7va4bmlvgpa4pdm-glib-2.84.3/lib/glib-2.0/include -I/nix/store
/k29ns0ck4991vassvlzjixfjv228i4yv-glib-2.84.3-dev/include -I/nix/store/k29ns0ck4991vassvlzjixfjv228i4yv-glib-2.84.3-dev/include/gio-unix-2.0 -I/nix/store/mkh0j9d626xlv0w661qyjxln54pqfk4l-libcap-ng-0.8.5-dev/include -I/nix/store/ch7ahqwa
5vqxic6qh8515qqvr2lms0wg-libnl-3.11.0-dev/include/libnl3 -I/nix/store/nwwdn3nq90c58lvy9x3ix6xgxp5vy4in-openssl-3.5.1-dev/include -I/nix/store/2vciw71xpdnihwl4f5pyjyhlkiklvngw-util-linux-minimal-2.41.1-dev/include/uuid -I/nix/store/g82m0
ia59azh4a1bcrk0r15qck6hp8da-protobuf-31.1/include -I/nix/store/wlccq90lv93pdiq1179xspnd4a50i624-abseil-cpp-20250127.1/include -fdiagnostics-color=always -D_GLIBCXX_ASSERTIONS=1 -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -Werror -std=c++
17 -Wno-non-virtual-dtor -DOVPN_TINYXML2_HAS_ERROR_NAME -DOVPN_TINYXML2_HAS_ERROR_STR -DPROTOBUF_USE_DLLS -DNOMINMAX -pthread -MD -MQ src/client/openvpn3-service-client.p/openvpn3-service-client.cpp.o -MF src/client/openvpn3-service-cli
ent.p/openvpn3-service-client.cpp.o.d -o src/client/openvpn3-service-client.p/openvpn3-service-client.cpp.o -c ../src/client/openvpn3-service-client.cpp
In file included from ../openvpn3-core/openvpn/tun/linux/client/genl.hpp:23,
                 from ../openvpn3-core/openvpn/dco/dcocli.hpp:42,
                 from ../openvpn3-core/openvpn/client/cliopt.hpp:99,
                 from ../openvpn3-core/openvpn/client/cliconnect.hpp:52,
                 from ../openvpn3-core/client/ovpncli.cpp:85,
                 from ../src/client/core-client.hpp:43,
                 from ../src/client/openvpn3-service-client.cpp:60:
../openvpn3-core/openvpn/dco/ovpn_dco_linux.h:243:28: error: 'IFLA_OVPN_UNSPEC' conflicts with a previous declaration
  243 |         IFLA_OVPN_UNSPEC = 0,
      |                            ^
In file included from /nix/store/9ly5qx1lbj0q1rcsf1dc0m9n3db6ii60-glibc-2.40-66-dev/include/linux/rtnetlink.h:7,
                 from ../openvpn3-core/openvpn/tun/linux/client/sitnl.hpp:22,
                 from ../openvpn3-core/openvpn/netconf/linux/gwnetlink.hpp:22,
                 from ../openvpn3-core/openvpn/tun/linux/client/tunnetlink.hpp:20,
                 from ../src/client/core-client.hpp:41:
/nix/store/9ly5qx1lbj0q1rcsf1dc0m9n3db6ii60-glibc-2.40-66-dev/include/linux/if_link.h:1995:9: note: previous declaration '<unnamed enum> IFLA_OVPN_UNSPEC'
 1995 |         IFLA_OVPN_UNSPEC,
      |         ^~~~~~~~~~~~~~~~
../openvpn3-core/openvpn/dco/ovpn_dco_linux.h:244:9: error: 'IFLA_OVPN_MODE' conflicts with a previous declaration
  244 |         IFLA_OVPN_MODE,
      |         ^~~~~~~~~~~~~~
/nix/store/9ly5qx1lbj0q1rcsf1dc0m9n3db6ii60-glibc-2.40-66-dev/include/linux/if_link.h:1996:9: note: previous declaration '<unnamed enum> IFLA_OVPN_MODE'
 1996 |         IFLA_OVPN_MODE,
      |         ^~~~~~~~~~~~~~
../openvpn3-core/openvpn/dco/ovpn_dco_linux.h:247:9: error: expected identifier before '(' token
  247 |         IFLA_OVPN_MAX = __IFLA_OVPN_AFTER_LAST - 1,
      |         ^~~~~~~~~~~~~
../openvpn3-core/openvpn/dco/ovpn_dco_linux.h:247:9: error: expected '}' before '(' token
../openvpn3-core/openvpn/dco/ovpn_dco_linux.h:242:22: note: to match this '{'
  242 | enum ovpn_ifla_attrs {
      |                      ^
../openvpn3-core/openvpn/dco/ovpn_dco_linux.h:247:9: error: expected ')' before '-' token
  247 |         IFLA_OVPN_MAX = __IFLA_OVPN_AFTER_LAST - 1,
      |         ^~~~~~~~~~~~~
../openvpn3-core/openvpn/dco/ovpn_dco_linux.h:248:1: error: expected declaration before '}' token
  248 | };
      | ^
../openvpn3-core/openvpn/dco/ovpn_dco_linux.h:250:6: error: multiple definition of 'enum ovpn_mode'
  250 | enum ovpn_mode {
      |      ^~~~~~~~~
/nix/store/9ly5qx1lbj0q1rcsf1dc0m9n3db6ii60-glibc-2.40-66-dev/include/linux/if_link.h:1989:6: note: previous definition here
 1989 | enum ovpn_mode {
      |      ^~~~~~~~~
[88/158] Compiling C++ object src/netcfg/openvpn3-service-netcfg.p/openvpn3-service-netcfg.cpp.o
[89/158] Compiling C++ object src/netcfg/openvpn3-service-netcfg.p/core-tunbuilder.cpp.o
FAILED: [code=1] src/netcfg/openvpn3-service-netcfg.p/core-tunbuilder.cpp.o 
g++ -Isrc/netcfg/openvpn3-service-netcfg.p -Isrc/netcfg -I../src/netcfg -I../openvpn3-core -I/nix/store/f0qdhbxi6jcxs8xwgacx923rdmidcy48-asio-1.24.0/include -Isrc -I../src -I. -I.. -Isrc/dco -I/nix/store/ryza18cpjdzsfla5d18x9928v32409kr-jsoncpp-1.9.6-dev/include -I/nix/store/i26wvh68f45iqp56w4ip8afwm695wwvm-lz4-1.10.0-dev/include -I/nix/store/828xn05fc3dq5h5k4bzcmyj10ipplw53-systemd-257.7-dev/include -I/nix/store/pfz9466qyfbihq74yjrnsv7mxc9gihz5-tinyxml2-11.0.0/include -I/nix/store/h7fmycbaifjrs2ipkpcbk00m4hzc0mdi-gdbuspp-3/include -I/nix/store/k29ns0ck4991vassvlzjixfjv228i4yv-glib-2.84.3-dev/include/glib-2.0 -I/nix/store/9151j4k3hwgj35bdz7va4bmlvgpa4pdm-glib-2.84.3/lib/glib-2.0/include -I/nix/store/k29ns0ck4991vassvlzjixfjv228i4yv-glib-2.84.3-dev/include -I/nix/store/k29ns0ck4991vassvlzjixfjv228i4yv-glib-2.84.3-dev/include/gio-unix-2.0 -I/nix/store/mkh0j9d626xlv0w661qyjxln54pqfk4l-libcap-ng-0.8.5-dev/include -I/nix/store/ch7ahqwa5vqxic6qh8515qqvr2lms0wg-libnl-3.11.0-dev/include/libnl3 -I/nix/store/nwwdn3nq90c58lvy9x3ix6xgxp5vy4in-openssl-3.5.1-dev/include -I/nix/store/2vciw71xpdnihwl4f5pyjyhlkiklvngw-util-linux-minimal-2.41.1-dev/include/uuid -I/nix/store/g82m0ia59azh4a1bcrk0r15qck6hp8da-protobuf-31.1/include -I/nix/store/wlccq90lv93pdiq1179xspnd4a50i624-abseil-cpp-20250127.1/include -fdiagnostics-color=always -D_GLIBCXX_ASSERTIONS=1 -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -Werror -std=c++17 -Wno-non-virtual-dtor -DOVPN_TINYXML2_HAS_ERROR_NAME -DOVPN_TINYXML2_HAS_ERROR_STR -DPROTOBUF_USE_DLLS -DNOMINMAX -pthread -MD -MQ src/netcfg/openvpn3-service-netcfg.p/core-tunbuilder.cpp.o -MF src/netcfg/openvpn3-service-netcfg.p/core-tunbuilder.cpp.o.d -o src/netcfg/openvpn3-service-netcfg.p/core-tunbuilder.cpp.o -c ../src/netcfg/core-tunbuilder.cpp
In file included from ../openvpn3-core/openvpn/tun/linux/client/genl.hpp:23,
                 from ../src/netcfg/netcfg-dco.hpp:32,
                 from ../src/netcfg/netcfg-device.hpp:45,
                 from ../src/netcfg/core-tunbuilder.cpp:38:
../openvpn3-core/openvpn/dco/ovpn_dco_linux.h:243:28: error: 'IFLA_OVPN_UNSPEC' conflicts with a previous declaration
  243 |         IFLA_OVPN_UNSPEC = 0,
      |                            ^
In file included from /nix/store/9ly5qx1lbj0q1rcsf1dc0m9n3db6ii60-glibc-2.40-66-dev/include/linux/rtnetlink.h:7,
                 from ../openvpn3-core/openvpn/tun/linux/client/sitnl.hpp:22,
                 from ../src/netcfg/core-tunbuilder.cpp:34:
/nix/store/9ly5qx1lbj0q1rcsf1dc0m9n3db6ii60-glibc-2.40-66-dev/include/linux/if_link.h:1995:9: note: previous declaration '<unnamed enum> IFLA_OVPN_UNSPEC'
 1995 |         IFLA_OVPN_UNSPEC,
      |         ^~~~~~~~~~~~~~~~
../openvpn3-core/openvpn/dco/ovpn_dco_linux.h:244:9: error: 'IFLA_OVPN_MODE' conflicts with a previous declaration
  244 |         IFLA_OVPN_MODE,
      |         ^~~~~~~~~~~~~~
/nix/store/9ly5qx1lbj0q1rcsf1dc0m9n3db6ii60-glibc-2.40-66-dev/include/linux/if_link.h:1996:9: note: previous declaration '<unnamed enum> IFLA_OVPN_MODE'
 1996 |         IFLA_OVPN_MODE,
      |         ^~~~~~~~~~~~~~
../openvpn3-core/openvpn/dco/ovpn_dco_linux.h:247:9: error: expected identifier before '(' token
  247 |         IFLA_OVPN_MAX = __IFLA_OVPN_AFTER_LAST - 1,
      |         ^~~~~~~~~~~~~
../openvpn3-core/openvpn/dco/ovpn_dco_linux.h:247:9: error: expected '}' before '(' token
../openvpn3-core/openvpn/dco/ovpn_dco_linux.h:242:22: note: to match this '{'
  242 | enum ovpn_ifla_attrs {
      |                      ^
../openvpn3-core/openvpn/dco/ovpn_dco_linux.h:247:9: error: expected ')' before '-' token
  247 |         IFLA_OVPN_MAX = __IFLA_OVPN_AFTER_LAST - 1,
      |         ^~~~~~~~~~~~~
../openvpn3-core/openvpn/dco/ovpn_dco_linux.h:248:1: error: expected declaration before '}' token
  248 | };
      | ^
../openvpn3-core/openvpn/dco/ovpn_dco_linux.h:250:6: error: multiple definition of 'enum ovpn_mode'
  250 | enum ovpn_mode {
      |      ^~~~~~~~~
/nix/store/9ly5qx1lbj0q1rcsf1dc0m9n3db6ii60-glibc-2.40-66-dev/include/linux/if_link.h:1989:6: note: previous definition here
 1989 | enum ovpn_mode {
      |      ^~~~~~~~~
[90/158] Compiling C++ object src/netcfg/openvpn3-service-netcfg.p/netcfg-dco.cpp.o
FAILED: [code=1] src/netcfg/openvpn3-service-netcfg.p/netcfg-dco.cpp.o 
g++ -Isrc/netcfg/openvpn3-service-netcfg.p -Isrc/netcfg -I../src/netcfg -I../openvpn3-core -I/nix/store/f0qdhbxi6jcxs8xwgacx923rdmidcy48-asio-1.24.0/include -Isrc -I../src -I. -I.. -Isrc/dco -I/nix/store/ryza18cpjdzsfla5d18x9928v32409kr-jsoncpp-1.9.6-dev/include -I/nix/store/i26wvh68f45iqp56w4ip8afwm695wwvm-lz4-1.10.0-dev/include -I/nix/store/828xn05fc3dq5h5k4bzcmyj10ipplw53-systemd-257.7-dev/include -I/nix/store/pfz9466qyfbihq74yjrnsv7mxc9gihz5-tinyxml2-11.0.0/include -I/nix/store/h7fmycbaifjrs2ipkpcbk00m4hzc0mdi-gdbuspp-3/include -I/nix/store/k29ns0ck4991vassvlzjixfjv228i4yv-glib-2.84.3-dev/include/glib-2.0 -I/nix/store/9151j4k3hwgj35bdz7va4bmlvgpa4pdm-glib-2.84.3/lib/glib-2.0/include -I/nix/store/k29ns0ck4991vassvlzjixfjv228i4yv-glib-2.84.3-dev/include -I/nix/store/k29ns0ck4991vassvlzjixfjv228i4yv-glib-2.84.3-dev/include/gio-unix-2.0 -I/nix/store/mkh0j9d626xlv0w661qyjxln54pqfk4l-libcap-ng-0.8.5-dev/include -I/nix/store/ch7ahqwa5vqxic6qh8515qqvr2lms0wg-libnl-3.11.0-dev/include/libnl3 -I/nix/store/nwwdn3nq90c58lvy9x3ix6xgxp5vy4in-openssl-3.5.1-dev/include -I/nix/store/2vciw71xpdnihwl4f5pyjyhlkiklvngw-util-linux-minimal-2.41.1-dev/include/uuid -I/nix/store/g82m0ia59azh4a1bcrk0r15qck6hp8da-protobuf-31.1/include -I/nix/store/wlccq90lv93pdiq1179xspnd4a50i624-abseil-cpp-20250127.1/include -fdiagnostics-color=always -D_GLIBCXX_ASSERTIONS=1 -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -Werror -std=c++17 -Wno-non-virtual-dtor -DOVPN_TINYXML2_HAS_ERROR_NAME -DOVPN_TINYXML2_HAS_ERROR_STR -DPROTOBUF_USE_DLLS -DNOMINMAX -pthread -MD -MQ src/netcfg/openvpn3-service-netcfg.p/netcfg-dco.cpp.o -MF src/netcfg/openvpn3-service-netcfg.p/netcfg-dco.cpp.o.d -o src/netcfg/openvpn3-service-netcfg.p/netcfg-dco.cpp.o -c ../src/netcfg/netcfg-dco.cpp
In file included from /nix/store/9ly5qx1lbj0q1rcsf1dc0m9n3db6ii60-glibc-2.40-66-dev/include/linux/rtnetlink.h:7,
                 from /nix/store/ch7ahqwa5vqxic6qh8515qqvr2lms0wg-libnl-3.11.0-dev/include/libnl3/netlink/netlink.h:20,
                 from /nix/store/ch7ahqwa5vqxic6qh8515qqvr2lms0wg-libnl-3.11.0-dev/include/libnl3/netlink/genl/ctrl.h:9,
                 from ../openvpn3-core/openvpn/tun/linux/client/genl.hpp:24,
                 from ../src/netcfg/netcfg-dco.hpp:32,
                 from ../src/netcfg/netcfg-dco.cpp:27:
/nix/store/9ly5qx1lbj0q1rcsf1dc0m9n3db6ii60-glibc-2.40-66-dev/include/linux/if_link.h:1989:6: error: multiple definition of 'enum ovpn_mode'
 1989 | enum ovpn_mode {
      |      ^~~~~~~~~
In file included from ../openvpn3-core/openvpn/tun/linux/client/genl.hpp:23:
../openvpn3-core/openvpn/dco/ovpn_dco_linux.h:250:6: note: previous definition here
  250 | enum ovpn_mode {
      |      ^~~~~~~~~
/nix/store/9ly5qx1lbj0q1rcsf1dc0m9n3db6ii60-glibc-2.40-66-dev/include/linux/if_link.h:1995:9: error: 'IFLA_OVPN_UNSPEC' conflicts with a previous declaration
 1995 |         IFLA_OVPN_UNSPEC,
      |         ^~~~~~~~~~~~~~~~
../openvpn3-core/openvpn/dco/ovpn_dco_linux.h:243:9: note: previous declaration 'ovpn_ifla_attrs IFLA_OVPN_UNSPEC'
  243 |         IFLA_OVPN_UNSPEC = 0,
      |         ^~~~~~~~~~~~~~~~
/nix/store/9ly5qx1lbj0q1rcsf1dc0m9n3db6ii60-glibc-2.40-66-dev/include/linux/if_link.h:1996:9: error: 'IFLA_OVPN_MODE' conflicts with a previous declaration
 1996 |         IFLA_OVPN_MODE,
      |         ^~~~~~~~~~~~~~
../openvpn3-core/openvpn/dco/ovpn_dco_linux.h:244:9: note: previous declaration 'ovpn_ifla_attrs IFLA_OVPN_MODE'
  244 |         IFLA_OVPN_MODE,
      |         ^~~~~~~~~~~~~~
ninja: build stopped: subcommand failed.
```
### Additional context

flake on master

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.11, NixOS, 25.11 (Xantusia), 25.11.20250823.e098b1d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.30.2`
 - nixpkgs: `/nix/store/x9nwlwarsnwilnm8pvgjy3350ddhj6wy-source`

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/436147
