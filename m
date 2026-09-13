From: "sallp" <sallp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wfview: Won't compile
Date: Sun, 13 Sep 2026 17:37:42 +0000
Message-ID: <562961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/562961
X-GitHub-Login: sallp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

It won't install.

### Steps to reproduce

Try to install

### Expected behaviour

Install

### Screenshots

_No response_

### Relevant log output
```console
In file included from /nix/store/73fffgyahdpj0znw0p152i7q1xq5kkks-qtbase-6.11.1/include/QtCore/qdebug.h:42,
                 from /nix/store/73fffgyahdpj0znw0p152i7q1xq5kkks-qtbase-6.11.1/include/QtCore/qloggingcategory.h:9,
                 from /nix/store/73fffgyahdpj0znw0p152i7q1xq5kkks-qtbase-6.11.1/include/QtCore/QLoggingCategory:1,
                 from logcategories.h:4,
                 from cachingqueue.cpp:8:
/nix/store/73fffgyahdpj0znw0p152i7q1xq5kkks-qtbase-6.11.1/include/QtCore/qmap.h: In instantiation of ‘QMultiMap<Key, T>::size_type QMultiMap<Key, T>::remove(const Key&, const T&) [with Key = queuePriority; T = queueItem; size_type = long long int]’:
cachingqueue.cpp:190:47:   required from here
  190 |                         int count=queue.remove(prio,item);
      |                                   ~~~~~~~~~~~~^~~~~~~~~~~
/nix/store/73fffgyahdpj0znw0p152i7q1xq5kkks-qtbase-6.11.1/include/QtCore/qmap.h:1168:34: error: passing ‘const queueItem’ as ‘this’ argument discards qualifiers [-fpermissive]
 1168 |                 if (!(it->second == value))
      |                      ~~~~~~~~~~~~^~~~~~~~~
In file included from cachingqueue.cpp:9:
cachingqueue.h:42:10: note:   in call to ‘bool queueItem::operator==(const queueItem&)’
   42 |     bool operator==(const queueItem& lhs)
      |          ^~~~~~~~
g++ -c -pipe -s -fvisibility=hidden -fvisibility-inlines-hidden -faligned-new -O2 -std=gnu++1z -Wall -Wextra -fPIC -D_REENTRANT -DUSB_CONTROLLER -DWFVIEW_VERSION=\"2.11\" -DBUILD_WFVIEW -DNDEBUG -D__LINUX_PULSE__ -DQT_DEPRECATED_WARNINGS -DQCUSTOMPLOT_USE_LIBRARY -DUSE_SSE -DUSE_SSE2 -DOUTSIDE_SPEEX -DRANDOM_PREFIX=wf -DEIGEN_MPL2_ONLY -DEIGEN_DONT_VECTORIZE -DEIGEN_VECTORIZE_SSE3 -DPREFIX=\"/nix/store/axszlrm39gmj01r0jfg0iqvfh1pzgm2k-wfview-2.11\" -DHOST=\"nixos\" -DUNAME=\"nix\" -DGITSHORT=\"0.0\" -DQT_NO_DEBUG -DQT_MULTIMEDIA_LIB -DQT_PRINTSUPPORT_LIB -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_SERIALPORT_LIB -DQT_WEBSOCKETS_LIB -DQT_NETWORK_LIB -DQT_XML_LIB -DQT_CORE_LIB -I. -Iresampler -I/nix/store/pjlv5gy6c5r28jqacc65qk0pbi4g9yqi-qtmultimedia-6.11.1/include/QtMultimedia -I/nix/store/73fffgyahdpj0znw0p152i7q1xq5kkks-qtbase-6.11.1/include/QtPrintSupport -I/nix/store/73fffgyahdpj0znw0p152i7q1xq5kkks-qtbase-6.11.1/include/QtWidgets -I/nix/store/73fffgyahdpj0znw0p152i7q1xq5kkks-qtbase-6.11.1/include/QtGui -I/nix/store/26nci3359zj1bby73k5g48rgk9fnhl2s-qtserialport-6.11.1/include/QtSerialPort -I/nix/store/zkb464w70cysjliqwi8hjcw7fwgx6vh8-qtwebsockets-6.11.1/include/QtWebSockets -I/nix/store/73fffgyahdpj0znw0p152i7q1xq5kkks-qtbase-6.11.1/include/QtNetwork -I/nix/store/73fffgyahdpj0znw0p152i7q1xq5kkks-qtbase-6.11.1/include/QtXml -I/nix/store/73fffgyahdpj0znw0p152i7q1xq5kkks-qtbase-6.11.1/include/QtCore -I. -I. -I/nix/store/73fffgyahdpj0znw0p152i7q1xq5kkks-qtbase-6.11.1/mkspecs/linux-g++ -o rtpaudio.o rtpaudio.cpp
make: *** [Makefile:1997: cachingqueue.o] Error 1
make: *** Waiting for unfinished jobs....
error: Cannot build '/nix/store/kfapd63gsgpkbdym3dvlpl4d4vijcs8k-wfview-2.11.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/axszlrm39gmj01r0jfg0iqvfh1pzgm2k-wfview-2.11
error: Cannot build '/nix/store/7akl01q2nq2x0pjjbq1qkp6pkimp3xv0-system-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/nd5bps9j25wpsjn7d0k4qj515vxlrvhk-system-path
error: Cannot build '/nix/store/1m1yypvkkxlsfm3sisnbdcsj7br2s8x3-nixos-system-nixos-26.05.9592.21a67dc47014.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/6zgbb9r17zkh9i92g7wv5ci5zlxmmp0d-nixos-system-nixos-26.05.9592.21a67dc47014
Command 'nix-build '<nixpkgs/nixos>' --attr config.system.build.toplevel --no-out-link' returned non-zero exit status 100.
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.4, NixOS, 26.05 (Yarara), 26.05.9592.21a67dc47014`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"nixos-26.05, nixos-hardware"`
 - nixpkgs: `/nix/store/a2f1kmyff3b2nkbnv49b94df8wmnkiy3-nixos-26.05/nixos`

### Notify maintainers

@Cryolitia

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/562961
