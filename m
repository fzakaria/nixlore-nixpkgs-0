From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: mumble
Date: Tue, 29 Sep 2026 22:11:48 +0000
Message-ID: <568400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/568400
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

nix-build -A mumble

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/347459752

### Relevant log output
```console
[172/180] Building CXX object src/mumble/CMakeFiles/mumble_client_object_lib.dir/Unity/unity_2_cxx.cxx.o
In file included from /build/source/build/src/mumble/CMakeFiles/mumble_client_object_lib.dir/Unity/unity_2_cxx.cxx:58:
/build/source/src/Connection.cpp: In static member function 'static void Connection::messageToNetwork(const google::protobuf::Message&, Mumble::Protocol::TCPMessageType, QByteArray&)':
/build/source/src/Connection.cpp:177:29: warning: ignoring return value of 'bool google::protobuf::MessageLite::SerializeToArray(void*, int) const', declared with attribute 'nodiscard' [-Wunused-result]
  177 |         msg.SerializeToArray(uc + 6, static_cast< int >(len));
      |         ~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
In file included from /nix/store/bkg6mg13fwkvqgrg4r18afqb610459h5-protobuf-36.2-dev/include/google/protobuf/generated_message_tctable_decl.h:23,
                 from /build/source/build/src/MumbleUDP.pb.h:24,
                 from /build/source/src/MumbleProtocol.h:9,
                 from /build/source/src/mumble/AudioOutput.h:13,
                 from /build/source/src/mumble/VoiceRecorder.cpp:8,
                 from /build/source/build/src/mumble/CMakeFiles/mumble_client_object_lib.dir/Unity/unity_2_cxx.cxx:4:
/nix/store/bkg6mg13fwkvqgrg4r18afqb610459h5-protobuf-36.2-dev/include/google/protobuf/message_lite.h:621:44: note: declared here
  621 |   PROTOBUF_FUTURE_ADD_EARLY_NODISCARD bool SerializeToArray(void* data,
      |                                            ^~~~~~~~~~~~~~~~
[173/180] Building CXX object src/mumble/CMakeFiles/mumble_client_object_lib.dir/Unity/unity_1_cxx.cxx.o
FAILED: [code=1] src/mumble/CMakeFiles/mumble_client_object_lib.dir/Unity/unity_1_cxx.cxx.o 
/nix/store/j1938gsbvbhkyz4kbmvjk56r479mkw3s-gcc-wrapper-16.2.0/bin/g++ -DMUMBLE -DMUMBLE_BUILD_YEAR=now -DMUMBLE_LIBRARY_PATH=/nix/store/lxvr9gipr11srvd37cc1vkd73xb4g80d-mumble-1.5.915/lib/mumble -DMUMBLE_MAINWINDOW_UI_HASH=3930 -DMUMBLE_PLUGIN_PATH=/nix/store/lxvr9gipr11srvd37cc1vkd73xb4g80d->
In file included from /build/source/build/src/mumble/CMakeFiles/mumble_client_object_lib.dir/Unity/unity_1_cxx.cxx:22:
/build/source/src/mumble/PluginUpdater.cpp: In lambda function:
/build/source/src/mumble/PluginUpdater.cpp:48:115: error: could not convert '{((std::__shared_ptr_access<const Plugin, __gnu_cxx::_S_atomic, false, false>*)(& plugin))->std::__shared_ptr_access<const Plugin, __gnu_cxx::_S_atomic, false, false>::operator->()->Plugin::getID(), updateURL, updateU>
   48 |                                         UpdateEntry entry = { plugin->getID(), updateURL, updateURL.fileName(), 0 };
      |                                                                                                                   ^
      |                                                                                                                   |
      |                                                                                                                   <brace-enclosed initializer list>
[174/180] Building CXX object src/mumble/CMakeFiles/mumble_client_object_lib.dir/Unity/unity_0_cxx.cxx.o
In file included from /build/source/build/src/mumble/CMakeFiles/mumble_client_object_lib.dir/Unity/unity_0_cxx.cxx:97:
/build/source/src/mumble/LegacyPlugin.cpp: In member function 'virtual uint8_t LegacyPlugin::initPositionalData(const char* const*, const uint64_t*, size_t)':
/build/source/src/mumble/LegacyPlugin.cpp:200:38: warning: 'template<class _Codecvt, class _Elem, class _Wide_alloc, class _Byte_alloc> class std::__cxx11::wstring_convert' is deprecated [-Wdeprecated-declarations]
  200 |                                 std::wstring_convert< std::codecvt_utf8< wchar_t > >().from_bytes(currentName);
      |                                      ^~~~~~~~~~~~~~~
In file included from /nix/store/5q6bdxkp7lc70gn9mnf4yiybrx8ry5xq-gcc-16.2.0/include/c++/16.2.0/locale:47,
                 from /nix/store/5q6bdxkp7lc70gn9mnf4yiybrx8ry5xq-gcc-16.2.0/include/c++/16.2.0/format:50,
                 from /nix/store/5q6bdxkp7lc70gn9mnf4yiybrx8ry5xq-gcc-16.2.0/include/c++/16.2.0/bits/chrono_io.h:40,
                 from /nix/store/5q6bdxkp7lc70gn9mnf4yiybrx8ry5xq-gcc-16.2.0/include/c++/16.2.0/chrono:3695,
                 from /nix/store/mqnya7xby4d0xjcnb3vv4d9yv0rfrdq8-qtbase-5.15.19-dev/include/QtCore/qobject.h:59,
                 from /nix/store/mqnya7xby4d0xjcnb3vv4d9yv0rfrdq8-qtbase-5.15.19-dev/include/QtCore/QObject:1,
                 from /build/source/build/src/mumble/mumble_client_object_lib_autogen/KXIUKS7IEJ/../../../../../3rdparty/qqbonjour/BonjourServiceBrowser.h:35,
                 from /build/source/build/src/mumble/mumble_client_object_lib_autogen/KXIUKS7IEJ/moc_BonjourServiceBrowser.cpp:10,
                 from /build/source/build/src/mumble/mumble_client_object_lib_autogen/mocs_compilation.cpp:2,
                 from /build/source/build/src/mumble/CMakeFiles/mumble_client_object_lib.dir/Unity/unity_0_cxx.cxx:4:
/nix/store/5q6bdxkp7lc70gn9mnf4yiybrx8ry5xq-gcc-16.2.0/include/c++/16.2.0/bits/locale_conv.h:265:33: note: declared here
  265 |     class _GLIBCXX17_DEPRECATED wstring_convert
      |                                 ^~~~~~~~~~~~~~~
ninja: build stopped: subcommand failed.
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.52, NixOS, 26.11 (Zokor), 26.11.20260915.d0a9573`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.96.0-dev-pre20260913-dev_f04a78f
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: signed-caches, gc
System configuration file: /etc/nix/nix.conf
User configuration files: /home/hexa/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/hexa/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/hexa/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/hexa/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/43zg6v1b1pjjb0d3bv78hfkypbr9wls8-lix-2.96.0-dev-pre20260913-dev_f04a78f/share`
 - channels(root): `"nixos, nixos-unstable"`
 - nixpkgs: `/nix/store/02bkx5bdp0yi2yfmspay3121jk2a67k9-source`

### Notify maintainers

@felixsinger @hax404 @Lilacious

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
GitHub: https://github.com/NixOS/nixpkgs/issues/568400
