From: "tv42" <tv42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: ncmpc
Date: Mon, 17 Aug 2026 21:24:21 +0000
Message-ID: <553719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/553719
X-GitHub-Login: tv42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce
```shell
$ nix build github:nixos/nixpkgs/6453211899c6f0569e37b33749aaadc4778becbc#legacyPackages.x86_64-linux.ncmpc
error: Cannot build '/nix/store/b70j763hp5208ay90l4j4pshsqbr1wrk-ncmpc-0.52.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/4fp1lni876pk0vi2714w2njar3407x48-ncmpc-0.52-doc
         /nix/store/gfl3yb0zvcvwd4wpn6bz0mhbgvblqsnd-ncmpc-0.52
       Last 25 log lines:
       >       |                                   ^~~~~~
       > In file included from /nix/store/7sh9061yj9yl20ndc00rqw4d0bd80m1j-gcc-15.3.0/include/c++/15.3.0/bits/chrono_io.h:41,
       >                  from /nix/store/7sh9061yj9yl20ndc00rqw4d0bd80m1j-gcc-15.3.0/include/c++/15.3.0/chrono:3378,
       >                  from ../src/event/Chrono.hxx:6,
       >                  from ../src/event/CoarseTimerEvent.hxx:7,
       >                  from ../src/DelayedSeek.hxx:6,
       >                  from ../src/Instance.hxx:9,
       >                  from ../src/Main.cxx:5:
       > /nix/store/7sh9061yj9yl20ndc00rqw4d0bd80m1j-gcc-15.3.0/include/c++/15.3.0/format:4917:5: note: 'std::format' declared here
       >  4917 |     format(const locale& __loc, wformat_string<_Args...> __fmt,
       >       |     ^~~~~~
       > ../src/Main.cxx: In member function 'virtual void Instance::OnMpdConnected()':
       > ../src/Main.cxx:120:43: error: 'format' is not a member of 'fmt'; did you mean 'std::format'?
       >   120 |                 screen_manager.Alert(fmt::format(fmt::runtime(_("Error: MPD version {} is too old ({} needed)")),
       >       |                                           ^~~~~~
       > /nix/store/7sh9061yj9yl20ndc00rqw4d0bd80m1j-gcc-15.3.0/include/c++/15.3.0/format:4917:5: note: 'std::format' declared here
       >  4917 |     format(const locale& __loc, wformat_string<_Args...> __fmt,
       >       |     ^~~~~~
       > ../src/Main.cxx:121:55: error: 'format' is not a member of 'fmt'; did you mean 'std::format'?
       >   121 |                                                  fmt::format("{}.{}.{}"sv, version[0], version[1], version[2]),
       >       |                                                       ^~~~~~
       > /nix/store/7sh9061yj9yl20ndc00rqw4d0bd80m1j-gcc-15.3.0/include/c++/15.3.0/format:4917:5: note: 'std::format' declared here
       >  4917 |     format(const locale& __loc, wformat_string<_Args...> __fmt,
       >       |     ^~~~~~
       > ninja: build stopped: subcommand failed.
       For full logs, run:
         nix log /nix/store/b70j763hp5208ay90l4j4pshsqbr1wrk-ncmpc-0.52.drv
```
### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/342371845

### Relevant log output
```console
[52/145] Compiling C++ object src/client/libclient.a.p/.._event_net_ConnectSocket.cxx.o
[53/145] Compiling C++ object src/client/libclient.a.p/mpdclient.cxx.o
[54/145] Compiling C++ object src/page/libpage.a.p/FindSupport.cxx.o
FAILED: [code=1] src/page/libpage.a.p/FindSupport.cxx.o
g++ -Isrc/page/libpage.a.p -Isrc/page -I../src/page -Isrc -I../src -I. -I.. -I/nix/store/95ybh1gp460fpy1x8yg2wwaqsw3ciqnx-ncu>
../src/page/FindSupport.cxx: In member function 'Co::InvokeTask FindSupport::DoFind(ListWindow&, const ListText&, bool)':
../src/page/FindSupport.cxx:45:35: error: 'format' is not a member of 'fmt'; did you mean 'std::format'?
   45 |                 screen.Alert(fmt::format(fmt::runtime(_("Unable to find \'{}\'")),
      |                                   ^~~~~~
In file included from /nix/store/7sh9061yj9yl20ndc00rqw4d0bd80m1j-gcc-15.3.0/include/c++/15.3.0/bits/chrono_io.h:41,
                 from /nix/store/7sh9061yj9yl20ndc00rqw4d0bd80m1j-gcc-15.3.0/include/c++/15.3.0/chrono:3378,
                 from ../src/event/Chrono.hxx:6,
                 from ../src/event/CoarseTimerEvent.hxx:7,
                 from ../src/StatusBar.hxx:9,
                 from ../src/screen.hxx:9,
                 from ../src/page/FindSupport.cxx:5:
/nix/store/7sh9061yj9yl20ndc00rqw4d0bd80m1j-gcc-15.3.0/include/c++/15.3.0/format:4917:5: note: 'std::format' declared here
 4917 |     format(const locale& __loc, wformat_string<_Args...> __fmt,
      |     ^~~~~~
[55/145] Compiling C++ object ncmpc.p/src_Main.cxx.o
FAILED: [code=1] ncmpc.p/src_Main.cxx.o
g++ -Incmpc.p -I. -I.. -Isrc -I../src -I/nix/store/mbpay596p0j87b50jbid0ay6bkzwhsq8-pcre2-10.47-dev/include -I/nix/store/95yb>
../src/Main.cxx: In member function 'void Instance::OnReconnectTimer()':
../src/Main.cxx:104:35: error: 'format' is not a member of 'fmt'; did you mean 'std::format'?
  104 |         screen_manager.Alert(fmt::format(fmt::runtime(_("Connecting to {}")),
      |                                   ^~~~~~
In file included from /nix/store/7sh9061yj9yl20ndc00rqw4d0bd80m1j-gcc-15.3.0/include/c++/15.3.0/bits/chrono_io.h:41,
                 from /nix/store/7sh9061yj9yl20ndc00rqw4d0bd80m1j-gcc-15.3.0/include/c++/15.3.0/chrono:3378,
                 from ../src/event/Chrono.hxx:6,
                 from ../src/event/CoarseTimerEvent.hxx:7,
                 from ../src/DelayedSeek.hxx:6,
                 from ../src/Instance.hxx:9,
                 from ../src/Main.cxx:5:
/nix/store/7sh9061yj9yl20ndc00rqw4d0bd80m1j-gcc-15.3.0/include/c++/15.3.0/format:4917:5: note: 'std::format' declared here
 4917 |     format(const locale& __loc, wformat_string<_Args...> __fmt,
      |     ^~~~~~
../src/Main.cxx: In member function 'virtual void Instance::OnMpdConnected()':
../src/Main.cxx:120:43: error: 'format' is not a member of 'fmt'; did you mean 'std::format'?
  120 |                 screen_manager.Alert(fmt::format(fmt::runtime(_("Error: MPD version {} is too old ({} needed)")),
      |                                           ^~~~~~
/nix/store/7sh9061yj9yl20ndc00rqw4d0bd80m1j-gcc-15.3.0/include/c++/15.3.0/format:4917:5: note: 'std::format' declared here
 4917 |     format(const locale& __loc, wformat_string<_Args...> __fmt,
      |     ^~~~~~
../src/Main.cxx:121:55: error: 'format' is not a member of 'fmt'; did you mean 'std::format'?
  121 |                                                  fmt::format("{}.{}.{}"sv, version[0], version[1], version[2]),
      |                                                       ^~~~~~
/nix/store/7sh9061yj9yl20ndc00rqw4d0bd80m1j-gcc-15.3.0/include/c++/15.3.0/format:4917:5: note: 'std::format' declared here
 4917 |     format(const locale& __loc, wformat_string<_Args...> __fmt,
      |     ^~~~~~
ninja: build stopped: subcommand failed.
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.39, NixOS, 26.11 (Zokor), 26.11.20260722.a99ebbe`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/lsbqzj9dzknhkva6bldwy4nvrnp5537a-source`

### Notify maintainers

@fpletz

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/553719
